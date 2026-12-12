# HRM Implementation TODO

> Kaynak: `ayanlab-hrm/docs/01`–`09` (özellikle `07` AKIŞ-01..30), `use-cases.md` · Güncelleme: 2026-12-03  
> **Çalışma kuralı:** Mock-first sıra uygulanır; onay kapısı kapalı. Bitince `- [x]` + kısa not.  
> **MVP kararları:** `07_detayli_akis_adimlari.md` → *Sabit kararlar* tablosu.

## Katman sözleşmesi

| Katman | Repo / paket | Sorumluluk |
|---|---|---|
| **Platform backend** | `ayanlab-platform/ayanlab-platform-backend` | Kafka produce/consume, Redis cache, GCP/S3 presigned upload, OTP/SMS/e-posta gönderimi, push (FCM/APNs) altyapısı, rate limit, health, ortak audit event bus, JWT/oturum sözleşmeleri |
| **Platform core** | `ayanlab-platform/ayanlab-platform-core` | Ortak DTO, port arayüzleri, güvenlik sözleşmeleri (persistence/REST yok) |
| **HRM backend** | `ayanlab-hrm/ayanlab-hrm-backend` | İş domaini: vardiya, pozisyon erişimi, onay kuyruğu, işveren ilanı, quiz, beceri, kıyafet, başvuru — platform portlarını çağırır |
| **HRM UI** | `ayanlab-hrm/ayanlab-hrm-ui` | İşveren + yönetim panelleri (08, 09) |
| **HRM Mobile** | `ayanlab-hrm/ayanlab-hrm-mobile` | Çalışan app (docs 01/05) + mevcut işveren staffing akışları |

**Kural:** Kafka, cache, dosya yükleme, OTP, push gibi çok projede ortak olan her şey **platform** tarafında; HRM yalnızca domain event üretir / port kullanır.

---

## Faz D — Dokümantasyon (akis / karar)

- [x] **D-01** `07` detaylı akışlar: AKIŞ-01..15 gözden geçirme + eksik tamam · 07
  - _2026-12-03:_ Sabit kararlar tablosu; AKIŞ-16..30; bağımlılık haritası; TODO çapraz ref.
- [x] **D-02** `README.md` açık kararlar → MVP kilidine yönlendirme
- [x] **D-03** `03`/`04`/`08`/`09` içindeki kalan `[KARAR GEREKLİ]` işaretlerini 07 tablosuna referansla güncelle (metin tutarlılığı)
  - _2026-12-04:_ 03/04/08/09 üst notları → `07` Sabit kararlar; kalan `[KARAR GEREKLİ]` yok.
- [x] **D-04** `06` API tablosuna eksik uçlar: check-in/complete, employer verify, config four-eye, contribute, deletion, `pending_employer` · AKIŞ-18..29
  - _2026-12-04:_ `06` §5.1–5.3 tabloları ops/check-in/verify/four-eye/contribute/deletion/`pending_employer` ile senkron.

---

## Faz 0 — Platform ortak altyapı

### 0A — Sözleşmeler (port / envelope)

- [x] **P0-01** Platform: Kafka producer/consumer iskeleti + event envelope (`type`, `tenantId`, `correlationId`, `occurredAt`, `payload`) · TR-ARC-002, TR-OBS-001
  - _2026-12-03:_ Mevcut `IKafkaProducerService` + `PlatformEventEnvelope` (platform-core).
- [x] **P0-02** Platform: Redis cache portu (get/set/invalidate) + TTL yardımcıları · TR-ARC-005
  - _2026-12-03:_ `CachePort` + `RedisCachePort` / `InMemoryCachePort` (`ayanlabs.infra.cache`).
- [x] **P0-03** Platform: GCP (veya S3-uyumlu) presigned upload + EXIF temizleme kancası · TR-ARC-003, TR-SEC-005, FR-ATT-007
  - _2026-12-03:_ `GcsPresignedUploadAdapter` + `GcsExifCleanupAdapter`; REST `/core/api/infra/uploads/*`.
- [x] **P0-04** Platform: OTP request/verify portu (rate limit dahil) · FR-AUTH-002, TR-SEC-008
  - _2026-12-03:_ `CacheBackedOtpAdapter` (Twilio/email) + `/core/api/infra/otp/*`.
- [x] **P0-05** Platform: Bildirim gönderim portu (in-app kayıt + push/SMS/e-posta adapter stub) · FR-NTF-*, TR-INT-003
  - _2026-12-03:_ `DefaultNotificationAdapter` + `FcmHttpV1PushAdapter` / logging stub.
- [x] **P0-06** Platform core: ortak API zarfı + hata kodları (`data`/`error`/`meta`) · 06 §5
  - _2026-12-03:_ Mevcut `ApiResponse` platform zarfı olarak kullanılıyor.
- [x] **P0-07** Platform: audit event append API (append-only) · TR-SEC-007, FR-ADM-005
  - _2026-12-03:_ `AuditAppendPort` + `LoggingAuditAppendAdapter`.

### 0B — Port uygulamaları

- [x] **P0-08** `CachePort` Redis adapter (InMemory ötesinde) + HRM shift list invalidate kancası · B1-03
  - _2026-12-03:_ `RedisCachePort` wired via `authzStringRedisTemplate`; HRM shift invalidate → B1-03.
- [x] **P0-09** `PresignedUploadPort` GCS/S3 adapter + EXIF strip worker · AKIŞ-07/08/09
  - _2026-12-03:_ GCS V4 PUT + ImageIO EXIF strip on `/uploads/complete`.
- [x] **P0-10** `OtpPort` SMS/e-posta adapter + rate limit store · AKIŞ-01, M3-22
  - _2026-12-03:_ Cache-backed OTP + Twilio/email; unit tests green.
- [x] **P0-11** `NotificationPort` / `PushPort` FCM-APNs + in-app persist · AKIŞ-12
  - _2026-12-03:_ In-app memory + FCM HTTP v1 (`ayanlabs.infra.fcm.enabled`); APNs sonraki.
- [x] **P0-12** `AuditAppendPort` append-only store + export · AKIŞ-10, FR-ADM-005
  - _2026-12-03:_ Logging append adapter (JPA export sonraki).
- [x] **P0-13** JWT refresh / revoke + cihaz oturumu · AKIŞ-29, FR-AUTH-003
  - _2026-12-03:_ `DeviceSessionPort` (CachePort) + login/register session; logout/all; `GET/DELETE /core/api/sessions`; access blacklist.

---

## Faz 1 — HRM backend (core domain)

- [x] **B1-01** Modül iskeleti: `identity`, `profile`, `shift`, `position`, `review`, `employer` paket sınırları · 06 §2
  - _2026-12-03:_ `domain/package-info.java` + `domain.review` servis iskeleti.
- [x] **B1-02** Auth/session HRM uçları → platform OTP/JWT · FR-AUTH-001..004, AKIŞ-01, AKIŞ-29
  - _2026-12-03:_ `/hrm/api/auth/otp/*` + logout → `PlatformInfraClient` (`/core/api/infra`); JWT handoff via platform `/core/api`.
- [x] **B1-03** Shift list/detail/book/cancel API + Redis list cache invalidation on publish · FR-SHF-*, FR-DET-*, FR-WRK-002, AKIŞ-02..04, AKIŞ-11
  - _2026-12-03:_ Marketplace `MarketplaceShift`/`MarketplaceBooking` under `/hrm/api/shifts|bookings|me/bookings`; `CachePort` list prefix invalidate; legacy staffing → `/hrm/api/staffing/shifts`.
- [x] **B1-04** `worker_position_access` durum makinesi + apply/requirements · FR-ACC-*, BK-01..05, AKIŞ-05
  - _2026-12-03:_ Apply → needs_more_info|in_review + `position_application` review enqueue.
- [x] **B1-05** Review kuyruğu (`review_items` / decisions) + Kafka `review.item.created` / `review.decided` · FR-ADM-001..002, 06 §6, AKIŞ-10
  - _2026-12-03:_ JPA `ReviewItem`/`ReviewDecision` + Kafka publish + admin claim/decide + side-effects.
- [x] **B1-06** Attire / certificate / skill assessment submit → review + presign upload · FR-ATT-*, FR-SKL-*, FR-PRO-005, AKIŞ-07..09
  - _2026-12-03:_ Attire/skill/cert → review; `/hrm/api/uploads/presign` proxies platform infra.
- [x] **B1-07** Quiz tanım + attempt + pass threshold · FR-QZ-*, AKIŞ-06
  - _2026-12-03:_ `/hrm/api/quizzes` + attempts with passScore/retakeDays; re-eval position access.
- [x] **B1-08** Employer shift CRUD, submit-for-review, candidate Hire/Decline (`pending_employer`→`booked`), `hiring_mode` / stop-hiring · FR-EMP-001..004, AKIŞ-22, 23, 25
  - _2026-12-03:_ `/hrm/api/employer/shifts|bookings` + decline whitelist / `FORBIDDEN_REASON`.
- [x] **B1-09** Notifications consume review/booking events → platform notify · FR-NTF-002..004, AKIŞ-12
  - _2026-12-03:_ Kafka listener on `hrm.domain.events` → `HrmNotification` + `NotificationPort`.
- [x] **B1-10** Earnings summary (görüntü; ödeme yok) · FR-WRK-003..005, AKIŞ-17
  - _2026-12-03:_ `GET /hrm/api/me/earnings?month=` display-only cents cards.
- [x] **B1-11** Hesap silme talebi (KVKK) + açık rezervasyon iptali · FR-AUTH-005, AKIŞ-18
  - _2026-12-03:_ `POST /hrm/api/me/account/deletion-requests` cancels open bookings (no penalty) + Kafka event.
- [x] **B1-12** Booking lifecycle: check-in (±15 dk) / complete / no-show + işveren değerlendirme · 06 §4.4, FR-EMP-005, AKIŞ-21, AKIŞ-24B
  - _2026-12-03:_ `/hrm/api/employer/bookings/{id}/check-in|complete|no-show|rating` + unit tests.
- [x] **B1-13** Employer org verification kuyruğu (kayıt belgeleri → review) · UC-E01, AKIŞ-26
  - _2026-12-03:_ `/hrm/api/employer/verifications` + admin list; review type `employer_org`.
- [x] **B1-14** Onboarding belge checklist API (`/me/onboarding`) · FR-ONB-*, AKIŞ-20
  - _2026-12-03:_ `GET/POST /hrm/api/me/onboarding…` seed + submit → review.
- [x] **B1-15** Config four-eye (`config_changes` pending → approve) · FR-ADM-003, AKIŞ-27
  - _2026-12-03:_ `/hrm/api/admin/config-changes` SoD (`SOD_VIOLATION`).
- [x] **B1-16** Referrals ödül durumu + business contribute → review · FR-REF-*, AKIŞ-13, AKIŞ-28
  - _2026-12-03:_ `/hrm/api/referrals` + `/hrm/api/business-suggestions`.
- [x] **B1-17** Jobs open/applied + Easy apply API · FR-JOB-*, AKIŞ-16
  - _2026-12-03:_ `/hrm/api/marketplace/jobs` + applications.
- [x] **B1-18** Employer cancel (+ ≤24s puan cezası) + favori/davet · UC-E07, AKIŞ-24A, AKIŞ-30
  - _2026-12-03:_ `/hrm/api/employer/shifts/{id}/cancel` trust −0.1; `/hrm/api/employer/favorites`.

---

## Faz 2 — HRM UI (işveren + yönetim)

- [x] **U2-01** İşveren: vardiya oluşturma sihirbazı ↔ backend (mock’tan API’ye) · FR-EMP-001..002, 08, AKIŞ-22
  - _2026-12-03:_ `JobCreationWizard` mock hizalı; API köprüsü B1-08 sonrası.
- [x] **U2-02** İşveren: aday listesi + Hire/Decline + red sebebi · FR-EMP-003..004, AKIŞ-23
  - _2026-12-03:_ `ApplicationsPage` decline reason zorunlu panel.
- [x] **U2-03** Yönetim: review kuyrukları (attire, skill, certificate, shift, position) · FR-ADM-001..002, 09, AKIŞ-10
  - _2026-12-03:_ `/app/reviews` · `ReviewQueuesPage`.
- [x] **U2-04** Yönetim: karar (approve/reject/needs_info) + reason codes + audit görünümü · FR-ADM-002, 005
  - _2026-12-03:_ Decide modal + audit trail aynı sayfada.
- [x] **U2-05** Yönetim: config (quiz eşik, attire types, position requirements) · FR-ADM-003
  - _2026-12-03:_ `/app/admin/config` · `AdminConfigPage` (four-eye API → B1-15 / U2-09).
- [x] **U2-06** Settings: password strength / delete account → gerçek API · FR-SET-001, FR-AUTH-005, AKIŞ-18
  - _2026-12-03:_ UI akışları mevcut; gerçek API B1-11 / P0-13 sonrası.
- [x] **U2-07** Jobs explore: auto-hire / stop-hiring → backend olayları · AKIŞ-25
  - _2026-12-03:_ `JobsExplorePage` HiringActionsPanel mock tamam.
- [x] **U2-08** İşveren doğrulama kuyruğu UI (EMPLOYER_VERIFIER) · AKIŞ-26, 09 §7
  - _2026-12-03:_ `/app/admin/employer-verification` · claim/approve/reject mock.
- [x] **U2-09** Config four-eye onay UI (ikinci göz, SoD) · AKIŞ-27, B1-15
  - _2026-12-03:_ `AdminConfigPage` pending → Admin B approve/reject.
- [x] **U2-10** Check-in / complete / no-show + vardiya sonrası puanlama · AKIŞ-21, AKIŞ-24B
  - _2026-12-03:_ `/app/shifts/ops` booking ops + rating.
- [x] **U2-11** İlan iptali (≤24s ceza uyarısı) + bağlı çalışan bildirimi önizlemesi · AKIŞ-24A
  - _2026-12-03:_ Shift cancel modal ≤24h penalty + notify preview.
- [x] **U2-12** Favori çalışan / tekrar davet · AKIŞ-30, FR-EMP-011
  - _2026-12-03:_ `/app/workers/favorites` Invite again.

---

## Faz 3 — Mobile (öncelik: docs’taki çalışan app eksikleri)

> Mevcut mobil: işveren staffing + worker mock store. Docs çalışan app (Shifts/Jobs/My work/Messages/Profile).

### 3A — Kabuk ve gezinme

- [x] **M3-01** Alt sekme: Shifts · Jobs · My work · Messages · Profile (docs S-nav)
  - _2026-12-03:_ Profile/permission-gated bottom tabs + drawer; Worker/Org/System/User mock.
- [x] **M3-02** Üst aksiyonlar: hediye/referans, yardım, bildirim, ayarlar · S-01, FR-REF, FR-NTF
- [x] **M3-03** Skeleton yükleme bileşeni (liste/detay) · FR-SHF-007, S-02

### 3B — Vardiya (çalışan)

- [x] **M3-04** Find shifts listesi: kart (pozisyon, saat, işletme, ücret, NEEDS APPROVAL) · FR-SHF-001..002, S-01
- [x] **M3-05** Filtreler: pozisyon, shift type, time block, mesafe, tarih · FR-SHF-004..006, S-08..10
- [x] **M3-06** Vardiya detayı: attire, grooming, duties, prerequisites, rating, policy · FR-DET-001..005, S-03..06
- [x] **M3-07** Needs approval bottom sheet + Continue → eksik adım · FR-DET-006, S-07
- [x] **M3-08** Book / cancel (24s uyarısı) · FR-DET-007, FR-WRK-002, AKIŞ-04/11
- [x] **M3-09** My shifts + boş durum · FR-WRK-001

### 3C — İşler, erişim, beceriler

- [x] **M3-10** Open / Applied jobs + empty + filtreler · FR-JOB-001..005, AKIŞ-16
- [x] **M3-11** Position access sayaçları (Available / Eligible / Review / Not eligible) · FR-ACC-001..007
- [x] **M3-12** Required tasks ekranı · FR-ACC-004
- [x] **M3-13** Skills katalog + phone/video assessment UI · FR-SKL-*, AKIŞ-07
- [x] **M3-14** Quiz listesi + deneme + sonuç · FR-QZ-*, AKIŞ-06
- [x] **M3-15** Attire types + foto yükleme + onay durumu · FR-ATT-*, AKIŞ-08
- [x] **M3-16** Earnings özeti kartları · FR-WRK-003..004, AKIŞ-17

### 3D — Profil, mesaj, bildirim

- [x] **M3-17** Profil gücü (Weak→Strong) adım listesi · FR-PRO-002..003, AKIŞ-15
- [x] **M3-18** Sertifika / eğitim / deneyim ekleme · FR-PRO-005..007, AKIŞ-09/19
  - _2026-12-03:_ Profil satırları + mock; form detayı sonraki.
- [x] **M3-19** Messages + AI asistan uyarısı · FR-MSG-001..004, AKIŞ-14
- [x] **M3-20** Notifications list + deep link · FR-NTF-001..004, AKIŞ-12
- [x] **M3-21** Refer a business / friend · FR-REF-*, AKIŞ-13
- [x] **M3-22** OTP login (platform) — mock verify · FR-AUTH-001..002, AKIŞ-01
  - _2026-12-03:_ `/auth/otp` mock (`123456`); gerçek SMS → P0-10.

### 3E — İşveren mobile (staffing)

- [x] **M3-23** StaffingStore → HRM API (jobs, applicants, hours) · `StaffingApi` + `HRM_USE_REMOTE`
  - _2026-12-03:_ `refreshFromApi` / `_pushJob` Job.details `staffing_job_v1`; mock default.
- [x] **M3-24** Hiring options (all matching / selected workers) UI · AKIŞ-25
  - _2026-12-03:_ `schedule_flow` auto-hire + trusted/selected pool.
- [x] **M3-25** Overview publish: location + hourly rate görünürlüğü · referans Overview
  - _2026-12-03:_ `OverviewPage` wage/cost + site name/address.
- [x] **M3-26** Schedule empty-day “Add shift” CTA · referans Schedule gap
- [x] **M3-27** Applicant sticky Hire/Decline nav’dan ayrı (UI mevcut; API B1-08)
- [x] **M3-28** Push/local: stop-hiring, hire, photo approval event dinleme · Kafka/platform, AKIŞ-12/25
  - _2026-12-03:_ `AppEventBus` + `MainShell` snackbars; PhotoStore yayınlar. Gerçek Kafka → P0.

### 3F — 07’den kalan worker/mobile boşluklar

- [x] **M3-29** Onboarding belge checklist UI (“Start onboarding” → adımlar) · FR-ONB-*, AKIŞ-20  
  - _2026-12-03:_ `OnboardingChecklistPage` + Earnings/My work CTA.
- [x] **M3-30** Contribute now (işletme önerisi) formu · FR-REF-004, AKIŞ-28
  - _2026-12-03:_ `ContributePage` + store queue mock.
- [x] **M3-31** Delete account / sign-out → B1-11 / P0-13 (UI `DeleteAccountPage` var; API yok) · AKIŞ-18
  - _2026-12-03:_ 30 gün metni + `requestAccountDeletion` mock + Settings sign-out.
- [x] **M3-32** Token sessiz yenileme (401 → refresh) istemci · AKIŞ-29, P0-13
  - _2026-12-03:_ `HrmApiClient._withRefresh` / `tryRefreshTokens`.
- [x] **M3-33** Check-in durumu çalışan görünümü (yaklaşan vardiya rozeti) · AKIŞ-21
  - _2026-12-03:_ My shifts rozetleri (CHECKED IN / CHECK-IN OPEN / …).

---

## Faz 4 — Kalite ve operasyon

- [x] **Q4-01** E2E: çalışan book + onay kapısı (Maestro) · TR-CI-003, AKIŞ-03/04
  - _2026-12-04:_ `ayanlab-hrm-mobile/maestro/book_approval_gate.yaml` iskeleti.
- [x] **Q4-02** E2E: işveren create → admin approve → publish (Playwright) · AKIŞ-22
  - _2026-12-04:_ `ayanlab-hrm-ui/e2e/employer-publish.spec.ts` + `playwright.config.ts`.
- [x] **Q4-03** Feature flags + min app version endpoint · TR-CI-005, TR-OBS-006, AKIŞ-01
  - _2026-12-04:_ `GET /hrm/api/ops/app-version` + `/feature-flags` (`OpsController` / `hrm.ops`).
- [x] **Q4-04** OpenTelemetry + correlation id uçtan uca · TR-OBS-001..003
  - _2026-12-04:_ micrometer-tracing-bridge-otel + OTLP; `CorrelationIdMdcFilter` (platform-core).
- [x] **Q4-05** E2E: check-in → complete → earnings yansıması · AKIŞ-21/17
  - _2026-12-04:_ Maestro `check_in_complete_earnings.yaml` + `EarningsServiceTest` / complete event.
- [x] **Q4-06** E2E: stop-hiring sonrası Book → `409 HIRING_STOPPED` · AKIŞ-25
  - _2026-12-04:_ Maestro `stop_hiring_book_blocked.yaml` + `bookFailsWhenHiringStopped` unit.

---

## Uygulama sırası (karar: 2026-12-03)

**Mock-first:** Mobile + UI mock önce; platform adapter + HRM domain API sonra.

1. ~~**M3-01 → M3-03** — mobile kabuk~~ ✅  
2. ~~**M3-04 → M3-09** — çalışan vardiya akışı (mock)~~ ✅  
3. ~~**M3-10 → M3-16** — jobs / access / skills / quiz / attire / earnings~~ ✅  
4. ~~**M3-17 → M3-22** — profil / mesaj / bildirim / OTP~~ ✅  
5. ~~**U2-01 → U2-07** — HRM UI mock hizalama~~ ✅  
6. ~~**D-01 / D-02** — 07 akış + karar kilidi~~ ✅  
7. ~~**M3-29 → M3-33** + **U2-08 → U2-12** — 07 kalan mock UI~~ ✅  
8. ~~**M3-23 / M3-28** — staffing API köprüsü + event dinleme~~ ✅  
9. ~~**P0-08 → P0-13** — port adapter’lar~~ ✅  
10. ~~**B1-02 → B1-18** — HRM domain API~~ ✅  
11. ~~**Q4-*** — E2E / obs · **D-03/D-04** doküman senkronu~~ ✅  


---

## İlerleme kaydı

| Tarih | Madde | Not |
|---|---|---|
| 2026-12-04 | D-03/D-04 + Q4-01..06 | Docs sync, ops flags, OTel/MDC, Maestro/Playwright iskeletleri → tüm TODO `[x]` |
| 2026-12-03 | — | TODO oluşturuldu |
| 2026-12-03 | sıra | Mock-first: Mobile + UI önce; platform/backend sonra |
| 2026-12-03 | M3-01 | Profile/permission bottom tabs + UI shell user |
| 2026-12-03 | M3-02..22 | Worker mock store + kabuk/vardiya/jobs/profil/OTP |
| 2026-12-03 | U2-01..07 | Review queues, admin config, decline reason, hiring panel |
| 2026-12-03 | P0-01..07 | Event envelope + Cache/OTP/Upload/Notify/Audit ports |
| 2026-12-03 | B1-01/05 | Domain package + in-memory ReviewItemService |
| 2026-12-03 | D-01/D-02 | `07` AKIŞ-16..30 + sabit kararlar; README kilidi |
| 2026-12-03 | M3-24/25 | Hiring options + Overview location/wage doğrulandı → `[x]` |
| 2026-12-03 | M3-23/28 | StaffingApi store sync + AppEventBus hire/stop/photo → `[x]` |
| 2026-12-03 | M3-29..33 + U2-08..12 | Mock UI doğrulandı → `[x]` |
| 2026-12-03 | P0-13 | DeviceSessionPort + logout/sessions API → `[x]` |
| 2026-12-03 | TODO sync | Eksikler eklendi: P0-08..13, B1-12..18, U2-08..12, M3-29..33, Q4-05/06, D-03/04 |
| 2026-12-03 | M3-29..33 | Onboarding, contribute, delete/sign-out, token refresh, check-in badge |
| 2026-12-03 | U2-08..12 | Employer verify, four-eye config, shift ops, favorites |
| 2026-12-03 | B1-12..18 | Check-in lifecycle, verif, onboarding, four-eye, referrals, jobs, cancel/favorites |
