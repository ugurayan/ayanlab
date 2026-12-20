#!/usr/bin/env bash
# Local mode only (MODE=local). The VPS path is retired: use ./scripts/vps-deploy.sh.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

MODE="${MODE:-vps}"
if [[ "${MODE}" == "local" ]]; then
  echo "MODE=local: starting infra + product compose on this machine" >&2
  docker compose -f "${ROOT}/docker/docker-compose.infra.yml" up -d
  PRODUCT="${PRODUCT:-all}"
  ALL_PRODUCTS=(ayanlab-platform ayanlab-vault ayanlab-hrm ayanlab-pms ayanlab-crm ayanlab-booking ayanlab-comm)
  products=()
  if [[ "${PRODUCT}" == "all" ]]; then
    products=("${ALL_PRODUCTS[@]}")
  else
    IFS=',' read -ra parts <<< "${PRODUCT}"
    for p in "${parts[@]}"; do
      case "${p}" in
        auth|core|platform) products+=(ayanlab-platform) ;;
        vault) products+=(ayanlab-vault) ;;
        hrm) products+=(ayanlab-hrm) ;;
        pms|ipms) products+=(ayanlab-pms) ;;
        crm) products+=(ayanlab-crm) ;;
        booking) products+=(ayanlab-booking) ;;
        comm) products+=(ayanlab-comm) ;;
        accounting) products+=(ayanlab-accounting) ;;
        ayanlab-*) products+=("${p}") ;;
      esac
    done
  fi
  for prod in "${products[@]}"; do
    [[ -f "${ROOT}/${prod}/docker-compose.yml" ]] || continue
    echo "==> ${prod}"
    (cd "${ROOT}/${prod}" && docker compose up -d --build)
  done
  exit 0
fi

exec "${ROOT}/scripts/deploy-remote-vps.sh" deploy "$@"
