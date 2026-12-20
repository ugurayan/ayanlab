# Local Docker stack (all products, remote VPS database)

Every product runs locally in Docker: 8 backends, 8 UIs, plus Redis and Kafka. The **database is the remote VPS Postgres** (`POSTGIS_HOST` in `.env.remote`). Nothing local holds data.

Generated file: `docker/docker-compose.local.yml` (from `deploy/local/generate.py`, which reads `deploy/vps/products.tsv`). Regenerate after changing the product table or ports:

```bash
python3 deploy/local/generate.py
```

## Start / stop

```bash
# build images and start everything (first run takes a while: Maven and npm inside Docker)
docker compose --env-file .env.remote -f docker/docker-compose.local.yml up -d --build

# status and health
docker compose --env-file .env.remote -f docker/docker-compose.local.yml ps

# logs of one service
docker compose --env-file .env.remote -f docker/docker-compose.local.yml logs -f ayanlab-crm-backend

# stop (keeps containers), or remove containers
docker compose --env-file .env.remote -f docker/docker-compose.local.yml stop
docker compose --env-file .env.remote -f docker/docker-compose.local.yml down
```

`--env-file .env.remote` is required: the compose file reads `POSTGIS_HOST` and each product's `<PREFIX>_DB_*` from it.

## Ports (host)

| Product    | Backend | UI   | Open                              |
|------------|---------|------|-----------------------------------|
| platform   | 8102    | 3102 | http://localhost:3102             |
| vault      | 8103    | 3103 | http://localhost:3103             |
| hrm        | 8104    | 3104 | http://localhost:3104             |
| pms        | 8105    | 3105 | http://localhost:3105             |
| crm        | 8106    | 3106 | http://localhost:3106             |
| booking    | 8107    | 3107 | http://localhost:3107             |
| comm       | 8108    | 3108 | http://localhost:3108             |
| accounting | 8109    | 3109 | http://localhost:3109             |

Inside the containers the backends listen on 8080 and the UIs on 80. Each UI nginx proxies its API prefix and `/core/api/` to the containers by name, the same as on the VPS (`deploy/vps/<product>/ui-nginx.conf`). So the browser only talks to its own UI port.

## Database rules

- Every backend reads `POSTGIS_HOST/PORT/DB/USER/PASSWORD/SCHEMA` from `.env.remote` (`<PREFIX>_DB_*`). Accounting also gets `ACCOUNTING_DB_URL` built from the same host.
- `ddl-auto` is `update` everywhere. Do not use `create` or `create-drop` on the shared database.
- The platform catalog import creates demo users only on first create. Passwords are not overwritten on later starts (unless `AUTHZ_CATALOG_SYNC_PASSWORDS` is set).
- Accounting runs with `ACCOUNTING_DEMO_RESET=false` so it does not reset data on the remote database.

## Before first start

1. `.env.remote` has the `<PREFIX>_DB_*` values and `JWT_SECRET` / `PLATFORM_INTERNAL_TOKEN` (the same values for every product).
2. The remote roles and grants exist: `./scripts/01.remote_db_initialization.sh` (ACCOUNTING is in its prefix list). Without the accounting grants the accounting backend fails on Flyway with `permission denied`.
3. Docker has enough memory: 8 Spring Boot containers plus Kafka and Redis need roughly 8 GB or more.

## Start order

Redis and Kafka start first. The platform backend starts next and must report healthy (`/actuator/health`). The other backends wait for it, because each one publishes its authorization catalog to the platform on startup.
