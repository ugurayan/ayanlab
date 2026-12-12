# AyanLab CRM — Sistem Tasarımı

> Durum: **uygulama devam ediyor** (bu dosya son adımda gerçek durumla güncellenir).
> Referans: Teamgram CRM ekranları (`reference-screenshots/teamgram/`).
> Öncelik: **US pazarı** (USD, US sales tax, US telefon/adres formatı, İngilizce UI).

---

## 1. Amaç ve kapsam

Teamgram tarzı mobil-öncelikli bir CRM: kişiler/şirketler, fırsatlar (pipeline), ürünler, teklifler (quote), siparişler (müşteri/tedarikçi), notlar, hatırlatıcılar, ekler, etiketler, departmanlar, kullanıcılar, kayıt bazlı erişim hakları (Access Rights), raporlar ve ayarlar.

Platform (`ayanlab-platform`) ile entegrasyon:

| Konu | Kaynak |
|---|---|
| Kimlik (login, token, refresh, logout) | Platform `/core/api/**` |
| RBAC (rol, policy group, permission) | Platform `db/authz/crm.json` (platform initialization) |
| Demo hesaplar | Platform açılışında `crm.json` → `users` (her açılışta sıfırlanır) |
| E-posta / SMS / bildirim / dosya | Platform servisleri (CRM bunları çağırır, kendi kopyasını tutmaz) |
| İş verisi | CRM kendi şemasında (`crm`), PostgreSQL |
| Yetki kontrolü | `@RequirePermission` (platform-core) + kayıt bazlı erişim (CRM içi) |

---

## 2. Mimari

```
 ┌──────────────┐      ┌──────────────────┐
 │ CRM UI (React)│      │ CRM Mobile (Flutter)│
 │ :3106         │      │ iOS/Android/macOS  │
 └──────┬───────┘      └─────────┬────────┘
        │  /core/api/* (login)   │  /crm/api/* (Bearer + X-App-Id)
        ▼                        ▼
 ┌──────────────────────────────────────────┐
 │ Platform backend  :8102  (ayanlab-platform)│
 │  • Auth, token, refresh, logout           │
 │  • RBAC catalog import (db/authz/*.json)  │
 │  • Demo users reset on every start        │
 │  • Email / SMS / notifications / GCS      │
 └──────────────▲───────────────────────────┘
                │ ayanlab-platform-core (JAR): JWT filter, @RequirePermission, BaseController
 ┌──────────────┴───────────────────────────┐
 │ CRM backend :8106  (Spring Boot 3.3, J21)  │
 │  controller → service → repository (JPA)   │
 │  DemoDataSeeder (her açılışta reset)       │
 └──────────────┬───────────────────────────┘
                ▼
        PostgreSQL  schema `crm`  (CRM_DB_*)
        Redis: platform authz cache (AUTHZ_CACHE_*)
```

Kafka: CRM bu iterasyonda event yayınlamıyor (platform Kafka altyapısı hazır; olay yayını sonraki adım).

---

## 3. Platform initialization

Platform açılışında sırasıyla:

1. `AppsCatalogLoader` → `db/apps-catalog.json` (CRM app id: `5fd9fde7-e513-40fb-9622-9ce3e9699f89`, `/crm/api`).
2. `AuthorizationCatalogLoader` → `classpath:db/authz/*.json` (CRM: `db/authz/crm.json`).
   - Organizasyon (stable id), resource/permission, policy group, role, kullanıcı.
   - **Demo kullanıcılar** (`"demo": true`): açılışta önce eski app-scoped profil/rol/policy/detay/org bağları silinir, şifre yeniden yazılır, sonra profil sabit id ile yeniden oluşturulur. Yani her açılış aynı bilinen duruma döner.
3. CRM backend açılışında `DemoDataSeeder` CRM demo org'unun iş verisini (şirket, kişi, fırsat, teklif, sipariş…) siler ve yeniden yükler.

---

## 4. Roller ve izinler

Permission kodu: `crm:{resource}:{action}`. Resource'lar: `dashboard, companies, contacts, opportunities, products, quotes, orders, notes, reminders, attachments, tags, departments, members, reports, settings, feedback`. Action'lar: `read, create, update, delete, manage`.

| Rol | Kapsam |
|---|---|
| `ORGANIZATION_ADMINISTRATOR` | `crm:*:*` — tam yetki (kullanıcı/departman yönetimi dahil) |
| `SALES_MANAGER` | Tüm satış kayıtları CRUD + raporlar; departman/üye sadece okuma |
| `SALES_REP` | Satış kayıtları CRUD (silme hariç), kendi ayarları, geri bildirim |
| `VIEWER` | Yalnızca okuma + kendi ayarları + geri bildirim |

Kayıt bazlı erişim (Access Rights, Teamgram ekranı):
- Kayıtta grant yoksa → organizasyondaki herkes görür (Teamgram "All Users" varsayılanı).
- Grant varsa → yalnızca sahip (owner) + grant edilen kullanıcı / departman / "All users" görür.
- Düzenleme: sahip + `EDITOR` grant'ı olanlar. Okuma: `READER` veya `EDITOR`.

---

## 5. Veri modeli (schema `crm`)

Tüm tablolar: `id uuid`, `org_id`, `owner_profile_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `version`.

| Entity | Önemli alanlar | İlişki |
|---|---|---|
| `crm_department` | name, code | org |
| `crm_member` | profile_id, display_name, email, job_title, department_id, active | → department |
| `crm_company` | name, trading_name, phone, mobile, fax, email, website, address_line1/2, city, state, postal_code, country, tax_id (EIN), payment_due_days, description, industry, publish_to_feed | → owner member |
| `crm_contact` | first_name, last_name, job_title, email, mobile, whatsapp, work_phone, website, address, description, external_id, starred, payment_due_days | → company |
| `crm_opportunity` | name, expected_amount, currency, status (OPEN/WON/LOST), stage, probability, expected_close_date, details | → company, contact |
| `crm_product` | sku, name, unit_price, currency, tax_rate, description, active | — |
| `crm_quote` | quote_number, subject, status (DRAFT/SENT/ACCEPTED/REJECTED/EXPIRED), prices_include_tax, discount_type (PERCENT/AMOUNT), discount_value, subtotal, tax_total, total, currency, valid_until | → company, contact, opportunity |
| `crm_order` | order_number, direction (CUSTOMER/SUPPLIER), status (NEW/CONFIRMED/SHIPPED/CLOSED/CANCELLED), total, currency, order_date, due_date | → company, quote |
| `crm_document_line` | document_type (QUOTE/ORDER), document_id, line_type (ITEM/TITLE), product_id, title, quantity, unit_price, tax_rate, line_total, sort_order | polymorphic |
| `crm_note` | record_type, record_id, body, author_profile_id | polymorphic |
| `crm_reminder` | title, due_at, record_type, record_id, done | — |
| `crm_attachment` | record_type, record_id, file_name, content_type, size_bytes, content (bytea, ≤5 MB) | polymorphic |
| `crm_access_grant` | record_type, record_id, grantee_type (USER/DEPARTMENT/ALL), grantee_id, level (READER/EDITOR) | polymorphic |
| `crm_tag` | name, color | org (katalog) |
| `crm_record_tag` | record_type, record_id, tag_id | join |
| `crm_feedback` | profile_id, message | — |
| `crm_preference` | profile_id, pref_key, pref_value | — |

Kayıt türleri (`record_type`): `COMPANY, CONTACT, OPPORTUNITY, QUOTE, ORDER, PRODUCT`.

---

## 6. Akışlar

**Giriş:** UI/mobil → `POST /core/api/login` (email, password, appKey=`crm`) → access + refresh token → sonraki isteklerde `Authorization`, `X-App-Id`, `X-Profile-Id`, `X-Org-Id`.

**Yetki:** `@RequirePermission("crm:quotes:create")` → platform aspect'i token permission listesine bakar. Token eskiyse `X-Authz-Stale: true` → istemci `/core/api/refresh`.

**Fırsat aşaması:** `PATCH /crm/api/opportunities/{id}/stage` → aşama olasılığı otomatik set edilir; `Closed Won` → `status=WON`, `Closed Lost` → `status=LOST`.

**Teklif:** satırlar (ITEM/TITLE) → ara toplam, satır vergisi, indirim (% veya tutar), `prices_include_tax` seçeneğiyle toplam. Teklif `ACCEPTED` olunca "Create order" ile sipariş üretilir (satırlar kopyalanır).

**Erişim hakkı:** `PUT /crm/api/records/{type}/{id}/access` → grant listesi değiştirilir; kaydın sahibi ve EDITOR grant'ı olanlar değiştirebilir.

**Demo sıfırlama:** platform açılışı → hesaplar; CRM açılışı → iş verisi. İkisi de idempotent ve her açılışta aynı sonuca gelir.

---

## 7. Kullanım senaryoları (özet)

| # | Senaryo | Rol |
|---|---|---|
| UC-01 | Yeni şirket ve birincil kişi oluştur | Rep, Manager, Admin |
| UC-02 | Fırsatı aşamalar arasında taşı (Kanban) | Rep (kendi), Manager (tümü) |
| UC-03 | Ürün ekleyip teklif hazırla, indirim uygula | Rep, Manager |
| UC-04 | Kabul edilen teklifi siparişe dönüştür | Manager, Admin |
| UC-05 | Kayda not, hatırlatıcı, dosya ekle | Rep, Manager |
| UC-06 | Kaydı belirli departmana/kullanıcıya kısıtla | Manager, Admin |
| UC-07 | Departman oluştur, üyeyi departmana ata | Admin |
| UC-08 | Pipeline ve gelir raporunu gör | Manager, Admin, Rep (kısmi) |
| UC-09 | Dil/bildirim tercihi ve geri bildirim gönder | Herkes |
| UC-10 | Yalnızca görüntüleme | Viewer |

---

## 8. Ekranlar (Teamgram referansı)

| Teamgram ekranı | AyanLab karşılığı |
|---|---|
| Yan menü (renkli modül ikonları) | UI sidebar + mobil drawer, modül renkleri teamgram paletine yakın |
| Contacts listesi + A–Z kaydırma | Contacts (harf indeksi, yıldız, arama) |
| New Company / New Contact formu | Şirket / Kişi formu (genel, diğer bilgiler, erişim hakları) |
| Create Opportunity | Fırsat formu (aşama, olasılık, tarih, para birimi) |
| Quotes listesi (toplam $) | Teklif listesi + toplam footer |
| Create Quote | Teklif formu: ilgili fırsat, müşteri, kişi, Order Items, Add item / Add title, Prices (incl/excl tax), Discount % / Amount |
| Access Rights (Owner, Editors/Readers, All Users/Departments/Users) | Access Rights paneli |
| Manage Tags | Etiket yönetimi |
| Settings (hesap, konum notu, geri bildirim, bildirim ayarı, çıkış) | Ayarlar |
| Notification Settings | Bildirim tercihleri |
| Feedback | Geri bildirim |

---

## 9. Demo hesapları

Şifre (hepsi): `Demo123!` — Organizasyon: **Acme Field Services Inc.** (US)

| E-posta | Rol | Ad | Departman |
|---|---|---|---|
| `admin@crm.test` | ORGANIZATION_ADMINISTRATOR | Jordan Lee | — |
| `manager@crm.test` | SALES_MANAGER | Maya Chen | Sales East |
| `rep@crm.test` | SALES_REP | Ryan Brooks | Sales East |
| `rep2@crm.test` | SALES_REP | Sofia Martinez | Sales West |
| `viewer@crm.test` | VIEWER | Sam Patel | Customer Success |

Demo iş verisi: 2 departman, 5 üye, 8 ürün, 6 şirket, 10 kişi, 7 fırsat, 4 teklif (satırlarla), 3 sipariş, notlar, hatırlatıcılar, etiketler, erişim kısıtları.

---

## 10. Çalıştırma

- Platform: `./run-apps.sh .env.remote platform backend` (port 8102)
- CRM backend: `./run-apps.sh .env.remote crm backend` (port 8106)
- CRM UI: `./run-apps.sh .env.remote crm ui` (port 3106)
- CRM mobil: `cd ayanlab-crm/ayanlab-crm-mobile && flutter run` (API: `--dart-define=CRM_API_BASE=http://localhost:8102`)

---

## 11. Bilinen sınırlar / sonraki adımlar

- Kafka olay yayını yok (altyapı hazır).
- Dosya ekleri şimdilik DB'de (≤5 MB); üretimde platform GCS (`CloudFile`) kullanılmalı.
- Kullanıcı davetleri platform kayıt akışına bağlı; CRM yalnızca `crm_member` kaydı tutar.
- Çok dilli UI: İngilizce (US öncelikli). Diğer diller sonraki adım.
