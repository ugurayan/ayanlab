# AYANLAB PLATFORM

## Social login / signup (OAuth Authorization Code)

Applies to all apps that use platform identity (`User` + `UserProfile` in `core`). Providers: **Google**, **Facebook**, **GitHub**, **LinkedIn**.

### Flow

1. UI (login or signup) starts OAuth: `GET /core/api/oauth/{provider}/start?appKey={app}&returnUrl={frontendCallback}`.
2. Platform stores a signed `state` (appId, returnUrl, nonce) and redirects to the provider consent screen.
3. Provider redirects back: `GET /core/api/oauth/{provider}/callback?code=&state=`.
4. Platform exchanges `code` for tokens, loads profile (email, name, avatar, provider user id).
5. **User resolution (compatible with existing `User` table):**
   - Look up `UserOauthIdentity` by `(appId, provider, providerUserId)`.
   - Else if email present: find `User` by `(email, appId)` and **link** a new identity row (no duplicate user).
   - Else create `User` + default `UserProfile` (same semantics as register: user `isApproved=false`; profile `isApproved=true`, approved by self).
   - Social-only users get a random unusable password hash (`password` remains NOT NULL).
   - If the provider asserts a verified email → set `isEmailVerified=true` (and verification timestamp).
6. Upsert `UserOauthIdentity` (`userId`, `appId`, `provider`, `providerUserId`, optional access/refresh metadata).
7. Issue platform JWT access + refresh (same shape as `/core/api/login` / register).
8. Redirect browser to `returnUrl` with tokens (fragment or one-time exchange code) so the SPA can store session and continue (signup wizard cookie / home).

### Data model

- **`User`**: unchanged uniqueness `(email, appId)` / `(mobile, appId)`; no provider columns on the user row.
- **`UserOauthIdentity`** (new): `(appId, provider, providerUserId)` unique → `userId`; supports multiple providers per user.
- Config (env): client id/secret + redirect URI per provider.

### Security

- `state` validated and single-use; CSRF-safe.
- Secrets only on platform backend; UI never holds client secrets.
- Public endpoints: `/core/api/oauth/**/start` and `/callback` (permitAll); all other auth remains JWT-protected.

# AYANLAB HRM

## 0. Cross-app language preference

- Canonical key: **`ayanlab.language`** (codes from `locales/ayanlab-locales.json`).
- **Web:** persist to `localStorage` and cookie (`path=/`, `SameSite=Lax`, 1 year).
- **Mobile:** SharedPreferences `ayanlab.language` (migrates legacy `app.language`).
- Legacy web keys still read once then rewritten: `ayanlab.locale`, `language`, `pms.locale`.
- Login screens (web + mobile) expose a language picker so users can choose before sign-in.

## 1. Sign Up

### Path convention

- Platform endpoints (identity + entities) live under **`/core/api/{entity}`**.
- Signup create: `POST /core/api/register` (app id via header).

### Social buttons (login + signup)

- HRM login/signup screens expose Google, Facebook, GitHub, LinkedIn.
- Each button opens the platform Authorization Code flow (see **AYANLAB PLATFORM → Social login / signup**):  
  `GET /core/api/oauth/{provider}/start?appKey=hrm&returnUrl=...`
- After callback, the SPA stores JWT and either resumes the signup wizard (if profile type / org steps incomplete) or goes to Home.
- Password signup wizard below remains the email/password path; social and password accounts share the same `User` row when email+appId match (identity linked).

### Wizard (HRM UI)

Draft state is stored in a browser cookie (`hrm_signup_v1`) after each successful step.  
**Create/register runs only on Finish.** Each step has its own client-side validation before Next.

#### Step 1 — Account

- User enters: Ad, Soyad, Birthday, Email, Mobile, Password.
- Validate locally (email, phone, age, password).
- On Next → save to cookie. No backend create yet.

#### Step 2 — Profile type

- Choose **Business** or **Worker** (Employee).
- On Next → save to cookie.

#### Step 3a — Business

- Choose **New** or **Existing** organization.
- **Existing:** search after 3+ characters; show first 10 matching companies; select one; CTA **Finish & Go to Home**.
- **New:** organization fields required and validated; then **Finish & Go to Home**.
- On Next / Finish path → save org choice to cookie.

#### Step 3b — Worker

- Industry & Job Role screen.
- Always allow **Skip**.
- Then **Finish & Go to Home**.
- Save selections (or skip) to cookie.

#### Finish — Create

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
