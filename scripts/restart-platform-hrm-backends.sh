#!/usr/bin/env bash
# Restart platform then HRM JVM backends (HRM publishes authz/*.json on startup).
# Docker gerekmez — Postgres uzak (.env.remote) veya yerel olabilir.
#
# Arka plan (log: logs/*.log):
#   ENV=remote ./scripts/restart-platform-hrm-backends.sh
#
# Ön plan (Docker yok, iki terminal — önerilen):
#   ./run-apps.sh remote platform backend
#   ./run-apps.sh remote hrm backend
#
# Authz staffiq→hrm DB güncellemesi (psql, Docker opsiyonel):
#   ENV=remote ./scripts/db/apply-staffiq-to-hrm-migration.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=lib/resolve-env-file.sh
source "${ROOT}/scripts/lib/resolve-env-file.sh"
cd "${ROOT}"

export ENV="${ENV:-remote}"
ENV_REL="$(resolve_env_file)"
[[ -f "${ROOT}/${ENV_REL}" ]] || { echo "Missing ${ROOT}/${ENV_REL}" >&2; exit 1; }
export ENV_FILE="${ROOT}/${ENV_REL}"

mkdir -p "${ROOT}/logs"

kill_port() {
  local port="$1"
  local pids
  pids="$(lsof -ti tcp:"$port" -sTCP:LISTEN 2>/dev/null || true)"
  [[ -z "$pids" ]] && return 0
  echo "Stopping process on :$port ($pids)"
  # shellcheck disable=SC2086
  kill $pids 2>/dev/null || true
  sleep 1
  pids="$(lsof -ti tcp:"$port" -sTCP:LISTEN 2>/dev/null || true)"
  [[ -n "$pids" ]] && kill -9 $pids 2>/dev/null || true
}

wait_http() {
  local url="$1" max="${2:-300}" n=0
  until curl -sf -o /dev/null "$url"; do
    n=$((n + 2))
    if [[ "$n" -ge "$max" ]]; then
      echo "Timeout waiting for $url" >&2
      return 1
    fi
    sleep 2
  done
}

kill_port 8104
kill_port 8102

echo "Env: ${ENV} (${ENV_FILE})"
echo "Starting platform backend → logs/platform-backend.log"
nohup env ENV="$ENV" ENV_FILE="$ENV_FILE" SERVER_PORT=8102 \
  "${ROOT}/ayanlab-platform/scripts/run-backend.sh" \
  >>"${ROOT}/logs/platform-backend.log" 2>&1 &
echo "  PID $!"

if ! wait_http "http://localhost:8102/swagger-ui/index.html" 300; then
  tail -40 "${ROOT}/logs/platform-backend.log" >&2
  exit 1
fi
echo "Platform is up."

echo "Starting HRM backend → logs/hrm-backend.log"
nohup env ENV="$ENV" ENV_FILE="$ENV_FILE" SERVER_PORT=8104 \
  "${ROOT}/ayanlab-hrm/run-local.sh" \
  >>"${ROOT}/logs/hrm-backend.log" 2>&1 &
echo "  PID $!"

if ! wait_http "http://localhost:8104/swagger-ui/index.html" 300; then
  tail -40 "${ROOT}/logs/hrm-backend.log" >&2
  exit 1
fi
echo "HRM is up — authz catalog publish: grep -i catalog logs/hrm-backend.log"