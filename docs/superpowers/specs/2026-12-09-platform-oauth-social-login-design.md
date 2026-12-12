# Platform OAuth Social Login / Signup Design

**Date:** 2026-12-09  
**Status:** Approved (Authorization Code + `UserOauthIdentity`)  
**Related:** [`docs/Flows.md`](../../Flows.md) — Platform “Social login / signup”; HRM “Social buttons”

## Goal

Wire Google, Facebook, GitHub, and LinkedIn on HRM (and reusable for other apps) through platform `/core/api/oauth/**`, keeping the existing `User` table compatible.

## Decisions

| Topic | Choice |
|-------|--------|
| Protocol | Authorization Code (redirect), not client ID-token |
| Identity storage | New `UserOauthIdentity` table; no provider columns on `User` |
| Email collision | Link identity to existing `(email, appId)` user |
| Password column | Keep NOT NULL; social-only users get random unusable hash |
| Verified email from IdP | Set `isEmailVerified=true` |
| Path prefix | `/core/api/oauth/...` (aligned with auth→core rename) |

## Endpoints

- `GET /core/api/oauth/{provider}/start?appKey=&returnUrl=`
- `GET /core/api/oauth/{provider}/callback?code=&state=`
- Providers: `google` | `facebook` | `github` | `linkedin`

## UI (web)

- Password register/login go through **HRM** (`/hrm/api/user/register`, `/hrm/api/login`) — never Core from the browser.
- HRM `LoginPage` / `SignupPage` social buttons → Core `start` URL with `appKey=hrm` and app return URL (OAuth redirect exception).
- On return, persist tokens like password login; continue signup wizard or dashboard.

## Mobile (Flutter)

- Open system browser to the same `/core/api/oauth/{provider}/start` with `returnUrl` = app deep link (`ayanlabhrm://oauth/callback`).
- Handle deep link, store JWT, navigate to shell.
- No native IdP SDKs / secrets in the app for v1.

## Out of scope (this cycle)

- Account linking UI in settings (backend supports multi-identity; settings UX later).
- Native Google/Facebook SDKs (deep-link Authorization Code is enough for v1).

## Implementation order

1. Entity + DDL reference `UserOauthIdentity`
2. OAuth service + controller + SecurityConfig permitAll
3. Env config for four providers
4. HRM UI button wiring + callback landing
5. HRM mobile deep-link OAuth buttons
