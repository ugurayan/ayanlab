#!/usr/bin/env bash
# ayanlab-accounting launcher.
#
# Kullanım:
#   ./run-local.sh db              Yerel Postgres (Docker) başlat
#   ./run-local.sh db-stop         Yerel Postgres'i durdur
#   ./run-local.sh backend         Spring Boot (http://localhost:8090)
#   ./run-local.sh ui              Vite dev sunucusu (http://localhost:5180)
#   ./run-local.sh mobile [args]   Flutter (FLUTTER_DEVICE=macos|ios|android-id)
#   ./run-local.sh test            Backend + UI build + Flutter testleri
#   ./run-local.sh all             db + backend + ui (arka planda, loglar logs/ altında)
#
# Ortam:
#   ENV=remote  (varsayılan) .env.remote içindeki ACCOUNTING_DB_URL / USER / PASSWORD (VPS)
#   ENV=local   yerel Docker Postgres, port 5433 (ihtiyaç halinde)
#
# Not: ENV=remote Flyway migration'larını hedef veritabanında çalıştırır. VPS'te
# ayanlab-accounting için ayrı bir veritabanı olduğundan emin ol. Paylaşılan tabloların
# üzerine yazılmaması için yalnızca bu proje için ayrılmış DB kullan.

set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
BACKEND_DIR="$HERE/ayanlab-accounting-backend"
UI_DIR="$HERE/ayanlab-accounting-ui"
MOBILE_DIR="$HERE/ayanlab-accounting-mobile"
LOG_DIR="$HERE/logs"
FLUTTER_BIN="${FLUTTER_BIN:-$(command -v flutter 2>/dev/null || echo /Users/ugurayan/flutter/bin/flutter)}"

ENV_NAME="${ENV:-remote}"
export ENV="$ENV_NAME"

die() { echo "HATA: $*" >&2; exit 1; }

require() {
  command -v "$1" >/dev/null 2>&1 || die "'$1' bulunamadı. $2"
}

# Java 21 (Maven varsayılan olarak JAVA_HOME'a bakar; makinede 8 olabilir)
use_java21() {
  local home
  home="$(/usr/libexec/java_home -v 21 2>/dev/null || true)"
  [[ -n "$home" ]] || die "JDK 21 bulunamadı. 'brew install openjdk@21' ile kur."
  export JAVA_HOME="$home"
  export PATH="$JAVA_HOME/bin:$PATH"
}

# Ortam değerlerini belirle
load_db_env() {
  if [[ "$ENV_NAME" == "remote" ]]; then
    # Ortak .env.remote repo kökünde (diğer servisler ile aynı dosya)
    local file="$HERE/../.env.remote"
    [[ -f "$file" ]] || die "$file yok."
    set -a
    # shellcheck disable=SC1090
    source "$file"
    set +a
    # Accounting, ortak uzak veritabanında kendi şemasını kullanır (.env.remote):
    #   ACCOUNTING_DB_NAME    veritabanı adı (yoksa REMOTE_HOST_DB)
    #   ACCOUNTING_DB_USER    / ACCOUNTING_DB_PASSWORD
    #   ACCOUNTING_DB_SCHEMA  şema adı (varsayılan: accounting)
    : "${REMOTE_HOST:?.env.remote içinde REMOTE_HOST eksik}"
    export ACCOUNTING_DB_NAME="${ACCOUNTING_DB_NAME:-${REMOTE_HOST_DB:?ACCOUNTING_DB_NAME veya REMOTE_HOST_DB gerekli}}"
    export ACCOUNTING_DB_USER="${ACCOUNTING_DB_USER:?.env.remote içinde ACCOUNTING_DB_USER eksik}"
    export ACCOUNTING_DB_PASSWORD="${ACCOUNTING_DB_PASSWORD:?.env.remote içinde ACCOUNTING_DB_PASSWORD eksik}"
    export ACCOUNTING_DB_SCHEMA="${ACCOUNTING_DB_SCHEMA:-accounting}"
    export ACCOUNTING_DB_URL="jdbc:postgresql://${REMOTE_HOST}:${REMOTE_HOST_PORT:-5432}/${ACCOUNTING_DB_NAME}"
  elif [[ "$ENV_NAME" == "local" ]]; then
    export ACCOUNTING_DB_USER="${ACCOUNTING_DB_USER:-ayanlab}"
    export ACCOUNTING_DB_PASSWORD="${ACCOUNTING_DB_PASSWORD:-ayanlab}"
    export ACCOUNTING_DB_NAME="${ACCOUNTING_DB_NAME:-ayanlab_accounting}"
    export ACCOUNTING_DB_SCHEMA="${ACCOUNTING_DB_SCHEMA:-accounting}"
    export ACCOUNTING_DB_PORT="${ACCOUNTING_DB_PORT:-5433}"
    export ACCOUNTING_DB_URL="jdbc:postgresql://localhost:${ACCOUNTING_DB_PORT}/${ACCOUNTING_DB_NAME}"
  else
    die "Bilinmeyen ENV=$ENV_NAME (local veya remote)"
  fi
}

compose() {
  require docker "Docker Desktop'ı açın."
  docker info >/dev/null 2>&1 || die "Docker çalışmıyor. Docker Desktop'ı başlatın."
  (cd "$HERE" && docker compose -f docker-compose.yml "$@")
}

cmd_db() {
  if [[ "$ENV_NAME" == "remote" ]]; then
    echo "ENV=remote: yerel DB başlatılmadı (VPS kullanılacak)."
    return 0
  fi
  compose up -d accounting-db
  echo -n "Postgres hazır bekleniyor"
  for _ in $(seq 1 30); do
    if compose exec -T accounting-db pg_isready -U "$ACCOUNTING_DB_USER" >/dev/null 2>&1; then
      echo " — tamam (localhost:${ACCOUNTING_DB_PORT:-5433})"
      return 0
    fi
    echo -n "."
    sleep 1
  done
  die "Postgres zamanında hazır olmadı. 'docker compose logs accounting-db' ile bak."
}

cmd_db_stop() {
  compose stop accounting-db
}

cmd_backend() {
  require mvn "Maven kurulu olmalı (brew install maven)."
  use_java21
  load_db_env
  cmd_db >/dev/null
  cd "$BACKEND_DIR"
  echo "Backend başlatılıyor: db=$ACCOUNTING_DB_URL env=$ENV_NAME"
  exec mvn -q spring-boot:run
}

cmd_ui() {
  require npm "Node.js 20+ kurulu olmalı."
  cd "$UI_DIR"
  [[ -d node_modules ]] || npm install
  echo "UI başlatılıyor: http://localhost:5180 (API: ${ACCOUNTING_API_URL:-http://localhost:8090})"
  exec npm run dev
}

cmd_mobile() {
  [[ -x "$FLUTTER_BIN" ]] || die "Flutter bulunamadı ($FLUTTER_BIN). FLUTTER_BIN=/yol/flutter ile belirtin."
  cd "$MOBILE_DIR"
  "$FLUTTER_BIN" pub get >/dev/null
  local device="${FLUTTER_DEVICE:-macos}"
  local api="${API_BASE:-http://localhost:8090}"
  echo "Flutter başlatılıyor: device=$device API_BASE=$api"
  exec "$FLUTTER_BIN" run -d "$device" --dart-define=API_BASE="$api" "$@"
}

cmd_test() {
  use_java21
  require npm "Node.js kurulu olmalı."
  echo "== Backend testleri =="
  (cd "$BACKEND_DIR" && mvn -q -B test)
  echo "== UI build =="
  (cd "$UI_DIR" && { [[ -d node_modules ]] || npm install; } && npm run build)
  echo "== Mobil testleri =="
  (cd "$MOBILE_DIR" && "$FLUTTER_BIN" test)
  echo "Tüm testler geçti."
}

cmd_all() {
  mkdir -p "$LOG_DIR"
  load_db_env
  cmd_db
  use_java21
  (cd "$BACKEND_DIR" && nohup mvn -q spring-boot:run >"$LOG_DIR/backend.log" 2>&1 &)
  (cd "$UI_DIR" && { [[ -d node_modules ]] || npm install; } && nohup npm run dev >"$LOG_DIR/ui.log" 2>&1 &)
  echo "Başlatıldı:"
  echo "  backend  http://localhost:8090   log: $LOG_DIR/backend.log"
  echo "  ui       http://localhost:5180   log: $LOG_DIR/ui.log"
  echo "Mobil için: ./run-local.sh mobile"
}

usage() {
  sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'
}

case "${1:-}" in
  db) cmd_db ;;
  db-stop) cmd_db_stop ;;
  backend|"") cmd_backend ;;   # diğer ürünlerle aynı: argüman yoksa backend (run-apps.sh böyle çağırır)
  ui) cmd_ui ;;
  mobile) shift; cmd_mobile "$@" ;;
  test) cmd_test ;;
  all) cmd_all ;;
  -h|--help) usage ;;
  *) die "Bilinmeyen komut: $1 (bkz. ./run-local.sh --help)" ;;
esac
