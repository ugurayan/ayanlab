#!/usr/bin/env bash
# ayanlab-vault launcher: backend | ui | mobile.
#
# Kullanim:
#   ./run-local.sh                 -> backend (Spring Boot), argumansiz
#   ./run-local.sh backend [args]  -> ayni, argumanlar mvn'e gider
#   ./run-local.sh ui [args]       -> ayanlab-vault-ui (Vite, http://localhost:3103)
#   ./run-local.sh mobile [args]   -> Flutter; cihaz: FLUTTER_DEVICE=ios ./run-local.sh mobile
#
# Ortam (varsayilan: remote -> repo kokundeki .env.remote, VPS DB):
#   ENV=local ./run-local.sh       -> .env.local
#   ENV_FILE=/yol/dosya ./run-local.sh

set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
export ENV="${ENV:-remote}"

# shellcheck source=scripts/lib/resolve-env-file.sh
source "$ROOT/scripts/lib/resolve-env-file.sh"
# shellcheck source=scripts/lib/mvn-install-libs.sh
source "$ROOT/scripts/lib/mvn-install-libs.sh"
# shellcheck source=scripts/lib/java21.sh
source "$ROOT/scripts/lib/java21.sh"
# shellcheck source=scripts/lib/map-db-env.sh
source "$ROOT/scripts/lib/map-db-env.sh"

run_backend() {
  ensure_java21 || exit 1
  mvn_install_libs "$ROOT"
  cd "$HERE/ayanlab-vault-backend"
  load_env_file "$ROOT"
  map_db_env VAULT || exit 1

  if [[ -z "${POSTGIS_URL:-}" && "${POSTGIS_HOST:-}" == "postgres" ]]; then
    export POSTGIS_HOST=localhost
  fi

  echo "Running Maven spring-boot:run"
  echo "  env file: ${ENV_FILE}"
  echo "  database: ${POSTGIS_HOST:-?}:${POSTGIS_PORT:-5432}/${POSTGIS_DB:-?} schema=${POSTGIS_SCHEMA:-?}"
  exec mvn -s "$ROOT/.mvn/settings-central.xml" spring-boot:run "$@"
}

# UI (Vite): node_modules yoksa once npm install
run_ui() {
  local ui_dir="$HERE/ayanlab-vault-ui"
  if ! command -v npm >/dev/null 2>&1; then
    echo "npm not found — Node.js 20+ gerekli" >&2
    exit 1
  fi
  cd "$ui_dir"
  if [[ ! -d node_modules ]]; then
    echo "UI bagimliliklari kuruluyor (npm install)"
    npm install
  fi
  echo "Running UI (vite dev): $ui_dir"
  exec npm run dev -- "$@"
}

# Mobile (Flutter): ./run-local.sh mobile [extra flutter run args]
# Device override: FLUTTER_DEVICE=ios ./run-local.sh mobile
run_mobile() {
  local mobile_dir="$HERE/ayanlab-vault-mobile"
  if ! command -v flutter >/dev/null 2>&1; then
    echo "flutter not found — Flutter SDK gerekli" >&2
    exit 1
  fi
  echo "Running flutter (${FLUTTER_DEVICE:-macos}): $mobile_dir"
  cd "$mobile_dir"
  flutter pub get
  exec flutter run -d "${FLUTTER_DEVICE:-macos}" "$@"
}

MODE="backend"
if [[ $# -gt 0 ]]; then
  case "$1" in
    backend|ui|mobile) MODE="$1"; shift ;;
  esac
fi
case "$MODE" in
  backend) run_backend "$@" ;;
  ui)      run_ui "$@" ;;
  mobile)  run_mobile "$@" ;;
esac
