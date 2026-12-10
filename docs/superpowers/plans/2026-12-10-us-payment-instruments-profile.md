# US Payment Instruments (Profile-Scoped) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** US bank account + card instruments owned by Core (profile-scoped), exposed to HRM via thin proxy, Settings UI with US fields and regulatory footers; never persist CVV.

**Architecture:** Core stores masked + `tokenRef` only. Create DTOs accept raw routing/account/PAN (+ optional CVV dropped). HRM `/hrm/api/bank-*` proxies to `/core/api/bank-*` with header forward. UI calls HRM only.

**Tech Stack:** Spring Boot, JPA (`ddl-auto=update`), platform-core DTOs/enums, HRM RestClient proxy, React Settings UI.

## Global Constraints

- Scope is `profileId` (profile already has `appId`/`userId`); no user FK on instruments.
- Product UI never calls Core.
- Never persist CVV or full PAN/routing/account.
- Controllers use `@ClientHeaders` + `tracedCall`.
- HRM authz reuses `hrm:settings:*` (settings section feature).

---

### Task 1: Core DTOs, enum, entity columns, masking services

**Files:**
- Create: `ayanlab-platform/ayanlab-platform-core/src/main/java/com/ayanlab/core/enums/BankAccountTypeEnum.java`
- Create: `ayanlab-platform/ayanlab-platform-core/src/main/java/com/ayanlab/core/dto/request/BankAccountCreateRequest.java`
- Create: `ayanlab-platform/ayanlab-platform-core/src/main/java/com/ayanlab/core/dto/request/BankAccountUpdateRequest.java`
- Create: `ayanlab-platform/ayanlab-platform-core/src/main/java/com/ayanlab/core/dto/request/BankCardCreateRequest.java`
- Create: `ayanlab-platform/ayanlab-platform-core/src/main/java/com/ayanlab/core/dto/request/BankCardUpdateRequest.java`
- Create: `ayanlab-platform/ayanlab-platform-backend/src/main/java/com/ayanlab/core/util/PaymentInstrumentMasking.java`
- Modify: `.../entity/BankAccount.java` — add `accountType`, `nickname`, `tokenRef`
- Modify: `.../service/IBankAccountService.java`, `BankAccountService.java`, `BankAccountController.java`
- Modify: `.../service/IBankCardService.java`, `BankCardService.java`, `BankCardController.java`
- Modify: `.../startup/CoreDemoDataLoader.java` — set new fields on seed

**Interfaces:**
- Produces: `BankAccount create(BankAccountCreateRequest, CoreContext)`, `BankCard create(BankCardCreateRequest, CoreContext)`, update variants; controllers accept DTOs not entities on write.

- [ ] **Step 1:** Add enum + request records + entity fields + `PaymentInstrumentMasking` (digits-only, last4 mask, Luhn, brand from BIN, mock tokens).
- [ ] **Step 2:** Wire create/update services to DTOs; drop CVV; generate masks/`tokenRef`.
- [ ] **Step 3:** Update controllers to use DTOs; avoid logging raw secrets in trace params.
- [ ] **Step 4:** Commit Core changes.

### Task 2: HRM PlatformPaymentInstrumentsClient + controllers

**Files:**
- Create: `ayanlab-hrm/.../infra/PlatformPaymentInstrumentsClient.java`
- Create: `ayanlab-hrm/.../controller/BankAccountController.java`
- Create: `ayanlab-hrm/.../controller/BankCardController.java`
- Create: `ayanlab-hrm/.../controller/BankRoutingInstitutionController.java`

**Interfaces:**
- Consumes: Core paths `/core/api/bank-accounts|bank-cards|bank-routing-institutions`
- Produces: `/hrm/api/bank-accounts|bank-cards|bank-routing-institutions` CRUD/list/lookup

- [ ] **Step 1:** Client with get/post/put/delete + header forward (mirror PlatformIdentityClient).
- [ ] **Step 2:** Thin controllers with `@RequirePermission("hrm:settings:...")` and `tracedCall`.
- [ ] **Step 3:** Commit HRM backend.

### Task 3: HRM UI Settings US forms + footers + API wiring

**Files:**
- Modify: `ayanlab-hrm/ayanlab-hrm-ui/src/api/endpoints.ts`
- Create: `ayanlab-hrm/ayanlab-hrm-ui/src/api/services/paymentInstruments.ts`
- Modify: `ayanlab-hrm/ayanlab-hrm-ui/src/views/settings/SettingsPage.tsx`
- Modify: `ayanlab-hrm/ayanlab-hrm-ui/src/views/settings/i18n/index.ts` (if needed for labels)

- [ ] **Step 1:** API service for bank accounts, cards, routing lookup.
- [ ] **Step 2:** Replace IBAN mock with US fields; card form with CVV (not stored after submit); regulatory footers in small gray text.
- [ ] **Step 3:** Wire list/create/delete to HRM APIs.
- [ ] **Step 4:** Commit UI.

### Task 4: Verify

- [ ] Compile platform-backend and hrm-backend (`mvn -q -DskipTests compile` in each module).
- [ ] Spec coverage check: DTOs, mask, proxy, UI, footers, no CVV persist.
