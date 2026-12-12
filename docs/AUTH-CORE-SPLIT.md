# Unified platform (ayanlab-platform)

Previous split (**auth :8101** + **core :8102**, and later `/auth/api` vs `/core/api` path prefixes) is merged into one backend and one HTTP root.

| Concern | Path | Package |
|---------|------|---------|
| Login, JWT, RBAC CRUD, places, infra | `/core/api/**` | `com.ayanlab.core.controller` (`AuthController`, entity CRUD, …) |
| Payments, bank, invoices, subscriptions | `/core/api/**` | `@CoreBusinessApi` controllers under `com.ayanlab.core.controller` |

**Deploy:** `ENV=local ./scripts/up-platform.sh`  
**Database:** `PLATFORM_DB_NAME` (default `ayanlab_platform`), schema `core` — Hibernate tables + seed loaders.  
**Config:** `ayanlabs.expose.auth-platform-apis: true` and `core-business-apis: true` in `ayanlab-platform-backend` `application.yml`.
