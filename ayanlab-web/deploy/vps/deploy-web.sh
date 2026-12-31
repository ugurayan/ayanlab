#!/usr/bin/env bash
# =============================================================================
# deploy-web.sh — ship the AyanLab corporate site (ayanlab-web) to the VPS
# =============================================================================
#   ./deploy/vps/deploy-web.sh check      # docker, dockers_proxy network, NPM container on the VPS
#   ./deploy/vps/deploy-web.sh build      # build ayanlab/web:latest locally (linux/amd64)
#   ./deploy/vps/deploy-web.sh ship       # build + docker save | ssh docker load
#   ./deploy/vps/deploy-web.sh install    # add the ayanlab_web service to the stack compose (idempotent, backed up)
#   ./deploy/vps/deploy-web.sh up         # docker compose up -d ayanlab_web on the VPS
#   ./deploy/vps/deploy-web.sh proxy      # create Nginx Proxy Manager host + Let's Encrypt cert for WEB_DOMAINS
#   ./deploy/vps/deploy-web.sh deploy     # ship + install + up (run proxy separately, after DNS points here)
#   ./deploy/vps/deploy-web.sh status | logs
#
# Read from repo-root .env.remote (never printed):  VPS_HOST, VPS_USER, SSH_KEY
# Env overrides:
#   VPS_HOST       target IP            (default 147.93.138.158)
#   VPS_USER       SSH user             (default root)
#   STACK_DIR      dir with the stack compose on the VPS (default /root/dockers)
#   WEB_DOMAINS    comma-separated domains for the proxy host, e.g. "www.example.com,example.com"
#   LE_EMAIL       Let's Encrypt contact email (required for `proxy`)
#   NPM_EMAIL      Nginx Proxy Manager admin email      (required for `proxy`, prompted if unset)
#   NPM_PASSWORD   Nginx Proxy Manager admin password   (required for `proxy`, prompted if unset)
#   NPM_LOCAL_PORT local port for the SSH tunnel to NPM admin API (default 8181)
#   DRY_RUN=1      print actions only
# =============================================================================
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
ENV_FILE="${ROOT}/../.env.remote"
SERVICE_FILE="${ROOT}/deploy/vps/ayanlab-web.service.yml"
IMAGE="ayanlab/web:latest"
CONTAINER="ayanlab_web"

env_value() { # one key from .env.remote, not sourced, value never echoed by this script
  [[ -f "$ENV_FILE" ]] && grep -E "^$1=" "$ENV_FILE" | tail -1 | cut -d= -f2- | sed -e 's/^"//' -e 's/"$//' || true
}

VPS_HOST="${VPS_HOST:-$(env_value VPS_HOST)}"; VPS_HOST="${VPS_HOST:-147.93.138.158}"
VPS_USER="${VPS_USER:-$(env_value VPS_USER)}"; VPS_USER="${VPS_USER:-root}"
SSH_KEY="${SSH_KEY:-$(env_value SSH_KEY)}"
STACK_DIR="${STACK_DIR:-/root/dockers}"
PLATFORM="${PLATFORM:-linux/amd64}"
NPM_LOCAL_PORT="${NPM_LOCAL_PORT:-8181}"
DRY_RUN="${DRY_RUN:-0}"

SSH_OPTS=(-o StrictHostKeyChecking=accept-new)
[[ -n "$SSH_KEY" ]] && SSH_OPTS+=(-i "$SSH_KEY")
TARGET="${VPS_USER}@${VPS_HOST}"

run()    { if [[ "$DRY_RUN" == "1" ]]; then echo "[dry-run] $*"; else "$@"; fi; }
remote() { if [[ "$DRY_RUN" == "1" ]]; then echo "[dry-run] ssh ${TARGET}: $*"; else ssh -n "${SSH_OPTS[@]}" "$TARGET" "$@"; fi; }

cmd_check() {
  remote "docker version --format '{{.Server.Version}}' && \
    (docker network inspect dockers_proxy >/dev/null 2>&1 && echo 'network dockers_proxy: ok' || echo 'network dockers_proxy: MISSING') && \
    (docker ps --format '{{.Names}}' | grep -qx nginx && echo 'nginx proxy manager: running' || echo 'nginx proxy manager: NOT running')"
}

cmd_build() {
  echo "building ${IMAGE} (${PLATFORM})"
  run docker buildx build --platform "$PLATFORM" -t "$IMAGE" --load "${ROOT}"
}

cmd_ship() {
  cmd_build
  if [[ "$DRY_RUN" == "1" ]]; then
    echo "[dry-run] docker save ${IMAGE} | gzip | ssh ${TARGET} 'gunzip | docker load'"
  else
    docker save "$IMAGE" | gzip -c | ssh "${SSH_OPTS[@]}" "$TARGET" 'gunzip -c | docker load'
  fi
}

# Adds the ayanlab_web service before the top-level `networks:` key of the stack compose.
# Skips if it is already there. Keeps a timestamped backup and restores it if validation fails.
cmd_install() {
  [[ -f "$SERVICE_FILE" ]] || { echo "missing $SERVICE_FILE" >&2; exit 1; }
  run scp "${SSH_OPTS[@]}" "$SERVICE_FILE" "$TARGET:/tmp/ayanlab-web.service.yml"
  remote "set -euo pipefail
    cd '${STACK_DIR}'
    if grep -q '^  ${CONTAINER}:' docker-compose.yml; then echo 'ayanlab_web already in compose: skipped'; exit 0; fi
    BAK=\"docker-compose.yml.bak-\$(date +%Y%m%d%H%M%S)\"
    cp docker-compose.yml \"\$BAK\"
    awk -v f=/tmp/ayanlab-web.service.yml '/^networks:/ && !done { while ((getline l < f) > 0) print l; print \"\"; done=1 } { print }' docker-compose.yml > docker-compose.yml.new
    mv docker-compose.yml.new docker-compose.yml
    if docker compose config -q; then
      echo \"ayanlab_web added to compose (backup: \$BAK)\"
    else
      mv \"\$BAK\" docker-compose.yml; echo 'compose validation failed: restored backup' >&2; exit 1
    fi"
}

cmd_up() {
  remote "cd '${STACK_DIR}' && docker compose up -d ${CONTAINER} && docker compose ps ${CONTAINER}"
}

cmd_status() { remote "docker ps --filter name=${CONTAINER} --format 'table {{.Names}}\t{{.Status}}'"; }
cmd_logs()   { remote "docker logs --tail=200 ${CONTAINER}"; }

# Creates the NPM proxy host and a Let's Encrypt certificate through the NPM admin API.
# The API is reached through an SSH tunnel to 127.0.0.1:81 on the VPS (port 81 is not exposed here).
cmd_proxy() {
  [[ -n "${WEB_DOMAINS:-}" ]] || { echo "WEB_DOMAINS is required, e.g. WEB_DOMAINS=www.example.com,example.com" >&2; exit 1; }
  [[ -n "${LE_EMAIL:-}" ]] || { echo "LE_EMAIL is required for the Let's Encrypt certificate" >&2; exit 1; }
  if [[ -z "${NPM_EMAIL:-}" ]]; then read -r -p "NPM admin email: " NPM_EMAIL; fi
  if [[ -z "${NPM_PASSWORD:-}" ]]; then read -r -s -p "NPM admin password: " NPM_PASSWORD; echo; fi
  [[ "$DRY_RUN" == "1" ]] && { echo "[dry-run] would create proxy host for ${WEB_DOMAINS} -> ${CONTAINER}:80 with Let's Encrypt"; return 0; }

  local api="http://127.0.0.1:${NPM_LOCAL_PORT}/api"
  ssh "${SSH_OPTS[@]}" -f -N -L "${NPM_LOCAL_PORT}:127.0.0.1:81" "$TARGET"
  trap 'pkill -f "ssh.*-L ${NPM_LOCAL_PORT}:127.0.0.1:81" 2>/dev/null || true' EXIT
  sleep 2

  local token
  token="$(NPM_EMAIL="$NPM_EMAIL" NPM_PASSWORD="$NPM_PASSWORD" python3 -c '
import json, os, sys, urllib.request
req = urllib.request.Request(sys.argv[1] + "/tokens", data=json.dumps({"identity": os.environ["NPM_EMAIL"], "secret": os.environ["NPM_PASSWORD"], "expiry": "1d"}).encode(), headers={"Content-Type": "application/json"})
print(json.load(urllib.request.urlopen(req))["token"])' "$api")"
  auth="Authorization: Bearer ${token}"
  json() { curl -fsS -H "$auth" -H "Content-Type: application/json" "$@"; }

  local domains_json
  domains_json="$(python3 -c 'import json,sys; print(json.dumps([d.strip() for d in sys.argv[1].split(",") if d.strip()]))' "$WEB_DOMAINS")"

  if json "$api/nginx/proxy-hosts" | python3 -c 'import json,sys; d=json.load(sys.stdin); sys.exit(0 if any(set(h["domain_names"]) & set(sys.argv[1:]) for h in d) else 1)' $(echo "$WEB_DOMAINS" | tr ',' ' '); then
    echo "a proxy host already exists for one of: ${WEB_DOMAINS}. Nothing changed. Remove or edit it in NPM first." >&2
    exit 1
  fi

  local cert_id
  cert_id="$(json -X POST "$api/nginx/certificates" -d "{\"domain_names\": ${domains_json}, \"provider\": \"letsencrypt\", \"meta\": {\"letsencrypt_email\": \"${LE_EMAIL}\", \"letsencrypt_agree\": true, \"dns_challenge\": false}}" | python3 -c 'import json,sys; print(json.load(sys.stdin)["id"])')"
  echo "certificate id: ${cert_id}"

  json -X POST "$api/nginx/proxy-hosts" -d "{\"domain_names\": ${domains_json}, \"forward_scheme\": \"http\", \"forward_host\": \"${CONTAINER}\", \"forward_port\": 80, \"certificate_id\": ${cert_id}, \"ssl_forced\": true, \"http2_support\": true, \"block_exploits\": true, \"allow_websocket_upgrade\": false, \"caching_enabled\": false, \"advanced_config\": \"\", \"meta\": {}}" >/dev/null
  echo "proxy host created: ${WEB_DOMAINS} -> ${CONTAINER}:80 (TLS)"
}

case "${1:-help}" in
  check)   cmd_check ;;
  build)   cmd_build ;;
  ship)    cmd_ship ;;
  install) cmd_install ;;
  up)      cmd_up ;;
  proxy)   cmd_proxy ;;
  deploy)  cmd_ship; cmd_install; cmd_up ;;
  status)  cmd_status ;;
  logs)    cmd_logs ;;
  help|-h|--help|*) sed -n '2,22p' "$0" ;;
esac
