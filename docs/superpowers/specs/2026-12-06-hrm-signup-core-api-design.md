# HRM Signup + `/auth/api` → `/core/api` Design

**Date:** 2026-12-06  
**Status:** Approved approach (big-bang rename + cookie wizard; create at end)  
**Related:** `ayanlab-hrm/docs/Flows.md`

## Goal

1. Move all platform auth HTTP surfaces from `/auth/api/**` to `/core/api/**` (breaking, no dual-mount).
2. Rework HRM web signup into a multi-step wizard that validates each step, persists draft state in cookies, and performs create/register only on Finish.
3. Align platform register semantics with Flows: unverified user, approved self-profile, then email/mobile validation sends.

## Non-goals

- Flutter mobile signup rewrite (out of scope this cycle).
- HRM-backend proxy signup (UI calls platform `/core/api/register` directly).
- Keeping `/auth/api` compatibility shims.

## Architecture

### Path rename (platform)

| Before | After |
|--------|--------|
| `/auth/api/register` | `/core/api/register` |
| `/auth/api/login` | `/core/api/login` |
| `/auth/api/refresh` | `/core/api/refresh` |
| `/auth/api/confirm-email` | `/core/api/confirm-email` |
| `/auth/api/confirm-sms` | `/core/api/confirm-sms` |
| `/auth/api/forgot-*` / `reset-password` | `/core/api/...` |
| `/auth/api/infra/**` | `/core/api/infra/**` |
| `/auth/api/authorization/**` | `/core/api/authorization/**` |
| `/auth/api/apps/catalog` | `/core/api/apps/catalog` |
| `/auth/api/sessions` | `/core/api/sessions` |
| `/auth/api/me` (if present) | `/core/api/me` |

**Source of truth:** `ApiPathPrefixes` in `ayanlab-platform-core` — set auth base to `/core/api` (merge with `CORE` or redefine `AUTH = CORE`). Update `SecurityConfig` permitAll list, `AuthController` / `PlatformInfraController` mappings, `ayanlabs.authz-cache.api-base`, Vite proxies, HRM UI `authHttp` paths, HRM backend `PlatformInfraClient`, docs/scripts that curl `/auth/api`.

### Register semantics (platform `AuthService.register`)

On `POST /core/api/register` (header `x-app-id` / app context required):

1. Reject if `(email, appId)` or `(mobile, appId)` already exists — clear error message.
2. Create **User**: `isApproved=false`, `isEmailVerified=false`, `isMobileVerified=false`.
3. Create **UserProfile**: `isApproved=true`, `approvedBy` = new user id; `profileId`, `userId`, `orgId` if provided; `profileType` BUSINESS|WORKER when supplied.
4. Return JWT `accessToken` + `refreshToken` + user/profile ids (`userId`, `profileId`, `orgId`).
5. After tokens exist (same request or immediate follow-up with Bearer): call platform email-validation-send and mobile-validation-send APIs (existing confirm/template/OTP send endpoints under `/core/api`). Failures are logged, not hard-failing register if product prefers soft-fail — default: soft-fail with warn log (current pattern).

### HRM UI signup wizard

**Phases (order):**

1. **Account** — firstName, lastName, birthday, email, mobile, password. Client validation (age, email, phone, password strength). On Next → write cookie.
2. **Profile type** — Business | Worker. On Next → cookie.
3. **Branch**
   - **Business:** New vs Existing organization.
     - Existing: search after ≥3 chars, show top 10 orgs; select org; Finish label “Finish & Go to Home”.
     - New: organization fields with company validation; then Finish.
   - **Worker:** Industry & Job Role (optional Skip always available); then Finish.
4. **Finish** — assemble cookie draft → `POST /core/api/register` with account + `profileType`; then any org-link / HRM follow-up needed for new/existing org; store tokens; clear cookie; navigate `/app/dashboard`.

**Cookie:** name `hrm_signup_v1`, path `/signup` (or `/`), SameSite=Lax, not HttpOnly (client-written). JSON payload versioned. Password stored only for the draft session (document risk; prefer sessionStorage if security review rejects cookie for password — **decision:** use cookie for non-secret fields + sessionStorage for password, or encrypt-at-rest is YAGNI; **chosen:** cookie holds entire draft including password for UX continuity across refresh, cleared on Finish/logout; document in Flows).

**Per-step validation:** block Next until local validators pass; surface server field errors only after Finish register.

## Components / files (expected)

| Area | Files |
|------|--------|
| Path constant | `ayanlab-platform-core/.../ApiPathPrefixes.java`, `AuthzCacheProperties` |
| Controllers | `AuthController`, `PlatformInfraController`, authz snapshot controller |
| Security | `SecurityConfig` |
| Register logic | `AuthService.register`, user/profile create defaults |
| HRM UI | `SignupPage.tsx`, cookie helper module, `endpoints.ts`, `api/client.ts` Vite proxy |
| HRM backend clients | `PlatformInfraClient`, session controller comments |
| Docs | `ayanlab-hrm/docs/Flows.md`, README curl examples, CHECKLIST |

## Error handling

- Duplicate email/mobile+appId → 4xx with field errors map.
- Missing `x-app-id` → validation error.
- Org search &lt; 3 chars → no API call.
- Register network failure → keep cookie; show toast; stay on Finish.

## Testing

- Platform: SecurityConfig permits `/core/api/register` and `/core/api/login` without JWT; old `/auth/api/login` returns 401/404.
- Register creates user flags + approved profile; duplicate rejected.
- UI: cookie round-trip across refresh; Finish calls `/core/api/register` once.

## Out of scope follow-ups

- Mobile OTP/login path updates to `/core/api` (do in same rename sweep for compile/runtime clients that hardcode `/auth/api`).
- Platform UI login page path updates (must be in rename sweep or platform login breaks).
