#!/usr/bin/env bash
# Apply staffiq → hrm renames on Postgres (platform authz + HRM schema).
# Docker isteğe bağlı: USE_DOCKER_POSTGRES=1 ve çalışan ayanlab-postgres.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
# shellcheck source=lib/resolve-env-file.sh
source "${ROOT}/scripts/lib/resolve-env-file.sh"
cd "${ROOT}"

export ENV="${ENV:-remote}"
ENV_REL="$(resolve_env_file)"
[[ -f "${ROOT}/${ENV_REL}" ]] || { echo "Missing ${ROOT}/${ENV_REL}" >&2; exit 1; }
set -a
# shellcheck disable=SC1090
source "${ROOT}/${ENV_REL}"
set +a

PLATFORM_DB="${PLATFORM_DB_NAME:-ayanlab_platform}"
HRM_DB="${HRM_DB_NAME:-ayanlab_hrm}"
HRM_SCHEMA="${HRM_DB_SCHEMA:-hrm}"
PG_HOST="${POSTGIS_HOST:-${REMOTE_HOST:-localhost}}"
PG_PORT="${POSTGIS_PORT:-5432}"

# shellcheck source=lib/resolve-psql.sh
source "${ROOT}/scripts/lib/resolve-psql.sh"

PSQL_VIA_PYTHON=""
PSQL_BASE=()
PSQL=()
if [[ "${USE_DOCKER_POSTGRES:-}" == "1" ]] && docker ps --format '{{.Names}}' 2>/dev/null | grep -qx 'ayanlab-postgres'; then
  SUPER="${POSTGRES_SUPERUSER:-ayanlab_super}"
  PSQL=(docker exec -i ayanlab-postgres psql -v ON_ERROR_STOP=1 -U "${SUPER}")
elif resolve_psql; then
  PG_USER="${PSQL_ADMIN_USER:-${REMOTE_HOST_DB_USER:-${PLATFORM_DB_USER:-}}}"
  PG_PASS="${PSQL_ADMIN_PASSWORD:-${REMOTE_HOST_DB_PASSWORD:-${PLATFORM_DB_PASSWORD:-}}}"
  if [[ -z "${PG_USER}" || -z "${PG_PASS}" ]]; then
    echo "Set REMOTE_HOST_DB_* or PLATFORM_DB_* in ${ENV_REL}" >&2
    exit 1
  fi
  export PGPASSWORD="${PG_PASS}"
  PSQL_BASE=(-v ON_ERROR_STOP=1 -h "${PG_HOST}" -p "${PG_PORT}" -U "${PG_USER}")
  if [[ -n "${PSQL_VIA_PYTHON:-}" ]]; then
    echo "Using python3 + psycopg2 (no local psql binary)" >&2
  fi
else
  psql_missing_help
  exit 1
fi

run_psql() {
  local db="$1"
  shift
  if [[ -n "${PSQL_VIA_PYTHON:-}" ]]; then
    psql_exec "${PSQL_BASE[@]}" -d "${db}" "$@"
  elif [[ "${PSQL[0]:-}" == docker ]]; then
    "${PSQL[@]}" -d "${db}" "$@"
  elif [[ -n "${PSQL_BIN:-}" ]]; then
    "${PSQL_BIN}" "${PSQL_BASE[@]}" -d "${db}" "$@"
  else
    "${PSQL[@]}" -d "${db}" "$@"
  fi
}

echo "Platform authz (host=${PG_HOST} db=${PLATFORM_DB})"
if [[ -n "${PSQL_VIA_PYTHON:-}" ]]; then
  run_psql "${PLATFORM_DB}" -f "${ROOT}/scripts/db/migrate-staffiq-to-hrm.sql"
else
  run_psql "${PLATFORM_DB}" < "${ROOT}/scripts/db/migrate-staffiq-to-hrm.sql"
fi

echo "HRM domain schema (db=${HRM_DB})"
echo "Rename schema staffiq → ${HRM_SCHEMA} if present"
run_psql "${HRM_DB}" -c \
  "DO \$\$ BEGIN IF EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'staffiq') THEN
     EXECUTE 'ALTER SCHEMA staffiq RENAME TO ${HRM_SCHEMA}';
   ELSIF NOT EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = '${HRM_SCHEMA}') THEN
     EXECUTE 'CREATE SCHEMA ${HRM_SCHEMA}';
   END IF; END \$\$;"

echo "Done. Restart JVM backends (no Docker):"
echo "  ./run-apps.sh remote platform backend"
echo "  ./run-apps.sh remote hrm backend"