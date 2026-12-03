# AyanLab platform acceptance checklist

Living specification for cross-cutting platform behavior. Use it as **acceptance criteria** when implementing features and as a **verification runbook** before releases.

**How to use**

1. Read each section’s *Requirement*.
2. Run the *Verification* commands (or manual steps) from the repo root unless noted.
3. Record outcomes in [Execution log](#execution-log).

Related docs: [README.platform.md](../README.platform.md), [CONTROLLER_API_HEADERS.md](../CONTROLLER_API_HEADERS.md), skill `.cursor/skills/ayanlabs-controller-headers/SKILL.md`.

---

## 1. API client headers (all backends)

### Requirement

Every client API call must send the headers below. All backends must validate them (reject or audit when missing or invalid, per service policy).

| Header | Required | Notes |
|--------|----------|--------|
| `X-Correlation-Id` | Yes | End-to-end tracing |
| `X-App-Id` | Yes* | Application UUID (*optional on public catalog when `requireAppId = false`) |
| `X-Client-Type` | Yes | `MOBILE` \| `DESKTOP` \| `WEB` |
| `X-Client-Token` | When `requireTokens = true` | Access token |
| `X-Client-Refresh-Token` | When `requireTokens = true` | Refresh token |

Optional: `X-Client-Language`.

**Application IDs** — defined in initialization JSON and mirrored in each service `application.yml` as `ayanlab.app-id`. Do not generate IDs at runtime.

| UUID | Code |
|------|------|
| `0cd4d187-f53e-4ebc-94cd-a601ab467094` | vault |
| `1e7c675c-53e5-41cc-ae94-8f09244c8f91` | core |
| `5fd9fde7-e513-40fb-9622-9ce3e9699f89` | crm |
| `931908e4-cc69-43d8-9078-11fa0568253f` | comm |
| `a080cf48-93a4-430c-a2d1-d0e3d3d231b2` | booking |
| `ad94b2d2-5022-4818-a785-55807ab139ba` | ipms |
| `c18c3e8e-a1ef-4a43-bc0e-3bdf287c9387` | auth |
| `f01ae844-85fd-48a0-90ed-8bdd7e0e48a6` | hrm |

Controllers must use `@ClientHeaders ClientHeadersPayload headers` (not per-method `@RequestHeader` for the standard block).

### Verification

```bash
# Platform backend must be up: ./run-apps.sh remote platform backend
curl -s -o /dev/null -w "without headers: %{http_code}\n" \
  http://localhost:8102/auth/api/apps/catalog

CID="verify-$(date +%s)"
curl -s -o /dev/null -w "with headers: %{http_code}\n" \
  -H "X-Correlation-Id: ${CID}" \
  -H "X-Client-Type: WEB" \
  -H "X-App-Id: 1e7c675c-53e5-41cc-ae94-8f09244c8f91" \
  http://localhost:8102/auth/api/apps/catalog
```

Expected: without headers → client error (e.g. 400); with headers → **200** and JSON `success: true` listing apps whose IDs match the table above.

Spot-check UIs attach headers: `ayanlab-platform-ui/src/api/headers.ts`, `ayanlab-hrm-ui/src/api/client.ts`.

---

## 2. Platform / core domain model

### Requirement

Introduce a **base entity** with: `isActive`, `isDeleted`, `isApproved`, `approvedBy`, `approvedAt`. All platform-domain entities extend this type (or an equivalent mapped superclass).

### Verification

```bash
rg -l 'class \w+ extends BaseEntity' ayanlab-platform/ayanlab-platform-backend
rg 'isDeleted|isApproved|approvedAt' \
  ayanlab-platform/ayanlab-platform-backend/src/main/java/com/ayanlab/core/entity/BaseEntity.java
```

Expected (target state): `BaseEntity` exposes all five flags; aggregates inherit them consistently.

**Current note:** `BaseEntity` today includes `isActive` and audit fields; `isDeleted` / approval columns exist on some aggregates (e.g. `UserProfile`, `CloudFile`) but are not yet centralized on the mapped superclass—track completion here.

---

## 3. Signup and approval

### Requirement

- Per-app rules control auto-approval vs manual approval; store rules in a **configuration** table keyed by `applicationId`.
- Suggested row shape: `id`, `applicationId`, `key`, `value`, `type` (`string`, `json`, `integer`, …). Persist as text; coerce on read in the configuration service.
- After signup, platform staff approve users and organizations when required (platform UI).
- Post-signup verification (config-driven per app):
  - Email: 6-digit code plus optional validation link (token in link not required).
  - SMS: 6-digit code plus optional validation link.
  - Validation routes accept `code` as a query parameter; on the wire the code is **Base64-encoded**. If `code` is absent, the UI collects it manually.
  - Each product UI defines its own validation paths.

### Verification

- Manual: register in a non-auto-approve app → record appears in platform **Approval** flows.
- Code review: configuration table + signup services read per-app keys (incremental delivery).

---

## 4. Login and session context

### Requirement

Allow login only when the user is **approved**, **active**, and **not deleted** (`isDeleted = false`).

On success:

- Issue access and refresh tokens; redirect to the app dashboard.
- App backends load permissions, roles, policies, and related data from the **platform backend**.
- Server-side cache TTL: default **1 hour**, overridable via **application_settings**.
- Suggested `application_settings` shape: `id`, `applicationId`, `displayName`, `description`, `key`, `value`, `type`.
- UI caches the same context in **localStorage**; eviction TTL per app (default **1 day** for now), delivered with backend responses.

### Verification

```bash
# Failed login should not return tokens (use a known-bad password)
curl -s -X POST http://localhost:8102/auth/api/login \
  -H "Content-Type: application/json" \
  -H "X-Correlation-Id: login-$(date +%s)" \
  -H "X-Client-Type: WEB" \
  -H "X-App-Id: 1e7c675c-53e5-41cc-ae94-8f09244c8f91" \
  -d '{"email":"nobody@example.com","password":"wrong"}' | head -c 300
```

Expected: error response, no `accessToken` in body. Successful login path is covered in platform UI E2E / manual QA.

AuthZ snapshot after login: `GET /auth/api/me` (with tokens) and `profileAuthz` caching in the platform UI.

---

## 5. Menus and navigation

### Requirement

- Menu visibility is resolved from the backend (or from data cached at login).
- If the user lacks access, redirect to login and require authentication.

### Verification

- With platform UI running (`./run-apps.sh remote platform ui`), open `http://localhost:3102/` logged out → unauthenticated routes redirect to login.
- After login, menu items match effective permissions for the active profile.

---

## 6. Sensitive client-side data

### Requirement

Permissions, roles, user policies, and similar payloads in **headers** and **localStorage** should be encrypted or encoded via a dedicated crypto/encoding service (Base64 minimum; stronger per security review).

### Verification

- Inspect browser devtools → Application → Local Storage after login: sensitive authz blobs should not appear as plain JSON permission lists (target state).

---

## 7. Remote VPS deployment

### Requirement

- Environment driven by **`.env.remote`** (host, DB, secrets, paths).
- Production topology: **nginx** reverse proxy in front of app containers or JVM processes.
- Single deploy entrypoint: **`scripts/deploy-remote-vps.sh`** (see [`DEPLOY.md`](DEPLOY.md)).
- DB bootstrap: `scripts/01.remote_db_initialization.sh` (also `./scripts/deploy-remote-vps.sh init-db`).
- Legacy rename **staffiq → hrm**: `scripts/db/migrate-staffiq-to-hrm.sql` applied via `scripts/db/apply-staffiq-to-hrm-migration.sh`.

### Verification

**Full VPS deploy** (rsync + Docker infra + products):

```bash
# Ensure VPS_HOST or REMOTE_HOST is set in .env.remote
DRY_RUN=1 ./scripts/deploy-remote-vps.sh deploy   # print plan
./scripts/deploy-remote-vps.sh deploy
./scripts/deploy-remote-vps.sh status
```

**Database migration** (no local `psql` required—uses `python3` + `psycopg2` when needed):

```bash
cd /Users/ugurayan/Projects/2027/ayanlab
ENV=remote ./scripts/db/apply-staffiq-to-hrm-migration.sh
```

**Runtime** (from developer machine against remote DB):

```bash
./run-apps.sh remote platform backend   # API :8102
./run-apps.sh remote hrm backend        # API :8104
```

---

## Execution log

Record date, environment (`remote` / `local`), and result when you run verifications.

| Step | Command / check | Status | Notes |
|------|-----------------|--------|-------|
| DB migration (staffiq → hrm) | `ENV=remote ./scripts/db/apply-staffiq-to-hrm-migration.sh` | ✅ Pass | 2026-11-29; psycopg2 path; host `147.93.138.158` |
| Platform API headers | `curl` apps catalog with/without headers | ✅ Pass | 200 with headers; catalog IDs match checklist §1 |
| Platform UI | `http://localhost:3102/` | ✅ Pass | HTTP 200; Vite on :3102 |
| Platform backend | `lsof -i :8102` + catalog curl | ✅ Pass | JVM listening; API responsive |
| Actuator aggregate health | `GET /actuator/health` | ⚠️ Partial | Returns `DOWN` while app APIs respond—treat as infra probe gap, not user-facing outage |
| HRM backend | `lsof -i :8104` | ✅ Pass | JVM listening on :8104 |
| Base entity flags (§2) | Code review | ⬜ Open | `isDeleted` / approval not yet on shared `BaseEntity` |
| Signup config table (§3) | Code review | ⬜ Open | Per checklist target schema |
| Client-side crypto (§6) | Manual browser | ⬜ Open | Not yet enforced uniformly |
| VPS deploy script | `./scripts/deploy-remote-vps.sh` | ✅ Added | nginx reverse-proxy config on host still manual |

---

## Quick smoke (copy-paste)

```bash
cd /Users/ugurayan/Projects/2027/ayanlab
ENV=remote ./scripts/db/apply-staffiq-to-hrm-migration.sh
CID="smoke-$(date +%s)"
curl -sf -H "X-Correlation-Id: ${CID}" -H "X-Client-Type: WEB" \
  -H "X-App-Id: 1e7c675c-53e5-41cc-ae94-8f09244c8f91" \
  http://localhost:8102/auth/api/apps/catalog >/dev/null && echo "platform API OK"
curl -sf -o /dev/null http://localhost:3102/ && echo "platform UI OK"
```