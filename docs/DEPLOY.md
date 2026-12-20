# Deploy to remote VPS

Single entrypoint: **`./scripts/vps-deploy.sh`**. Images are built **locally** (`linux/amd64`), shipped to the VPS with `docker save | docker load`, and started there with the per-product compose files in `deploy/vps/<product>/`. **Nothing is built on the VPS and no source code is copied to it.**

The old `./scripts/deploy-remote-vps.sh` (rsync of the whole repo, `rsync --delete`, build on the VPS) is **retired**. It refuses to run unless `ALLOW_LEGACY_DEPLOY=1` is set. `./scripts/publish-vps.sh` only does local runs now (`MODE=local`).

---

## Prerequisites

- VPS with Docker and the Compose plugin. The external networks `dockers_proxy` (Nginx Proxy Manager) and `dockers_internal` (postgis, redis, kafka, platform backend) must exist.
- SSH access (`VPS_HOST`, `VPS_USER`, optional `SSH_KEY`). Defaults are in `scripts/vps-deploy.sh`.
- Repo-root `.env.remote` (gitignored) with DB, JWT and platform settings. It is copied to the VPS by `sync`.

---

## Product table and generated files

`deploy/vps/products.tsv` lists every product: UI host, API host, UI folder, backend folder and API prefix.

```bash
python3 deploy/vps/generate.py   # writes deploy/vps/<product>/compose.yml and ui-nginx.conf
```

Each product runs two containers on the external networks: the backend (`ayanlab/<product>-backend`, listens on 8080 inside its container) and the UI (`ayanlab/<product>-ui`, nginx). The UI nginx proxies its API prefix to the backend, and every non-platform UI also proxies `/core/api/` to the platform backend (login, tokens and permissions).

Container ports are internal, so they stay at 8080. Host and local development ports are the ones in [`PORTS.md`](PORTS.md) (backend 8102–8109, UI 3102–3109).

---

## Commands

```bash
./scripts/vps-deploy.sh check                 # docker, networks, postgis/redis/kafka/nginx on the VPS
./scripts/vps-deploy.sh build crm             # build backend + UI images locally (linux/amd64)
./scripts/vps-deploy.sh ship crm              # build + send the images to the VPS
./scripts/vps-deploy.sh sync                  # copy deploy/vps/ and .env.remote to the VPS (no source)
./scripts/vps-deploy.sh up crm                # docker compose up -d on the VPS (no build there)
./scripts/vps-deploy.sh deploy crm            # sync + ship + up (backend + UI)
./scripts/vps-deploy.sh deploy-ui crm         # sync + ship + up of the UI only
./scripts/vps-deploy.sh status | logs crm [service] | down crm
./scripts/vps-deploy.sh deploy accounting     # products: platform | hrm | vault | pms | crm | booking | comm | accounting | all
```

Dry run (prints only, nothing is sent): `DRY_RUN=1 ./scripts/vps-deploy.sh deploy accounting`

---

## First-time checklist (per product)

1. Fill `.env.remote`: the product's `<PREFIX>_DB_NAME/USER/PASSWORD/SCHEMA`, `JWT_SECRET`, `PLATFORM_INTERNAL_TOKEN`, `SSH_KEY`.
2. Provision roles and schemas on the shared Postgres once: `./scripts/01.remote_db_initialization.sh` (run from the laptop; the prefix list includes `ACCOUNTING`). It creates the role, the schema and the grants.
3. `python3 deploy/vps/generate.py` if `products.tsv` changed.
4. `./scripts/vps-deploy.sh deploy <product>`.
5. Smoke: `curl -sk https://<ui_host>/` and `https://<api_host>/actuator/health` once the proxy host exists.

For accounting, run the DB step (2) before the first deploy; otherwise the backend fails on Flyway with `permission denied`.

---

## Local full stack (no VPS)

```bash
MODE=local ./scripts/publish-vps.sh          # starts infra and the product compose files locally
./run-apps.sh                                # menu: each product's backend and UI on the ports in PORTS.md
```
