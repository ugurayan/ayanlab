#!/usr/bin/env bash
# =============================================================================
# vps-deploy.sh — build locally, ship Docker images to the VPS, run them there
# =============================================================================
#   ./scripts/vps-deploy.sh check                 # docker + dockers_proxy/dockers_internal + postgis/redis/kafka on the VPS
#   ./scripts/vps-deploy.sh build crm             # build ayanlab/crm-backend and ayanlab/crm-ui locally (linux/amd64)
#   ./scripts/vps-deploy.sh ship crm              # build + send the images to the VPS (docker save | ssh docker load)
#   ./scripts/vps-deploy.sh sync                  # copy deploy/vps/ and .env.remote to the VPS (no source code)
#   ./scripts/vps-deploy.sh up crm                # docker compose up -d on the VPS (no build there)
#   ./scripts/vps-deploy.sh deploy crm            # sync + ship + up (backend + ui)
#   ./scripts/vps-deploy.sh deploy-ui crm         # sync + ship + up of the ui only (backend untouched)
#   ./scripts/vps-deploy.sh down crm | status | logs crm [service]
#   Products: crm | crm,hrm | all   (table: deploy/vps/products.tsv)
#
# Env overrides: VPS_HOST (default 147.93.138.158), VPS_USER (root), REMOTE_DIR (/root/dockers/ayanlab),
#                SSH_KEY (optional), DRY_RUN=1 (print only), PLATFORM (linux/amd64)
# =============================================================================
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TABLE="${ROOT}/deploy/vps/products.tsv"
ENV_FILE="${ROOT}/.env.remote"

env_value() { # read one key from .env.remote without sourcing it (values are never printed)
  [[ -f "$ENV_FILE" ]] && grep -E "^$1=" "$ENV_FILE" | tail -1 | cut -d= -f2- | sed -e 's/^"//' -e 's/"$//' || true
}

VPS_HOST="${VPS_HOST:-147.93.138.158}"
VPS_USER="${VPS_USER:-root}"
REMOTE_DIR="${REMOTE_DIR:-/root/dockers/ayanlab}"
SSH_KEY="${SSH_KEY:-$(env_value SSH_KEY)}"
PLATFORM="${PLATFORM:-linux/amd64}"
DRY_RUN="${DRY_RUN:-0}"

SSH_OPTS=(-o StrictHostKeyChecking=accept-new)
[[ -n "$SSH_KEY" ]] && SSH_OPTS+=(-i "$SSH_KEY")
TARGET="${VPS_USER}@${VPS_HOST}"

run() { if [[ "$DRY_RUN" == "1" ]]; then echo "[dry-run] $*"; else "$@"; fi; }
# -n: ssh must not read stdin, otherwise it swallows the product list of the calling while-loop
remote() { if [[ "$DRY_RUN" == "1" ]]; then echo "[dry-run] ssh ${TARGET}: $*"; else ssh -n "${SSH_OPTS[@]}" "$TARGET" "$@"; fi; }

all_products() { awk -F'\t' '!/^#/ && NF {print $1}' "$TABLE"; }
product_field() { awk -F'\t' -v p="$1" '$1==p {print $'"$2"'}' "$TABLE"; } # col: 4=ui_dir 5=backend_dir

resolve_products() {
  local arg="$1" p
  if [[ "$arg" == "all" ]]; then all_products; return; fi
  IFS=',' read -ra parts <<< "$arg"
  for p in "${parts[@]}"; do
    if ! all_products | grep -qx "$p"; then echo "Unknown product: $p (known: $(all_products | paste -sd, -))" >&2; exit 1; fi
    echo "$p"
  done
}

cmd_check() {
  remote 'docker version --format "docker {{.Server.Version}}" && docker compose version --short && \
    for n in dockers_proxy dockers_internal; do if docker network inspect "$n" >/dev/null 2>&1; then echo "network $n: ok"; else echo "network $n: MISSING"; fi; done && \
    for c in postgis redis kafka nginx ayanlab-platform-backend; do s=$(docker inspect -f "{{.State.Status}}" "$c" 2>/dev/null || echo MISSING); echo "container $c: $s"; done'
}

cmd_build() {
  local p ui_dir backend_dir
  while read -r p; do
    ui_dir="$(product_field "$p" 4)"; backend_dir="$(product_field "$p" 5)"
    echo "==> build ${p} (${PLATFORM})"
    run docker build --platform "$PLATFORM" -f "$ROOT/docker/Dockerfile.backend" \
      --build-arg "BACKEND_DIR=$backend_dir" -t "ayanlab/${p}-backend:latest" "$ROOT"
    run docker build --platform "$PLATFORM" -t "ayanlab/${p}-ui:latest" "$ROOT/$ui_dir"
  done < <(resolve_products "$1")
}

cmd_ship() {
  local p images=()
  while read -r p; do
    images+=("ayanlab/${p}-backend:latest" "ayanlab/${p}-ui:latest")
  done < <(resolve_products "$1")
  cmd_build "$1"
  echo "==> ship ${#images[@]} images to ${TARGET}"
  if [[ "$DRY_RUN" == "1" ]]; then
    echo "[dry-run] docker save ${images[*]} | gzip | ssh ${TARGET} 'gunzip | docker load'"
  else
    docker save "${images[@]}" | gzip -c | ssh "${SSH_OPTS[@]}" "$TARGET" 'gunzip -c | docker load'
  fi
}

cmd_sync() {
  remote "mkdir -p '$REMOTE_DIR/deploy/vps'"
  run rsync -az -e "ssh ${SSH_OPTS[*]}" "$ROOT/deploy/vps/" "$TARGET:$REMOTE_DIR/deploy/vps/"
  run rsync -az -e "ssh ${SSH_OPTS[*]}" "$ENV_FILE" "$TARGET:$REMOTE_DIR/.env.remote"
}

cmd_up() {
  local p
  while read -r p; do
    echo "==> up ${p}"
    remote "cd '$REMOTE_DIR/deploy/vps/$p' && docker compose --env-file '$REMOTE_DIR/.env.remote' up -d --pull never && docker compose --env-file '$REMOTE_DIR/.env.remote' ps"
  done < <(resolve_products "$1")
}

cmd_down() {
  local p
  while read -r p; do
    echo "==> down ${p}"
    remote "cd '$REMOTE_DIR/deploy/vps/$p' && docker compose --env-file '$REMOTE_DIR/.env.remote' down"
  done < <(resolve_products "$1")
}

cmd_status() { remote "docker ps --format 'table {{.Names}}\t{{.Status}}' | grep 'ayanlab-' || true"; }

cmd_logs() { remote "cd '$REMOTE_DIR/deploy/vps/$1' && docker compose logs --tail=200 -f ${2:-}"; }

# UI-only deploy: rebuilds and replaces just the <product>-ui image and container.
# The backend container and its image are not touched.
cmd_deploy_ui() {
  local p ui_dir
  while read -r p; do
    ui_dir="$(product_field "$p" 4)"
    echo "==> build ui ${p} (${PLATFORM})"
    run docker build --platform "$PLATFORM" -t "ayanlab/${p}-ui:latest" "$ROOT/$ui_dir"
    echo "==> ship ui ${p} to ${TARGET}"
    if [[ "$DRY_RUN" == "1" ]]; then
      echo "[dry-run] docker save ayanlab/${p}-ui:latest | gzip | ssh ${TARGET} 'gunzip | docker load'"
    else
      docker save "ayanlab/${p}-ui:latest" | gzip -c | ssh "${SSH_OPTS[@]}" "$TARGET" 'gunzip -c | docker load'
    fi
    echo "==> up ui ${p}"
    remote "cd '$REMOTE_DIR/deploy/vps/$p' && docker compose --env-file '$REMOTE_DIR/.env.remote' up -d --pull never ui && docker compose --env-file '$REMOTE_DIR/.env.remote' ps"
  done < <(resolve_products "$1")
}

case "${1:-help}" in
  check)  cmd_check ;;
  deploy-ui) cmd_sync; cmd_deploy_ui "${2:?products required}" ;;
  build)  cmd_build "${2:?products required}" ;;
  ship)   cmd_ship "${2:?products required}" ;;
  sync)   cmd_sync ;;
  up)     cmd_up "${2:?products required}" ;;
  down)   cmd_down "${2:?products required}" ;;
  status) cmd_status ;;
  logs)   cmd_logs "${2:?product required}" "${3:-}" ;;
  deploy) cmd_sync; cmd_ship "${2:?products required}"; cmd_up "${2}" ;;
  help|-h|--help|*) sed -n '2,15p' "$0" ;;
esac
