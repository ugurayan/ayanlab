# 1. Sign Up

## Path convention

- Platform auth endpoints live under **`/core/api/**`** (not `/auth/api`).
- Signup create: `POST /core/api/register` (app id via header).

## Wizard (HRM UI)

Draft state is stored in a browser cookie (`hrm_signup_v1`) after each successful step.  
**Create/register runs only on Finish.** Each step has its own client-side validation before Next.

### Step 1 — Account

- User enters: Ad, Soyad, Birthday, Email, Mobile, Password.
- Validate locally (email, phone, age, password).
- On Next → save to cookie. No backend create yet.

### Step 2 — Profile type

- Choose **Business** or **Worker** (Employee).
- On Next → save to cookie.

### Step 3a — Business

- Choose **New** or **Existing** organization.
- **Existing:** search after 3+ characters; show first 10 matching companies; select one; CTA **Finish & Go to Home**.
- **New:** organization fields required and validated; then **Finish & Go to Home**.
- On Next / Finish path → save org choice to cookie.

### Step 3b — Worker

- Industry & Job Role screen.
- Always allow **Skip**.
- Then **Finish & Go to Home**.
- Save selections (or skip) to cookie.

### Finish — Create

1. Read full draft from cookie.
2. HRM UI calls platform `POST /core/api/register` with account fields + `profileType` (`BUSINESS` | `WORKER`).
3. **[platform-backend `/core/api/register`]:**
   - Validate application id from header.
   - Insert **User**: if `(email, appId)` or `(mobile, appId)` already exists → error.
   - User flags: `isApproved=false`, `isEmailVerified=false`, `isMobileVerified=false`.
   - Insert **Profile**: `profileId`, `userId`, `orgId` if any; `isApproved=true`, approved by the new `userId`.
   - Return JWT access + refresh + user info (`userId`, `profileId`, `orgId`, …).
4. Using the token, call platform email-validation-send and mobile-validation-send APIs under `/core/api`.
5. Complete org attach / new-org follow-up if needed; clear signup cookie; go to Home (dashboard).
