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

## UI

- HRM `LoginPage` / `SignupPage` social buttons → `start` URL with `appKey=hrm` and app return URL.
- On return, persist tokens like password login; continue signup wizard or dashboard.

## Out of scope (this cycle)

- Mobile native SDK / token exchange (web redirect first).
- Account linking UI in settings (backend supports multi-identity; settings UX later).

## Implementation order (after this spec)

1. Entity + migration `UserOauthIdentity`
2. OAuth service + controller + SecurityConfig permitAll
3. Env config for four providers
4. HRM UI button wiring + callback landing
5. Flows already documented; keep in sync if paths change
