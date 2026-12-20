#!/usr/bin/env bash
# =============================================================================
# deploy-remote-vps.sh — sync + Docker deploy AyanLab to a remote VPS
# =============================================================================
#
# Driven by repo-root .env.remote (gitignored). Typical first run:
#
#   # 1) Edit .env.remote: REMOTE_HOST / VPS_HOST, DB passwords, REDIS, JWT, …
#   # 2) Optional: provision Postgres roles/schemas from your laptop
#   ./scripts/01.remote_db_initialization.sh
#
#   # 3) Full deploy (sync + infra + products)
#   ./scripts/deploy-remote-vps.sh deploy
#
#   # Products only (after infra is up)
#   PRODUCT=platform,hrm ./scripts/deploy-remote-vps.sh up
#
# Commands:  deploy | sync | infra | up | status | logs | ssh | init-db | help
#
# Env overrides (also read from .env.remote):
#   VPS_HOST / REMOTE_HOST / POSTGIS_HOST   target IP or hostname
#   VPS_USER                               SSH user (default root)
#   REMOTE_DIR                             remote checkout path
#   SSH_KEY                                optional private key path
#   PRODUCT                                all | platform,hrm,… (aliases ok)
#   ENV_FILE                               env file name for compose on VPS
#   SKIP_SYNC=1                            skip rsync
#   SKIP_INFRA=1                           skip infra compose
#   DRY_RUN=1                              print actions only
#
# =============================================================================
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=lib/resolve-env-file.sh
source "${ROOT}/scripts/lib/resolve-env-file.sh"

CMD="${1:-deploy}"
shift || true

# Retired: this flow rsyncs the whole repo to the VPS (rsync --delete), builds on the VPS and uses a
# different network and infra stack than the current one. Use ./scripts/vps-deploy.sh instead
# (images are built locally and shipped; nothing is built on the VPS).
if [[ "${CMD}" != "help" && "${CMD}" != "-h" && "${CMD}" != "--help" && "${ALLOW_LEGACY_DEPLOY:-0}" != "1" ]]; then
  echo "deploy-remote-vps.sh is retired. Use ./scripts/vps-deploy.sh (see docs/DEPLOY.md)." >&2
  echo "Set ALLOW_LEGACY_DEPLOY=1 only if you really want the old source-sync flow." >&2
  exit 1
fi

export ENV="${ENV:-remote}"
ENV_REL="$(resolve_env_file)"
ENV_PATH="${ROOT}/${ENV_REL}"

if [[ ! -f "${ENV_PATH}" ]]; then
  echo "Missing ${ENV_PATH}" >&2
  echo "Copy .env.local.example → .env.remote and set REMOTE_HOST / VPS_* / DB secrets." >&2
  exit 1
fi

# Preserve CLI / exported overrides before sourcing .env.remote
_OV_VPS_USER="${VPS_USER-}"
_OV_VPS_HOST="${VPS_HOST-}"
_OV_REMOTE_DIR="${REMOTE_DIR-}"
_OV_PRODUCT="${PRODUCT-}"
_OV_SSH_KEY="${SSH_KEY-}"
_OV_ENV_FILE="${ENV_FILE-}"
_OV_SKIP_SYNC="${SKIP_SYNC-}"
_OV_SKIP_INFRA="${SKIP_INFRA-}"
_OV_DRY_RUN="${DRY_RUN-}"

set -a
# shellcheck disable=SC1090
source "${ENV_PATH}"
set +a

[[ -n "${_OV_VPS_USER}" ]] && VPS_USER="${_OV_VPS_USER}"
[[ -n "${_OV_VPS_HOST}" ]] && VPS_HOST="${_OV_VPS_HOST}"
[[ -n "${_OV_REMOTE_DIR}" ]] && REMOTE_DIR="${_OV_REMOTE_DIR}"
[[ -n "${_OV_PRODUCT}" ]] && PRODUCT="${_OV_PRODUCT}"
[[ -n "${_OV_SSH_KEY}" ]] && SSH_KEY="${_OV_SSH_KEY}"
[[ -n "${_OV_ENV_FILE}" ]] && ENV_FILE="${_OV_ENV_FILE}"
[[ -n "${_OV_SKIP_SYNC}" ]] && SKIP_SYNC="${_OV_SKIP_SYNC}"
[[ -n "${_OV_SKIP_INFRA}" ]] && SKIP_INFRA="${_OV_SKIP_INFRA}"
[[ -n "${_OV_DRY_RUN}" ]] && DRY_RUN="${_OV_DRY_RUN}"

VPS_USER="${VPS_USER:-root}"
VPS_HOST="${VPS_HOST:-${REMOTE_HOST:-${POSTGIS_HOST:-}}}"
REMOTE_DIR="${REMOTE_DIR:-/root/dockers/ayanlab}"
PRODUCT="${PRODUCT:-all}"
SSH_KEY="${SSH_KEY:-}"
ENV_FILE_ON_VPS="${ENV_FILE:-.env.remote}"
SKIP_SYNC="${SKIP_SYNC:-0}"
SKIP_INFRA="${SKIP_INFRA:-0}"
DRY_RUN="${DRY_RUN:-0}"

ALL_PRODUCTS=(ayanlab-platform ayanlab-vault ayanlab-hrm ayanlab-pms ayanlab-crm ayanlab-booking ayanlab-comm ayanlab-accounting)

usage() {
  sed -n '2,35p' "$0" | sed 's/^# \{0,1\}//'
}

expand_ssh_key() {
  local k="${1:-}"
  [[ -z "$k" ]] && return 0
  [[ "$k" == ~* ]] && k="${k/#\~/$HOME}"
  echo "$k"
}

SSH_KEY="$(expand_ssh_key "${SSH_KEY}")"
SSH_OPTS=(-o StrictHostKeyChecking=accept-new -o ConnectTimeout=15)
if [[ -n "${SSH_KEY}" ]]; then
  [[ -f "${SSH_KEY}" ]] || { echo "SSH_KEY not found: ${SSH_KEY}" >&2; exit 1; }
  SSH_OPTS+=(-i "${SSH_KEY}")
fi
RSYNC_SSH="ssh ${SSH_OPTS[*]}"

require_host() {
  if [[ -z "${VPS_HOST}" ]]; then
    echo "Set VPS_HOST or REMOTE_HOST (or POSTGIS_HOST) in ${ENV_REL}" >&2
    exit 1
  fi
}

log() { printf '==> %s\n' "$*"; }
run() {
  if [[ "${DRY_RUN}" == "1" ]]; then
    printf '[dry-run]'; printf ' %q' "$@"; printf '\n'
    return 0
  fi
  "$@"
}

remote() {
  require_host
  if [[ "${DRY_RUN}" == "1" ]]; then
    printf '[dry-run] ssh %s@%s %q\n' "${VPS_USER}" "${VPS_HOST}" "$*"
    return 0
  fi
  ssh "${SSH_OPTS[@]}" "${VPS_USER}@${VPS_HOST}" "$@"
}

products_to_build() {
  if [[ "${PRODUCT}" == "all" ]]; then
    printf '%s\n' "${ALL_PRODUCTS[@]}"
    return 0
  fi
  IFS=',' read -ra parts <<< "${PRODUCT}"
  for p in "${parts[@]}"; do
    p="${p#"${p%%[![:space:]]*}"}"
    p="${p%"${p##*[![:space:]]}"}"
    p="$(printf '%s' "${p}" | tr '[:upper:]' '[:lower:]')"
    [[ -z "${p}" ]] && continue
    case "${p}" in
      auth|core|platform) echo ayanlab-platform ;;
      vault) echo ayanlab-vault ;;
      hrm) echo ayanlab-hrm ;;
      pms|ipms) echo ayanlab-pms ;;
      crm) echo ayanlab-crm ;;
      booking) echo ayanlab-booking ;;
      comm) echo ayanlab-comm ;;
      accounting) echo ayanlab-accounting ;;
      ayanlab-*) echo "${p}" ;;
      *) echo "Unknown product: ${p}" >&2; exit 1 ;;
    esac
  done | awk 'NF && !seen[$0]++'
}

cmd_sync() {
  require_host
  log "Sync ${ROOT} → ${VPS_USER}@${VPS_HOST}:${REMOTE_DIR}"
  run ssh "${SSH_OPTS[@]}" "${VPS_USER}@${VPS_HOST}" "mkdir -p '${REMOTE_DIR}'"
  run rsync -az --delete \
    --exclude '.git' \
    --exclude '.cursor' \
    --exclude 'old/' \
    --exclude 'logs/' \
    --exclude '**/node_modules' \
    --exclude '**/.gradle' \
    --exclude '**/build' \
    --exclude '**/target' \
    --exclude '**/dist' \
    --exclude 'docker/data' \
    --exclude '.env.local' \
    --exclude '.env.prod' \
    -e "${RSYNC_SSH}" \
    "${ROOT}/" "${VPS_USER}@${VPS_HOST}:${REMOTE_DIR}/"

  # Ship the env file the compose stacks expect on the VPS.
  log "Install ${ENV_REL} on VPS as ${ENV_FILE_ON_VPS} (+ .env symlink)"
  if [[ "${DRY_RUN}" == "1" ]]; then
    echo "[dry-run] scp ${ENV_PATH} → ${REMOTE_DIR}/${ENV_FILE_ON_VPS}"
    return 0
  fi
  scp "${SSH_OPTS[@]}" "${ENV_PATH}" "${VPS_USER}@${VPS_HOST}:${REMOTE_DIR}/${ENV_FILE_ON_VPS}"
  remote "cd '${REMOTE_DIR}' && ln -sfn '${ENV_FILE_ON_VPS}' .env && test -f '${ENV_FILE_ON_VPS}'"
}

cmd_infra() {
  require_host
  log "Start shared infra (postgres, redis, kafka) on VPS"
  remote bash -s <<REMOTE
set -euo pipefail
cd "${REMOTE_DIR}"
export ENV_FILE="${ENV_FILE_ON_VPS}"
if ! docker network inspect ayanlab_internal >/dev/null 2>&1; then
  docker network create ayanlab_internal
fi
docker compose --env-file "${ENV_FILE_ON_VPS}" -f docker/docker-compose.infra.yml up -d
docker compose --env-file "${ENV_FILE_ON_VPS}" -f docker/docker-compose.infra.yml ps
REMOTE
}

cmd_up() {
  require_host
  local prod
  while IFS= read -r prod; do
    [[ -z "${prod}" ]] && continue
    if [[ ! -f "${ROOT}/${prod}/docker-compose.yml" ]]; then
      echo "Skip ${prod} (no docker-compose.yml in local tree)" >&2
      continue
    fi
    log "Build/start ${prod}"
    remote bash -s <<REMOTE
set -euo pipefail
cd "${REMOTE_DIR}/${prod}"
export ENV_FILE="${ENV_FILE_ON_VPS}"
# Product compose files often reference ../\${ENV_FILE}
docker compose --env-file "../${ENV_FILE_ON_VPS}" up -d --build
REMOTE
  done < <(products_to_build)
}

cmd_status() {
  require_host
  remote bash -s <<REMOTE
set -euo pipefail
cd "${REMOTE_DIR}"
echo "--- docker ps (ayanlab) ---"
docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}' | (head -1; grep -E 'ayanlab|NAMES' || true)
echo
echo "--- infra ---"
docker compose --env-file "${ENV_FILE_ON_VPS}" -f docker/docker-compose.infra.yml ps 2>/dev/null || true
REMOTE
}

cmd_logs() {
  require_host
  local service="${1:-}"
  if [[ -z "${service}" ]]; then
    echo "Usage: $0 logs <container-or-compose-service>" >&2
    echo "Example: $0 logs ayanlab-platform-backend" >&2
    exit 1
  fi
  remote "docker logs --tail 200 -f '${service}'"
}

cmd_ssh() {
  require_host
  run ssh "${SSH_OPTS[@]}" "${VPS_USER}@${VPS_HOST}"
}

cmd_init_db() {
  log "Run remote DB initialization from laptop (.env.remote → REMOTE_HOST_*)"
  if [[ "${DRY_RUN}" == "1" ]]; then
    echo "[dry-run] ENV=remote ./scripts/01.remote_db_initialization.sh"
    return 0
  fi
  ENV=remote "${ROOT}/scripts/01.remote_db_initialization.sh"
}

cmd_deploy() {
  require_host
  log "Deploy target ${VPS_USER}@${VPS_HOST}:${REMOTE_DIR}  products=${PRODUCT}"
  if [[ "${SKIP_SYNC}" != "1" ]]; then
    cmd_sync
  else
    log "Skip sync (SKIP_SYNC=1)"
  fi
  if [[ "${SKIP_INFRA}" != "1" ]]; then
    cmd_infra
  else
    log "Skip infra (SKIP_INFRA=1)"
  fi
  cmd_up
  cmd_status
  log "Deploy finished."
  cat <<EOF

Smoke (from laptop, after DNS/firewall allows):
  curl -sS "http://${VPS_HOST}:8102/actuator/health" || true
  curl -sS "http://${VPS_HOST}:8104/actuator/health" || true

EOF
}

case "${CMD}" in
  -h|--help|help) usage ;;
  deploy) cmd_deploy ;;
  sync) cmd_sync ;;
  infra) cmd_infra ;;
  up) cmd_up "$@" ;;
  status) cmd_status ;;
  logs) cmd_logs "$@" ;;
  ssh) cmd_ssh ;;
  init-db) cmd_init_db ;;
  *)
    echo "Unknown command: ${CMD}" >&2
    usage >&2
    exit 1
    ;;
esac
