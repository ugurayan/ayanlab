# Platform SUPER_ADMIN (god mode)

**Date:** 2026-12-09  
**Status:** Implemented  
**Scope:** Platform UI + Core `/core/api/**` only (not HRM/IPMS product authz)

## Goal

A distinct `SUPER_ADMIN` core role that can see and do everything in the Platform admin UI and Core APIs, including cross-app Core data (users, profiles, plans, etc.).

## Decisions

| Topic | Choice |
|-------|--------|
| Mechanism | Role-flag bypass in `AppSecurityContext` (`SUPER_ADMIN`), not a `*:*:*` permission |
| Product apps | No god bypass in HRM/IPMS UI or product backends |
| Seed | `ugur.ayan@gmail.com` / `superadmin` → `SUPER_ADMIN`; `ugur.ayan.us@gmail.com` stays `ADMIN` |
| Legacy `ADMIN` | Still full Platform UI menu bypass + `core:*:*` grants |

## Behavior

1. JWT / effective authz includes role code `SUPER_ADMIN`.
2. `AppSecurityContext.hasPermission` / `hasRole` return true → `@RequirePermission` / `@RequireAppRole` allow.
3. Core app-scope asserts (`ProfileScopeSupport`, `UserService`, billing/subscription helpers) skip for `SUPER_ADMIN`.
4. Platform UI `canAccess` treats `SUPER_ADMIN` (and `ADMIN`) as full access.

## Out of scope

- Promoting SUPER_ADMIN into product-app sessions automatically.
- Changing multi-tenant org isolation beyond Core app-id checks.
