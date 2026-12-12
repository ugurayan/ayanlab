# Platform OAuth Social Login Implementation Plan

> **For agentic workers:** Execute task-by-task; mark todos done as you go.

**Goal:** Authorization Code OAuth (Google, Facebook, GitHub, LinkedIn) via `/core/api/oauth/**`, `UserOauthIdentity`, HRM web + mobile deep links.

**Architecture:** Platform owns secrets + callback; clients only open `/start` and receive tokens on `returnUrl`.

## Tasks

1. Entity + repository + reference DDL  
2. `OauthProperties` + `OauthService` + `OauthController` + security permitAll  
3. `AuthService.completeSocialLogin` (reuse token session builder)  
4. HRM UI: wire buttons + `/oauth/callback` page  
5. HRM mobile: deep link + social buttons on login  
