# US payment instruments (bank account + card) — profile-scoped Core + product proxy

**Date:** 2026-12-10  
**Status:** Implemented  
**Related:** [`docs/Flows.md`](../../Flows.md), Core `BankAccount` / `BankCard`, HRM Settings UI

## Goal

Keep bank account and payment card instruments under **platform Core**, US-field shaped, scoped to **profile** (not user). Product apps (HRM first) expose the same entry APIs via thin proxies. UI never calls Core. Persist only PCI-safe fields (masked + mock token); **never persist CVV**.

## Decisions

| Topic | Choice |
|-------|--------|
| Ownership | Core DB (`schema=core`); single source of truth |
| Scope | `profileId` only; profile already carries `appId` / `userId` |
| Cross-app wallet | None — a profile is app-bound, so instruments follow that profile |
| Product access | Proxy: `/{app}/api/...` → Core `/core/api/...` with header forward |
| Create posture | Accept full form fields (incl. optional CVV on request); persist masks + `tokenRef`; drop CVV |
| Geography (this phase) | US only (ACH routing/account; USD default) |
| Real PSP / Hosted Fields | Out of scope; mock `tokenRef` until Stripe/etc. |

## Architecture

```
Product UI (HRM)
  → /hrm/api/bank-accounts | /hrm/api/bank-cards | /hrm/api/bank-routing-institutions
  → PlatformPaymentInstrumentsClient (RestClient, same header forward as PlatformIdentityClient)
  → /core/api/bank-accounts | /core/api/bank-cards | /core/api/bank-routing-institutions
```

- Correlation: forward `X-Correlation-Id`, `X-App-Id`, `X-Client-Type`, tokens, optional language.
- Controllers use `@ClientHeaders` + `tracedCall` (ayanlabs-controller-headers).
- Other apps (PMS, …) copy the same client + thin controller pattern later; not required in this delivery.

## Data model

### BankAccount (Core entity — extend)

| Field | Persist? | Notes |
|-------|----------|--------|
| `profileId` | Yes | Required; resolved from context if omitted |
| `appId` | Yes | Denormalized from context/profile for indexes; not a second scope key |
| `bankName` | Yes | Required |
| `accountName` | Yes | Account holder name |
| `accountType` | Yes | `CHECKING` \| `SAVINGS` (new enum) |
| `nickname` | Yes | Optional |
| `currency` | Yes | Default `USD` |
| `isDefault` | Yes | Default false |
| `routingNumberMasked` | Yes | e.g. `*****6789` (last 4) |
| `accountNumberMasked` | Yes | e.g. `****1234` (last 4) |
| `tokenRef` | Yes | Mock token, e.g. `ba_mock_<uuid>` |
| `balanceCents` | Yes | Keep existing; not part of Settings create form |
| Raw routing / account | **No** | Accepted on create DTO only, then discarded |
| IBAN | **No** | Removed from product UI; not used in US phase |

### BankCard (Core entity — keep + clarify)

| Field | Persist? | Notes |
|-------|----------|--------|
| `profileId`, `appId` | Yes | Same rules as bank account |
| `cardholderName` | Yes | Required |
| `brand` | Yes | Derived from BIN (Visa/MC/Amex/Discover/Unknown) |
| `lastFour` | Yes | From PAN |
| `expiryMonth`, `expiryYear` | Yes | |
| `tokenRef` | Yes | Mock `card_mock_<uuid>` |
| `isDefault` | Yes | |
| Full PAN | **No** | Create DTO only |
| CVV / CVC | **Never** | May appear on create request body; must not be mapped to entity/logs |

`cardType` (debit/credit) deferred; single `BankCard` list is enough for this phase.

## Create / update DTOs (Core)

Do **not** bind create to the JPA entity for write paths. Use request DTOs so raw secrets cannot accidentally persist via JPA.

### `BankAccountCreateRequest`

- `bankName`, `accountName`, `routingNumber`, `accountNumber` (required)
- `accountType` (required; `CHECKING` \| `SAVINGS`)
- `currency` (optional, default USD)
- `nickname`, `isDefault` (optional)
- `profileId` (optional; else context)

### `BankAccountUpdateRequest`

- Allow rename/metadata: `bankName`, `accountName`, `accountType`, `nickname`, `currency`, `isDefault`
- Do **not** accept re-entry of full routing/account on update in this phase (user deletes + re-adds, or future “replace instrument” flow)

### `BankCardCreateRequest`

- `cardholderName`, `cardNumber`, `expiryMonth`, `expiryYear` (required)
- `cvv` (optional on wire; **ignored after validation length**; never stored)
- `isDefault`, `profileId` (optional)

### `BankCardUpdateRequest`

- `cardholderName`, `expiryMonth`, `expiryYear`, `isDefault` only (no PAN/CVV)

### Responses

Return entity (or response DTO) with **masked fields only** + `tokenRef` + metadata. Never echo raw routing/account/PAN/CVV.

## Core API (existing paths; harden behavior)

| Method | Path | Behavior |
|--------|------|----------|
| POST | `/core/api/bank-accounts` | Mask + `tokenRef`; save |
| PUT | `/core/api/bank-accounts/{id}` | Metadata update |
| GET | `/core/api/bank-accounts/{id}` | Profile-scoped |
| GET | `/core/api/bank-accounts` | List by profile (context); optional `profileId` query |
| DELETE | `/core/api/bank-accounts/{id}` | Soft delete default; `hard=true` optional |
| POST/PUT/GET/DELETE | `/core/api/bank-cards` | Same pattern |
| GET | `/core/api/bank-routing-institutions/lookup?routing=` | ABA directory (existing) |
| GET | `/core/api/bank-routing-institutions?q=` | Search (existing) |

### Masking / validation (Core service)

- Routing: digits only, length 9; optional ABA checksum; lookup may auto-fill `bankName` if empty.
- Account number: digits only, length 4–17; store last-4 mask.
- Card number: digits only; Luhn check; brand from BIN; store last-4; generate `tokenRef`.
- Expiry: month 1–12; year not in the past (month granularity).
- CVV: if present, length 3–4 digits only for request validation; then drop.
- Logging: never log raw PAN, routing, account number, or CVV (trace body redaction on these endpoints).

## HRM API (new)

Mirror Core under `/hrm/api/...`:

- `/hrm/api/bank-accounts` (+ `{id}`)
- `/hrm/api/bank-cards` (+ `{id}`)
- `/hrm/api/bank-routing-institutions` (+ `lookup`)

Thin controllers: validate headers via `@ClientHeaders`, `tracedCall`, delegate to `PlatformPaymentInstrumentsClient`, unwrap `ApiResponse` / map `PlatformApiException`.

### AuthZ

Add permissions (and wire into employer/admin roles that already have settings):

- `hrm:bankAccounts:read|create|update|delete`
- `hrm:bankCards:read|create|update|delete`

Routing institution lookup: reuse read permission of bank accounts (reference data).

## HRM UI (Settings)

Replace Swiss IBAN mock with US forms.

### Bank accounts section

- Fields: Bank name, Account holder, Routing number (`inputmode=numeric`), Account number (`inputmode=numeric`), Account type (Checking/Savings), Currency (default USD), optional Nickname.
- Optional: on routing blur, call lookup to suggest bank name.
- List: bank name, masked account, account type, currency badge, Edit.
- Footer (smaller gray text under the section):  
  In the US, the Electronic Fund Transfer Act (EFTA) and Regulation E govern consumer protections and unauthorized-transfer liability for debit cards, while PCI-DSS industry standards and state privacy laws (such as CCPA/CPRA) apply to securing and storing card data.

### Credit cards section

- Fields: Card holder, Card number (grouped display, numeric keyboard), Expiry MM/YY, CVV (numeric; not stored after submit).
- List: `{brand} •••• {last4}`, holder · Expires MM/YY, Edit.
- Footer (smaller gray text under the section):  
  In the US, the Truth in Lending Act (TILA) and Regulation Z set transparent disclosure and consumer-protection rules for credit cards, while PCI-DSS standards and state data-privacy laws (such as CCPA/CPRA) govern secure card-data storage.

Wire Settings list/create/update/delete to HRM proxy APIs in the same delivery (no lingering IBAN mock as source of truth).

## Error handling

- Validation failures → 400 with field errors.
- Not found / wrong profile → 404 / 403 via existing CoreException mapping.
- Platform proxy errors → `PlatformApiException` → existing HRM exception handler.

## Testing (minimum)

- Core unit/service: mask + token generation; CVV not present on saved entity; Luhn reject.
- HRM proxy smoke: create bank account and card through `/hrm/api/...` hits Core (or WireMock).
- UI: footers visible; IBAN placeholder gone; numeric `inputmode` on sensitive fields.

## Out of scope

- Real Stripe/Adyen Hosted Fields / 3DS
- Installments / debit vs credit UX branching
- Platform admin CRUD polish beyond existing entity browser
- PMS/other app proxies (document pattern only)
- Storing full PAN even encrypted

## Implementation order

1. Core: DTOs, entity columns (`accountType`, `nickname`, `tokenRef` on bank account), mask/tokenize in services, create/update endpoints use DTOs.
2. HRM: `PlatformPaymentInstrumentsClient` + controllers + authz catalog entries.
3. HRM UI: US forms, footers, API wiring.
4. Demo seed: US-shaped mock rows (no IBAN).
