# HRM test access

Password for every account below: **`password`**

- **UI picker:** http://localhost:3104/login → Quick select / hesap listesi  
- **Source of truth (UI):** `ayanlab-hrm-ui/src/data/constants/demoAccounts.ts`  
- **Seeded into platform DB (HRM):** `ayanlab-hrm-backend/src/main/resources/authz/users.json`  
- **Seeded into platform DB (Core / platform level):** `ayanlab-platform/ayanlab-platform-backend/src/main/resources/db/authz/core.json` (`users`)  
- **Platform copy of the HRM catalog:** `ayanlab-platform/ayanlab-platform-backend/src/main/resources/db/authz/hrm.json` (regenerated from the HRM `authz/` files)

Account names: `<group>.<persona>@<domain>`. Groups: `superuser` / `platform.*` (platform), `admin.*` (HRM admin/system), `org.*` (organization), `agent.*` (organization agent), `worker.*` (worker), `multi.*` (several profiles at once).  
Accounts with the **`not-approved.`** prefix have `RegistrationStatus=Pending`: they can sign in, but the profile is not approved, so menus stay locked. Every other demo account is **Approved**. Seeds are re-applied on each backend start, so existing rows are updated to match.

## Platform (Core + HRM)

| Email | Core role | HRM role | Effect |
|-------|-----------|----------|--------|
| `superuser@platform.test` | `SUPER_ADMIN` | `ADMIN` (`hrm:*:*`) | **Super user.** God mode in Core (role bypass) and every HRM permission. Sees everything. |
| `platform.admin@platform.test` | `ADMIN` | `PLATFORM_ADMIN` + `SYSTEM_ADMIN` | Full admin without the god-mode bypass. |
| `next.is.future@icloud.com` | — | `PLATFORM_ADMIN` + `SYSTEM_ADMIN` | Owner login (not a fixture). |

Core `USER` role has no policy groups; no demo account uses it.

## HRM admin / system (doc 09)

| Email | Role | Effect |
|-------|------|--------|
| `admin.full@hrm.test` | `ADMIN` | All HRM permissions |
| `admin.app-owner@hrm.test` | `APP_OWNER` | Rules / catalogs; no solo document approve |
| `admin.sysadmin@hrm.test` | `SYSADMIN` | Accounts & settings; no document content |
| `admin.senior-reviewer@hrm.test` | `SENIOR_REVIEWER` | All review queues + bulk |
| `admin.reviewer@hrm.test` | `REVIEWER` | Assigned review queues |
| `admin.employer-verifier@hrm.test` | `EMPLOYER_VERIFIER` | Employer registration / listing only |
| `admin.auditor@hrm.test` | `AUDITOR` | Audit + reports, read-only |
| `admin.support@hrm.test` | `SUPPORT` | Help desk; no documents |
| `admin.users-only@hrm.test` | `SYSTEM_ADMIN` | Users module only |
| `admin.orgs-only@hrm.test` | `SYSTEM_ADMIN` | Organizations module only |
| `admin.system@hrm.test` | `DEMO_SYSTEM_ADMIN` | Users, orgs, taxonomy, audit |
| `admin.system-user@hrm.test` | `DEMO_SYSTEM_USER` | Support desk only |

## Organization

| Email | Role / org | Effect |
|-------|------------|--------|
| `org.admin@acme.test` | `ORG_ADMIN` · Acme Retail | Full org administration |
| `org.manager@acme.test` | `LOCATION_MANAGER` · Acme Retail | Locations & shifts |
| `org.hiring@acme.test` | `HIRING_MANAGER` · Acme Retail | Shifts & recruiting |
| `org.finance@acme.test` | `ORG_FINANCE` · Acme Retail | Finance screens |
| `org.finance-only@acme.test` | `ORG_FINANCE` | Finance screens only |
| `org.screens@acme.test` | `DEMO_ORG_SCREENS` | Read-only org screens; no finance |
| `org.auth-read@acme.test` | `DEMO_AUTH_USER_ORG` + `STAFF` | Signs in as user and org; read-only org |
| `org.harbor@hrm.test` | `ORG_ADMIN` · Harbor Catering | Food & beverage shifts |
| `org.northline@hrm.test` | `ORG_ADMIN` · Northline Logistics | Warehouse shifts |
| `org.cityline@hrm.test` | `ORG_ADMIN` · Cityline Retail | Retail / cashier shifts |

## Organization agent

| Email | Role | Approval | Effect |
|-------|------|----------|--------|
| `agent.approved@staffing.test` | `AGENT_USER` · Acme | **Approved** | Staffing agent with full profile menus |
| `agent.not-approved@staffing.test` | `AGENT_USER` · Acme | **Approved** (legacy name) | Same as approved agent |
| `not-approved.agent@staffing.test` | `AGENT_USER` · Acme | **Not approved** (`Pending`) | Same roles; menus locked until approval |

## Worker

| Email | Approval | Notes |
|-------|----------|-------|
| `worker.approved@hrm.test` | **Approved** | Multi-skill (barista / cashier / warehouse), full data |
| `worker.kitchen@hrm.test` | Approved | Kitchen |
| `worker.front-of-house@hrm.test` | Approved | Front of house |
| `worker.warehouse@hrm.test` | Approved | Warehouse |
| `worker.facilities@hrm.test` | Approved | Facilities |
| `worker.not-approved@hrm.test` | **Approved** (legacy name) | Full worker access |
| `not-approved.worker@hrm.test` | **Not approved** (`Pending`) | Signs in; profile not approved |

## Multi-profile (several profiles on one account)

| Email | Profiles | Roles |
|-------|----------|-------|
| `multi.user-only@hrm.test` | user | `STAFF` |
| `multi.worker-org@hrm.test` | worker, organization | `WORKER`, `ORG_ADMIN` |
| `multi.worker-system@hrm.test` | worker, system | `WORKER`, `SYSTEM_ADMIN` |
| `multi.org-system@hrm.test` | organization, system | `ORG_ADMIN`, `SYSTEM_ADMIN` |
| `multi.all-profiles@hrm.test` | worker, organization, system, user | `WORKER`, `ORG_ADMIN`, `SYSTEM_ADMIN`, `STAFF` |
