#!/usr/bin/env bash
# Locate a psql client on PATH or common Homebrew keg-only paths.
# Optional: PSQL_VIA_PYTHON=1 uses python3 + psycopg2 when psql is missing (no Docker).
resolve_psql() {
  PSQL_BIN=""
  PSQL_VIA_PYTHON=""
  if command -v psql >/dev/null 2>&1; then
    PSQL_BIN="$(command -v psql)"
    return 0
  fi
  if command -v brew >/dev/null 2>&1; then
    local brew_psql
    for prefix in libpq libpq@19 postgresql@16 postgresql@17 postgresql; do
      brew_psql="$(brew --prefix "${prefix}" 2>/dev/null)/bin/psql"
      if [[ -x "${brew_psql}" ]]; then
        PSQL_BIN="${brew_psql}"
        return 0
      fi
    done
  fi
  if [[ "${PSQL_VIA_PYTHON:-1}" == "1" ]] && command -v python3 >/dev/null 2>&1; then
    if python3 -c "import psycopg2" 2>/dev/null; then
      PSQL_VIA_PYTHON=1
      return 0
    fi
  fi
  return 1
}

psql_missing_help() {
  cat >&2 <<'EOF'
psql not found on this machine.

macOS (Homebrew client only — add to PATH after install):
  brew install libpq
  export PATH="$(brew --prefix libpq)/bin:$PATH"

If Homebrew build fails on Intel Mac, install psycopg2 and re-run (this repo auto-detects it):
  pip3 install psycopg2-binary

Or run migrations on the DB host over SSH if psql is installed there.
EOF
}

psql_exec() {
  if [[ -n "${PSQL_VIA_PYTHON:-}" ]]; then
    local runner="${PSQL_PYTHON_RUNNER:-}"
    if [[ -z "${runner}" ]]; then
      runner="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/psql-via-python.py"
    fi
    if [[ ! -f "${runner}" ]]; then
      echo "Missing ${runner}" >&2
      return 1
    fi
    python3 "${runner}" "$@"
    return
  fi
  "${PSQL_BIN}" "$@"
}