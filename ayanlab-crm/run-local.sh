#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
export ENV="${ENV:-local}"

# shellcheck source=scripts/lib/resolve-env-file.sh
source "$ROOT/scripts/lib/resolve-env-file.sh"
# shellcheck source=scripts/lib/mvn-install-libs.sh
source "$ROOT/scripts/lib/mvn-install-libs.sh"
source "$ROOT/scripts/lib/java21.sh"
ensure_java21 || exit 1

# Kullanim:
#   ./run-local.sh                 -> backend (Spring Boot), ENV'e gore (ENV=remote ile VPS DB)
#   ./run-local.sh backend [args]  -> ayni, argumanlar mvn'e gider
#   ./run-local.sh ui [args]       -> ayanlab-crm-ui (Vite, http://localhost:3106)
#   ./run-local.sh mobile [args]   -> Flutter; cihaz: FLUTTER_DEVICE=ios ./run-local.sh mobile

# UI (Vite): node_modules yoksa once npm install
run_ui() {
  local ui_dir="$HERE/ayanlab-crm-ui"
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
  local mobile_dir="$HERE/ayanlab-crm-mobile"
  if ! command -v flutter >/dev/null 2>&1; then
    echo "flutter not found — Flutter SDK gerekli" >&2
    exit 1
  fi
  echo "Running flutter (${FLUTTER_DEVICE:-macos}): $mobile_dir"
  cd "$mobile_dir"
  flutter pub get
  exec flutter run -d "${FLUTTER_DEVICE:-macos}" "$@"
}

case "${1:-}" in
  mobile)
    shift
    run_mobile "$@"
    ;;
  ui)
    shift
    run_ui "$@"
    ;;
  backend)
    shift
    ;;
esac


mvn_install_libs "$ROOT"
cd "$HERE/ayanlab-crm-backend"
load_env_file "$ROOT"

# shellcheck source=scripts/lib/map-db-env.sh
source "$ROOT/scripts/lib/map-db-env.sh"
map_db_env CRM || exit 1

if [[ -z "${POSTGIS_URL:-}" && "${POSTGIS_HOST:-}" == "postgres" ]]; then
  export POSTGIS_HOST=localhost
fi

echo "Running Maven spring-boot:run"
echo "  env file: ${ENV_FILE}"
echo "  database: ${POSTGIS_HOST:-?}/${POSTGIS_DB:-?} schema=${POSTGIS_SCHEMA:-?}"
exec mvn -s "$ROOT/.mvn/settings-central.xml" spring-boot:run "$@"
