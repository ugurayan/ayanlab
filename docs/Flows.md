# AYANLAB PLATFORM BACKEND

## Cross-cutting: client headers (all Core + product APIs)

Every request carries (see `.cursor/skills/ayanlabs-controller-headers/SKILL.md`):

| Header | Required |
|--------|----------|
| `X-Correlation-Id` | Always (request). Same value echoed as `correlationId` on `ApiResponse` (+ `timestamp`). |
| `X-App-Id` | Always |
| `X-Client-Type` | Always (`Web` / `Mobile` / …) |
| `X-Client-Token` | Unless `requireTokens=false` (register/login/public catalog) |
| `X-Client-Refresh-Token` | Unless `requireTokens=false` |
| `X-Client-Language` | Optional |

**Rule:** Product UIs (HRM, PMS, …) **never call Core directly**. They call their product backend (`/{app}/api/...`). Product backends call Core as service-to-service and forward the same headers (including `X-Correlation-Id`) for end-to-end log correlation.

**OAuth exception:** Browser/deep-link Authorization Code redirects may land on Core `/core/api/oauth/**` (IdP callback). Password register/login and day-to-day APIs still go through the product backend.

## Core identity paths

| Concern | Path |
|---------|------|
| Register | `POST /core/api/user/register` (alias: `POST /core/api/register`) |
| Login | `POST /core/api/login` |
| Refresh | `POST /core/api/refresh` |
| Me / session | `GET /core/api/me` |
| AuthZ effective | `GET /core/api/authorization/effective` |
| Email / SMS confirm | `POST /core/api/confirm-email`, `POST /core/api/confirm-sms` |
| Infra OTP | `POST /core/api/infra/otp/request`, `.../verify` |
| OAuth | `GET /core/api/oauth/{provider}/start\|callback` |

---

# AYANLAB PLATFORM UI

Platform admin UI may call `/core/api/**` (same deploy unit as Core). Product apps do not.

**SUPER_ADMIN** (seed: `ugur.ayan@gmail.com` / `superadmin` on app `core`) is Platform/Core god mode only — not HRM/IPMS product bypass. See [`docs/superpowers/specs/2026-12-09-platform-super-admin-design.md`](superpowers/specs/2026-12-09-platform-super-admin-design.md).

---

# AYANLAB HRM BACKEND

## 0. Cross-app language preference

- Canonical key: **`ayanlab.language`** (codes from `locales/ayanlab-locales.json`).
- **Web:** `localStorage` + cookie (`path=/`, `SameSite=Lax`, 1 year).
- **Mobile:** SharedPreferences `ayanlab.language` (migrates legacy `app.language`).
- Legacy web keys rewritten once: `ayanlab.locale`, `language`, `pms.locale`.
- Login screens expose a language picker before sign-in.

## 1. Sign up (password)

### Paths

| Actor | Path |
|-------|------|
| HRM UI → HRM | `POST /hrm/api/user/register` |
| HRM → Core | `POST /core/api/user/register` |

Same path shape on every product backend: `POST /{app}/api/user/register`.

### Wizard (HRM UI)

Draft in cookie `hrm_signup_v1`. **Create runs only on Finish.** Per-step client validation before Next.

#### Step 1 — Account

Ad, Soyad, Birthday, Email, Mobile, Password → cookie. No backend create yet.

#### Step 2 — Profile type

Business | Worker → cookie.

#### Step 3a — Business

New vs Existing org. Existing: search ≥3 chars, top 10, Finish. New: org fields, Finish.

#### Step 3b — Worker

Industry & Job Role (Skip allowed) → Finish.

#### Finish — Create (HRM orchestration)

1. UI → `POST /hrm/api/user/register` (headers: `X-Correlation-Id`, `X-App-Id`, `X-Client-Type`; no tokens) with account + `profileType` + optional `jobRoleIds` / `experiences` / `industryId`.
2. **HRM backend:**
   1. Call Core `POST /core/api/user/register` → User + Profile (`registrationStatus=Pending`, `isApproved=false`) + default `ProfileRole` (`WORKER` or `EMPLOYER`).
   2. Persist HRM `ProfileJobRole` / `ProfileExperience` for `profileId`.
   3. Seed `ProfileNotification` (registered + pending approval).
   4. **Async (soft-fail):** Core OTP email + SMS verification send.
3. Return tokens + ids; clear signup cookie; navigate Home (menus gated until admin `isApproved=true`).
4. Email/SMS verify updates User flags only — does **not** unlock menus. See spec `2026-12-09-signup-profile-approval-notifications-design.md`.

### Social buttons

- UI starts OAuth via Core redirect flow (see Platform OAuth). Prefer `appKey=hrm` + return URL into HRM SPA/deep link.
- After tokens exist, continue wizard or Home like password signup.

## 2. Login

| Actor | Path |
|-------|------|
| HRM UI → HRM | `POST /hrm/api/login` |
| HRM → Core | `POST /core/api/login` |

Response `data` (plus envelope `correlationId`, `timestamp`):

- `accessToken`, `refreshToken`
- `userId`, `profileId`, `orgId` (if any)
- `firstName`, `lastName`
- roles/permissions summary when available

Then forward to Home.

## 3. Home — AuthZ load + Redis

1. Home loads effective authz via HRM: `GET /hrm/api/authorization/snapshot` (cached).
2. HRM resolves permissions, roles, policy groups:
   - **Cache hit (Redis, TTL 1 day):** serve without Core.
   - **Miss / stale `av`:** Core `GET /core/api/authorization/effective`, then write Redis.
3. Same pattern for other product backends: local Redis authz cache, Core only on miss/stale.

Refresh: UI → `POST /hrm/api/refresh` → Core `/core/api/refresh` (not Core from browser).

---

# AYANLAB HRM UI / MOBILE

- Login/register/refresh/me/authz/places go to **HRM backend** only (`/hrm/api/**`).
- Always send `X-Correlation-Id`; display/store response `correlationId` when debugging E2E flows.
- Mobile: same paths against HRM API base; OAuth via system browser → Core start URL → deep link return.

## Mobile signup wizard

Same phases as web (`RegisterPage`):

1. Account — first/last name, birthday (≥18), email, mobile, password, terms. Draft → SharedPreferences `hrm_signup_v1`.
2. Profile type — Business | Worker.
3a. Business — New (org name) or Existing (search ≥3 chars); Finish.
3b. Worker — industry & job role (Skip allowed); Finish.
4. Finish → `POST /hrm/api/user/register` when `HRM_USE_REMOTE=true`; otherwise demo tokens. Then shell/home.

Create runs only on Finish (no mid-wizard Core/HRM create).
