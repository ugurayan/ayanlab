# 06 - Sistem Tasarımı

Bu doküman, yapay zekâ kodlama aracının sistemi kurabilmesi için mimari, bileşenler, veri modeli, durum makineleri ve API sözleşmelerini tanımlar. Gereksinim kimlikleri (FR-*, TR-*) 03, 02 ve 04 dokümanlarından gelir.

Varsayımlar **[VARSAYIM]** ile işaretlidir.

---

## 1. Mimari genel bakış

```
┌──────────────┐   ┌──────────────────┐   ┌────────────────────┐
│ Çalışan App  │   │ İşveren Web      │   │ Yönetim Web        │
│ (iOS/Android)│   │ (React/Next.js)  │   │ (React/Next.js)    │
└──────┬───────┘   └────────┬─────────┘   └─────────┬──────────┘
       │ HTTPS/JSON         │                       │
       ▼                    ▼                       ▼
┌────────────────────────────────────────────────────────────┐
│                    API Gateway / BFF                       │
│        (kimlik doğrulama, oran sınırı, sürüm kontrolü)     │
└──────┬──────────┬───────────┬───────────┬──────────┬───────┘
       ▼          ▼           ▼           ▼          ▼
   ┌───────┐ ┌────────┐ ┌──────────┐ ┌────────┐ ┌──────────┐
   │ Kimlik│ │Vardiya │ │Pozisyon  │ │Profil  │ │ Onay     │
   │ & RBAC│ │& İlan  │ │& Erişim  │ │& Belge │ │ (Review) │
   └───────┘ └────────┘ └──────────┘ └────────┘ └──────────┘
       │          │           │           │          │
       └──────────┴─────┬─────┴───────────┴──────────┘
                        ▼
          ┌──────────────────────────────┐
          │ Olay veri yolu (event bus)   │◄── Kuyruk / iş yöneticisi
          └──────────────┬───────────────┘
                         ▼
     ┌─────────────┬──────────────┬──────────────┬───────────────┐
     │ Bildirim    │ Asistan (AI) │ Dosya / Medya│ Denetim izi   │
     │ (push/SMS)  │ (LLM proxy)  │ (S3 + tarama)│ (append-only) │
     └─────────────┴──────────────┴──────────────┴───────────────┘
            PostgreSQL · Redis · Nesne depolama · Analitik
```

### 1.1 Başlangıç mimarisi (karar)

**Modüler monolit** öneriyorum. Tek kod tabanı, modül sınırları net (her modül kendi servis katmanı ve veritabanı şemasına sahip), olay veri yolu ile iletişim. Büyüdükçe modüller ayrı servislere çıkarılabilir.

**[VARSAYIM]** Ekip küçük (3–8 mühendis). Mikroservis bu aşamada operasyonel yük getirir.

## 2. Modüller ve sorumlulukları

| Modül | Sorumluluk | Gereksinimler |
|---|---|---|
| `identity` | Kayıt, OTP, oturum, rol ve yetki | FR-AUTH-*, TR-SEC-* |
| `profile` | Çalışan profili, profil gücü, sertifika, eğitim, ağ | FR-PRO-* |
| `shift` | Vardiya ilanı, arama, filtre, rezervasyon | FR-SHF-*, FR-DET-*, FR-WRK-* |
| `position` | Pozisyon erişimi, durum makinesi, gereksinim kontrolü | FR-ACC-*, BK-01..BK-05 |
| `skill` | Beceri kataloğu, telefon/video doğrulama | FR-SKL-* |
| `quiz` | Quiz tanımı, deneme, puanlama | FR-QZ-* |
| `attire` | Kıyafet türleri, fotoğraf yükleme, inceleme | FR-ATT-*, BK-06 |
| `onboarding` | Belge toplama adımları (W-2 kapsamı kararına bağlı) | FR-ONB-* |
| `review` | Ortak onay kuyruğu, karar, SLA, not | FR-ADM-*, BK-07 |
| `employer` | İşveren hesabı, ilan, aday kararı, değerlendirme | FR-EMP-* |
| `messaging` | Sohbet, yardımcı asistan, uyarı metni | FR-MSG-* |
| `notification` | Push, SMS, e-posta, uygulama içi bildirim | FR-NTF-* |
| `referral` | Referans bağlantıları, ödül durumu | FR-REF-*, BK-09 |
| `audit` | Değiştirilemez olay kaydı | TR-SEC-007, FR-ADM-005 |
| `config` | Kural, eşik, pozisyon gereksinimleri, kıyafet kataloğu | FR-ADM-003 |

## 3. Veri modeli (ana tablolar)

Tüm birincil anahtarlar UUID. Zaman alanları `timestamptz` (UTC). Para alanları `bigint` (kuruş).

```sql
-- Kimlik ve kullanıcılar
users (
  id uuid pk,
  phone varchar null unique,
  email varchar null unique,
  status enum('active','suspended','deleted'),
  created_at timestamptz,
  deleted_at timestamptz null
)

roles_assignments (
  id uuid pk,
  user_id uuid fk users,
  role enum('worker','employer_user','reviewer','admin','app_owner'),
  tenant_id uuid null,            -- işveren kiracısı
  created_at timestamptz
)

-- Çalışan profili
worker_profiles (
  user_id uuid pk fk users,
  first_name varchar, last_name varchar,
  birth_date date null,
  profile_photo_key varchar null,
  profile_strength smallint,      -- 0-100 hesaplanır
  voluntary_identification jsonb null  -- şifreli alan
)

certificates (
  id uuid pk, worker_id uuid fk, type varchar,
  issuer varchar, document_key varchar,
  status enum('pending','approved','rejected','expired'),
  expires_on date null
)

-- Beceri ve quiz
skills (id uuid pk, category_id uuid fk, name varchar, tasks_count int)
skill_categories (id uuid pk, name varchar, skill_count int)
skill_assessments (
  id uuid pk, worker_id uuid fk, skill_id uuid fk,
  method enum('phone','video'),
  media_key varchar null,
  status enum('submitted','in_review','approved','rejected'),
  submitted_at timestamptz
)
quizzes (id uuid pk, name varchar, pass_score smallint, retake_days smallint)
quiz_attempts (
  id uuid pk, worker_id uuid fk, quiz_id uuid fk,
  score smallint, passed bool, created_at timestamptz
)

-- Pozisyon ve erişim
positions (
  id uuid pk, name varchar, category varchar,
  avg_hourly_cents bigint, is_active bool
)
position_requirements (
  id uuid pk, position_id uuid fk,
  requirement_type enum('quiz','skill','certificate','attire','onboarding','verification'),
  requirement_ref uuid,           -- ilgili quiz/skill/cert/attire id
  is_required bool
)
worker_position_access (
  id uuid pk, worker_id uuid fk, position_id uuid fk,
  state enum('available','applied','in_review','eligible','not_eligible','needs_more_info'),
  reason_code varchar null,
  updated_at timestamptz,
  UNIQUE (worker_id, position_id)
)

-- İlan ve rezervasyon
employers (id uuid pk, name varchar, status enum('pending','approved','suspended'))
shifts (
  id uuid pk, employer_id uuid fk, position_id uuid fk,
  location_id uuid fk, starts_at timestamptz, ends_at timestamptz,
  hourly_cents bigint, total_cents bigint,
  shift_type enum('single','long_term','interview','anywhere','paid_backup'),
  status enum('draft','pending_review','published','filled','cancelled','closed'),
  requires_approval bool,
  cancel_policy_id uuid fk,
  created_at timestamptz
)
bookings (
  id uuid pk, shift_id uuid fk, worker_id uuid fk,
  status enum('booked','checked_in','completed','cancelled_by_worker','cancelled_by_employer','no_show'),
  cancelled_at timestamptz null,
  priority_penalty bool default false,
  created_at timestamptz,
  UNIQUE (shift_id, worker_id)
)

-- Onay (review) kuyruğu: tüm onay tipleri için tek tablo
review_items (
  id uuid pk,
  item_type enum('skill_video','skill_phone','attire_photo','certificate',
                 'position_application','employer_shift','employer_profile',
                 'onboarding_document','business_referral'),
  subject_user_id uuid,
  payload_key varchar null,       -- şifreli nesne anahtarı
  status enum('queued','in_review','approved','rejected','needs_info','escalated'),
  priority smallint,
  assigned_to uuid null,
  sla_due_at timestamptz,
  created_at timestamptz,
  decided_at timestamptz null
)
review_decisions (
  id uuid pk, review_item_id uuid fk,
  reviewer_id uuid fk users,
  decision enum('approve','reject','request_info','escalate'),
  reason_code varchar, note text null,
  created_at timestamptz
)

-- Denetim ve bildirim
audit_events (
  id bigserial pk, actor_id uuid, actor_role varchar,
  action varchar, entity_type varchar, entity_id uuid,
  before jsonb null, after jsonb null,
  ip inet null, created_at timestamptz
)  -- yalnızca ekleme; güncelleme ve silme yetkisi yok
notifications (
  id uuid pk, user_id uuid fk, kind varchar, title varchar, body text,
  payload jsonb, read_at timestamptz null, created_at timestamptz
)

-- Mesajlaşma
conversations (id uuid pk, kind enum('assistant','direct','group'), created_at timestamptz)
messages (
  id uuid pk, conversation_id uuid fk, sender_type enum('user','assistant','system'),
  body text, ai_generated bool, created_at timestamptz
)

-- Referans
referrals (
  id uuid pk, referrer_id uuid fk, kind enum('business','friend'),
  code varchar unique, status enum('pending','earned','paid','expired'),
  reward_cents bigint, created_at timestamptz
)
```

**İndeksler (önemli):**
- `shifts(status, starts_at)` — liste sorguları için.
- `shifts(position_id, starts_at) WHERE status = 'published'` — kısmi indeks.
- `worker_position_access(worker_id, state)`.
- `review_items(status, item_type, sla_due_at)` — kuyruk sorguları.
- `audit_events(entity_type, entity_id, created_at)`.

## 4. Durum makineleri

### 4.1 Pozisyon erişimi (`worker_position_access.state`)

```
available ──apply──► applied ──auto-check──► in_review
                         │                     │
                         │             ┌───────┴────────┐
                         │             ▼                ▼
                         │         eligible        not_eligible
                         │             │                │
                         │             │       reapply (kural uygun) 
                         │             │                ▼
                         │             │            applied
                         │             ▼
                         │      (vardiya rezervasyonu açılır)
                         │
                         └─► needs_more_info ──(çalışan belge yükler)──► applied
```

Kurallar:
- `applied`: Gerekli adımlar (BK-04) tamamlandıysa `in_review`, değilse `needs_more_info`.
- `in_review`: Yalnızca yönetici kararı ile `eligible` veya `not_eligible` olur (BK-05).
- `eligible` olduktan sonra gereksinim geçersizleşirse (ör. sertifika süresi biter) `needs_more_info`'ya döner.

### 4.2 Onay öğesi (`review_items.status`)

```
queued ──claim──► in_review ──approve──► approved
                     │  ├──reject──────► rejected
                     │  ├──request_info─► needs_info ──(kullanıcı yanıtı)──► queued
                     │  └──escalate────► escalated ──(üst yetkili)──► in_review
                     └── SLA aşımı ─────► escalated (otomatik)
```

### 4.3 Vardiya (`shifts.status`)

```
draft ──submit──► pending_review ──approve──► published ──(dolu)──► filled
   │                    │                        │                     │
   │                    └──reject──► draft       └──cancel──► cancelled
   │                                                              │
   └────────────────────────────────────── closed (başlangıçtan sonra) ◄┘
```

### 4.4 Rezervasyon (`bookings.status`)

```
booked ──check-in──► checked_in ──complete──► completed
  │                       │
  ├─worker cancel──► cancelled_by_worker   (≤24 saat ise priority_penalty = true)
  ├─employer cancel► cancelled_by_employer
  └─start passed───► no_show
```

## 5. API sözleşmeleri (örnek)

Taban yol (HRM): `/hrm/api`. Platform OTP/infra: `/core/api`. Yanıt zarfı: `ApiResponse` (`data`/`success`/`correlationId`). Kimlik: Bearer + `X-Client-*` başlıkları.

### 5.1 Çalışan uç noktaları

| Metot | Yol | Açıklama | İlgili FR |
|---|---|---|---|
| POST | `/hrm/api/auth/otp/request` | OTP gönder (platform proxy) | FR-AUTH-002 |
| POST | `/hrm/api/auth/otp/verify` | OTP doğrula | FR-AUTH-002 |
| POST | `/hrm/api/me/account/deletion-requests` | Hesap silme talebi (30 gün) | FR-AUTH-005, AKIŞ-18 |
| GET | `/hrm/api/shifts` | Yayınlı vardiya listesi | FR-SHF-* |
| GET | `/hrm/api/shifts/{id}` | Vardiya detayı | FR-DET-* |
| POST | `/hrm/api/shifts/{id}/bookings` | Rezervasyon (`pending_employer`\|`booked`; `409 APPROVAL_REQUIRED`/`HIRING_STOPPED`) | FR-DET-006..007 |
| DELETE | `/hrm/api/bookings/{id}` | Çalışan iptali (`priority_penalty`) | FR-WRK-002 |
| GET | `/hrm/api/me/bookings` | Vardiyalarım | FR-WRK-001 |
| GET | `/hrm/api/marketplace/jobs` | Open jobs | FR-JOB-001, 003 |
| POST | `/hrm/api/marketplace/jobs/{id}/applications` | Easy apply / başvuru | FR-JOB-004 |
| GET | `/hrm/api/me/job-applications` | Applied jobs | FR-JOB-005 |
| POST | `/hrm/api/positions/{id}/apply` | Pozisyon başvurusu | FR-ACC-002 |
| GET | `/hrm/api/me/position-access` | Sayaçlar | FR-ACC-001 |
| GET | `/hrm/api/positions/{id}/requirements` | Required tasks | FR-ACC-004 |
| GET | `/hrm/api/me/earnings` | Kazanç özeti (görüntü) | FR-WRK-003 |
| GET/POST | `/hrm/api/me/onboarding` · `…/{code}/submit` | Onboarding checklist | FR-ONB-*, AKIŞ-20 |
| GET | `/hrm/api/quizzes` · POST `…/attempts` | Quiz | FR-QZ-* |
| GET/POST | `/hrm/api/attire-types` · submissions | Kıyafet | FR-ATT-* |
| POST | `/hrm/api/uploads/presign` | Presign (platform) | TR-ARC-003 |
| GET | `/hrm/api/notifications` | Bildirimler | FR-NTF-* |
| POST | `/hrm/api/referrals` · `/hrm/api/business-suggestions` | Referans / contribute | FR-REF-*, AKIŞ-13/28 |
| GET | `/hrm/api/ops/app-version` | Min app version | TR-OBS-006 |
| GET | `/hrm/api/ops/feature-flags` | Feature flags | TR-CI-005 |

### 5.2 Onay ve yönetim uç noktaları (kısa)

| Metot | Yol | Açıklama |
|---|---|---|
| GET/POST | `/hrm/api/admin/review-items…` | Kuyruk claim/decide |
| GET | `/hrm/api/admin/employer-verifications` | İşveren doğrulama listesi |
| POST/GET | `/hrm/api/admin/config-changes` | Four-eye config (`SOD_VIOLATION`) |
| GET | `/core/api/sessions` · DELETE | Cihaz oturumları (platform) |

### 5.3 İşveren uç noktaları (kısa)

| Metot | Yol | Açıklama |
|---|---|---|
| POST | `/hrm/api/employer/shifts` | Taslak |
| POST | `/hrm/api/employer/shifts/{id}/submit` | Onaya gönder |
| POST | `/hrm/api/employer/shifts/{id}/cancel` | İptal (≤24s trust −0.1) |
| PATCH | `/hrm/api/employer/shifts/{id}/hiring` | hiring_mode / stop_hiring |
| GET | `/hrm/api/employer/shifts/{id}/candidates` | Adaylar |
| POST | `/hrm/api/employer/bookings/{id}/decision` | Hire/Decline |
| POST | `/hrm/api/employer/bookings/{id}/check-in` | Check-in (±15 dk) |
| POST | `/hrm/api/employer/bookings/{id}/complete` | Complete |
| POST | `/hrm/api/employer/bookings/{id}/no-show` | No-show |
| POST | `/hrm/api/employer/bookings/{id}/rating` | 1–5 puan |
| POST | `/hrm/api/employer/verifications` | Org doğrulama başvurusu |
| GET/POST | `/hrm/api/employer/favorites` · `…/invite` | Favori / davet |

## 6. Onay (review) motoru

Tüm onay gerektiren işlemler **tek bir kuyruk** üzerinden geçer.

1. Kaynak modül (ör. `attire`) bir `review_items` kaydı oluşturur ve kullanıcıyı `pending` durumuna alır.
2. Olay yayınlanır: `review.item.created`.
3. Öncelik kuralı: Vardiya başlangıcına kalan süre, pozisyonun önceliği ve SLA'ya göre `priority` hesaplanır.
4. Yönetici kuyruktan `claim` ile alır. Claim süresi (ör. 15 dk) dolarsa kayıt serbest kalır.
5. Belge, yalnızca claim sahibi için ve kısa ömürlü (ör. 5 dk) URL ile gösterilir. Her görüntüleme denetim izine yazılır.
6. Karar verilir. Karar, kaynak modüle olay olarak iletilir. Kaynak modül durumu günceller (ör. `attire_approved` → `worker_position_access` yeniden değerlendirilir).
7. Çalışana bildirim gönderilir.
8. SLA aşılırsa öğe `escalated` olur ve üst yetkiliye düşer.

**Görünürlük kuralı (BK-06):** İşveren uç noktaları, `review_items.status != 'approved'` olan hiçbir veriyi döndürmez. Bu kural veritabanı görünümünde (view) ve API katmanında iki kez uygulanır.

## 7. Eşleşme ve uygunluk kontrolü

Bir vardiya rezervasyonu şu sırayla kontrol edilir:

1. Vardiyanın durumu `published` mi?
2. Vardiya dolu mu? (`bookings` sayısı < kapasite)
3. Çalışan vardiya zamanında başka bir rezervasyonu var mı? (çakışma)
4. `requires_approval` ise: ilgili pozisyon için `worker_position_access.state = 'eligible'` mi?
5. Pozisyonun zorunlu gereksinimleri (`position_requirements`) geçerli mi? (sertifika süresi, kıyafet onayı, quiz geçme)
6. Çalışan hesabı `active` mi?

Herhangi biri başarısızsa `409` veya `403` ile neden kodu döner. Kullanıcıya eksik adım gösterilir.

## 8. Bildirimler

| Olay | Kanal | Metin örneği |
|---|---|---|
| Pozisyon onaylandı | Push + uygulama içi | "Hi {ad}, good news! You've been approved to work {pozisyon} shifts." |
| Pozisyon reddedildi | Push + uygulama içi | "{pozisyon} başvurunuz tamamlanamadı. Neden: {sebep}." |
| Eksik belge | Push | "{pozisyon} için kıyafet fotoğrafı gerekiyor." |
| Vardiya hatırlatma | Push (24 sa ve 2 sa önce) | "Yarın {saat} vardiyanız var." |
| Vardiya iptali (işveren) | Push + SMS | — |
| Yeni mesaj | Push | — |

Bildirimler **olay tabanlıdır** ve önce `notifications` tablosuna yazılır, sonra kanala gönderilir. Başarısız gönderim yeniden denenir (üstel geri çekilme, en fazla 5 deneme).

## 9. Dosya ve medya akışı

1. İstemci `POST /uploads/presign` ile ön imzalı URL alır (kullanım amacı ve tür bilgisiyle).
2. İstemci dosyayı doğrudan nesne depolamaya yükler (sunucu üzerinden geçmez).
3. Yükleme tamamlanınca sunucuya bildirilir.
4. Arka plan işi: tür doğrulama, virüs taraması, EXIF temizleme, küçük resim üretimi.
5. Hazır dosya `review_items` veya ilgili modüle bağlanır.
6. Okuma için kısa ömürlü imzalı URL (≤ 5 dk), yalnızca yetkili rol.
7. Saklama: kıyafet 30 gün (vardiya sonrası), denetim/onboarding 5 yıl (`07` / TR-DAT-006).

## 10. Asistan (IW Assistant) mimarisi

- İstek, sunucu tarafındaki asistan servisine gider. İstemci doğrudan LLM sağlayıcısına bağlanmaz.
- Asistan yalnızca çalışanın kendi verisini okur (vardiya, başvuru durumu, eksik adım). Başka kullanıcı verisine erişemez.
- İstemci tarafında her AI yanıtı "AI-generated" etiketi ve uyarı metniyle gösterilir.
- Sağlık, hukuk ve ödeme konularında asistan insana yönlendirir.
- Konuşmalar şifreli saklanır; kullanıcı silene veya **90 gün** sonra otomatik silinir (MVP).

## 11. Güvenlik mimarisi (özet)

- **Kimlik:** OTP tabanlı giriş, kısa ömürlü erişim token'ı, yenileme token'ı rotasyonu.
- **Yetki:** RBAC + kiracı kapsamı. Her uç noktada `tenant_id` ve rol kontrolü.
- **Veri:** Hassas alanlar alan düzeyinde şifreli. Belgeler ayrı bir kova (bucket) ve ayrı anahtarla.
- **Denetim:** `audit_events` yalnızca ekleme. Yönetici belge açtığında, karar verdiğinde ve yapılandırma değiştirdiğinde yazılır.
- **Ağ:** Özel alt ağlar, veritabanı ve nesne depolamaya yalnızca servis erişimi.

## 12. Ölçeklenme ve dayanıklılık

- Vardiya listesi: Redis önbelleği (1 dk TTL), yayın olayında önbellek geçersizleştirilir.
- Okuma ağırlıklı uçlar için okuma çoğaltıcıları (read replica).
- Rezervasyon işlemi: `SELECT ... FOR UPDATE` veya koşullu güncelleme ile çifte rezervasyon engellenir. `UNIQUE (shift_id, worker_id)` ve kapasite sayacı birlikte kullanılır.
- Olay tüketicileri idempotent yazılır (olay kimliği ile tekrar işleme kontrolü).
- Devre kesici (circuit breaker): dış sağlayıcı hatalarında (SMS, LLM, tarama) kullanıcı akışı bozulmaz, işlem kuyruğa alınır.

## 13. Ortamlar ve dağıtım

| Ortam | Amaç | Veri |
|---|---|---|
| `dev` | Geliştirme | Sentetik |
| `staging` | Üretim benzeri test | Maskelenmiş veya sentetik |
| `prod` | Canlı | Gerçek |

Dağıtım: konteyner (Docker), orkestrasyon (Kubernetes veya yönetilen eşdeğeri). Veritabanı şema değişiklikleri geriye uyumlu (expand-contract) yapılır.

## 14. Açık teknik kararlar

| Konu | Seçenekler | Öneri |
|---|---|---|
| Mobil çatı | React Native / Flutter / Native | React Native (web ekibi ile ortak TypeScript) |
| Web | Next.js / Remix | Next.js |
| Backend dili | Node.js (TypeScript) / Go / Python | TypeScript (tek dil) veya Go (yüksek eşzamanlılık) |
| Veritabanı | PostgreSQL | PostgreSQL |
| Kuyruk | SQS / RabbitMQ / Kafka | SQS (yönetilen) |
| Arama (vardiya) | PostgreSQL + indeks / OpenSearch | PostgreSQL başlangıçta, ölçeklenince OpenSearch |
| Kimlik sağlayıcı | Kendi OTP / Auth0 / Cognito | Kendi OTP (kontrol) veya Cognito |
