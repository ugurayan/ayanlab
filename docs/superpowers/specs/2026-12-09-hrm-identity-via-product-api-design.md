# HRM identity via product API (UI never hits Core)

**Date:** 2026-12-09  
**Status:** Implemented  
**Related:** [`docs/Flows.md`](../../Flows.md)

## Decisions

| Topic | Choice |
|-------|--------|
| UI → Core | Forbidden for register/login/refresh/me/authz/places/change-password |
| Path name | `register` (not `registration`): `POST /hrm/api/user/register`, Core `POST /core/api/user/register` |
| AuthZ cache | Existing `ProfileAuthzCacheService` + Redis; TTL **1 day**; warm on login/register |
| Verification | Async soft-fail OTP sends after register |
| Correlation | Request `X-Correlation-Id`; response `ApiResponse.correlationId` + `timestamp` |

## Endpoints (HRM)

- `POST /hrm/api/user/register`
- `POST /hrm/api/login`
- `POST /hrm/api/refresh`
- `GET /hrm/api/me`
- `GET /hrm/api/authorization/snapshot` (shared authz-cache controller)
- `GET /hrm/api/places/autocomplete`
- `POST /hrm/api/change-password`

## OAuth exception

Browser/deep-link may open Core `/core/api/oauth/**/start|callback` (Authorization Code). Password and session APIs stay on HRM.
