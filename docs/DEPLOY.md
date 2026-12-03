# Deploy to remote VPS

Single entrypoint: **`./scripts/deploy-remote-vps.sh`** (config from **`.env.remote`**).

Legacy alias: `./scripts/publish-vps.sh` → same full deploy.

---

## Prerequisites

- VPS with **Docker** + **Docker Compose** plugin
- SSH access (`VPS_USER` + `VPS_HOST` / `REMOTE_HOST`, optional `SSH_KEY`)
- Repo-root **`.env.remote`** (gitignored) with DB, Redis, JWT, and host settings

---

## `.env.remote` keys used for deploy

| Variable | Purpose |
|----------|---------|
| `VPS_HOST` or `REMOTE_HOST` or `POSTGIS_HOST` | SSH / deploy target |
| `VPS_USER` | SSH user (default `root`) |
| `REMOTE_DIR` | Remote checkout (default `/root/dockers/ayanlab`) |
| `SSH_KEY` | Optional private key path |
| `PRODUCT` | `all` or `platform,hrm,…` |
| `*_DB_*`, Redis, JWT, Kafka | Copied to VPS as `.env.remote` (+ `.env` symlink) |

---

## Commands

```bash
# Full deploy: rsync → infra (postgres/redis/kafka) → product stacks
./scripts/deploy-remote-vps.sh deploy

# Only sync code + env file
./scripts/deploy-remote-vps.sh sync

# Only shared infra on VPS
./scripts/deploy-remote-vps.sh infra

# Only selected products (infra already up)
PRODUCT=platform,hrm ./scripts/deploy-remote-vps.sh up

# Remote docker status / logs / shell
./scripts/deploy-remote-vps.sh status
./scripts/deploy-remote-vps.sh logs ayanlab-platform-backend
./scripts/deploy-remote-vps.sh ssh

# Provision Postgres roles/schemas from your laptop (uses REMOTE_HOST_DB_*)
./scripts/deploy-remote-vps.sh init-db
# same as: ./scripts/01.remote_db_initialization.sh
```

Dry-run (no SSH writes):

```bash
DRY_RUN=1 ./scripts/deploy-remote-vps.sh deploy
```

Skip steps:

```bash
SKIP_SYNC=1 ./scripts/deploy-remote-vps.sh deploy   # rebuild only
SKIP_INFRA=1 PRODUCT=hrm ./scripts/deploy-remote-vps.sh deploy
```

---

## First-time checklist

1. Fill `.env.remote` (`REMOTE_HOST`, DB passwords, Redis, `JWT_SECRET`, `PLATFORM_INTERNAL_TOKEN`).
2. `./scripts/deploy-remote-vps.sh init-db` — create DB roles/schemas (once).
3. `./scripts/deploy-remote-vps.sh deploy` — sync + Docker stacks.
4. Point **nginx** (on VPS) at app ports (`8102` platform, `8104` HRM, …) — see [`PORTS.md`](PORTS.md).
5. Smoke: `curl http://$VPS_HOST:8102/actuator/health`

Optional laptop → remote DB without Docker deploy: `./run-apps.sh remote platform backend`.

---

## Local full stack (no VPS)

```bash
MODE=local ./scripts/publish-vps.sh
# or
docker compose -f docker/docker-compose.infra.yml up -d
PRODUCT=platform ./scripts/publish-vps.sh   # with MODE=local
```

---

## PMS (`ayanlab-pms`)

| Component | Host port (typical) | Compose / script |
|-----------|---------------------|------------------|
| Backend | `8105` | product compose / `./run-apps.sh` |
| Web UI | Vite / nginx | product UI image |
| Mobile | — | `flutter run` in `ayanlab-pms-mobile` |

- DB schema: `ipms` — [`DATABASES.md`](DATABASES.md)
- Demo seed: `IPMS_LOAD_DEMO_DATA=true`, `IPMS_DEMO_ORG_ID=<uuid>`
