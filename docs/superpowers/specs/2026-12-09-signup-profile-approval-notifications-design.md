# Signup · Profile Approval · Notifications Design

**Date:** 2026-12-09  
**Status:** Approved (implement)  
**Related:** [`docs/Flows.md`](../../Flows.md)

## Goal

On HRM signup: create platform User + Profile with defaults, persist HRM profile-scoped job roles/experiences, send email/SMS OTP, gate full app until **admin `isApproved`**, and surface verification + system notifications per profile.

## Decisions

| Topic | Choice |
|-------|--------|
| Menu unlock | Only when `UserProfile.isApproved=true` (admin). Email/SMS verify do **not** unlock menus. |
| Approvers | Platform superadmin **or** role/permission for user/profile approval (`platform:userApproval` / catalog equivalent). |
| Default roles at register | WORKER → role `WORKER`; BUSINESS → role `EMPLOYER` (attached immediately; UI still gated on `isApproved`). |
| Profile state at register | `registrationStatus=Pending`, `isApproved=false` |
| Data scoping | Everything HRM is keyed by **`profileId`** (multi-profile users). |
| Job roles / experience | New tables `ProfileJobRole`, `ProfileExperience` |
| Notifications | New `ProfileNotification` (inbox events) |
| Messages | New `ProfileMessage` schema (from/to/cc/bcc/subject/body/referenceId/attachments); detail UX later |
| Role-specific secondary approval (interview/docs) | Out of scope this cycle |

## Register flow

1. UI Finish → `POST /hrm/api/user/register` with identity + `profileType` + `jobRoleIds` + `experiences` + optional `industryId`.
2. HRM → Core register → User + Profile (Pending, not approved) + ProfileRole.
3. HRM creates `ProfileJobRole` / `ProfileExperience` rows for `profileId`.
4. HRM seeds `ProfileNotification` (registered, pending approval).
5. HRM requests Core OTP for email + SMS (verification codes).
6. UI lands on home: empty “not approved” state + verify modal; limited nav (settings/profile/verify).

## Verify flow

- UI → `POST /hrm/api/auth/otp/verify` → Core OTP verify → update User `isEmailVerified` / `isMobileVerified`.
- Emit `ProfileNotification` (email/sms verified).
- Menus remain limited until `isApproved`.

## Approve flow (later UI OK)

- Privileged caller sets profile `isApproved=true` (+ status Approved).
- Full menus/dashboard enabled.

## UI gates

- `profileApproved` / `isApproved` false → hide ops menus; show Settings, Profile, verification.
- Dashboard: empty message + modal (verify email/SMS links).
- Notification panel: list `ProfileNotification` for current profile.

## Out of scope

- Admin approve UI screen (API/status sufficient).
- Role-level secondary approval workflows.
- Full ProfileMessage composer UX.
