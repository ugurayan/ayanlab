# AyanLab PMS — Buildium-referenced module suite

Tarih: 2026-12-10
Kapsam: `ayanlab-pms` (backend, web UI, mobil) + `ayanlab-platform` (authz/subscription kataloğu)
Referans: `reference-screenshots/buildium/buildium/` (74 ekran görüntüsü)

Bu doküman üç şeyi kapsar: (1) ne tasarlandı, (2) ne uygulandı ve nasıl doğrulandı, (3) ne kaldı.
Yapılmamış işler "Açık işler" bölümünde ayrıca listelenmiştir.

---

## 1. Ürün kararı

- Buildium referans alınır, ama tüm özellikler tek pakette sunulmaz.
- Her modül ayrı ücretlendirilir. Çekirdek (Core) her hesaba dahildir.
- Bir sayfaya erişim iki koşulun birlikte sağlanmasına bağlıdır:
  1. Kullanıcının persona'sı o modüle izin veriyor olmalı (rol kısıtı).
  2. Kurum o modülü satın almış olmalı (ticari kısıt).
- Rol izni var, satın alma yok → modül menüde kilitli (Lock) görünür, tıklanınca upsell sayfası açılır.
- Satın alma var, rol izni yok → upsell değil, "rolünüz için kullanılamıyor" sayfası açılır.

## 2. Sistem sınırı: platform vs PMS

| Sorumluluk | Yer | Not |
|---|---|---|
| Kimlik doğrulama, oturum, token | Platform (`/core/api`, port 8102) | PMS kendi auth'unu üretmez |
| Kullanıcı, kurum (org), rol, policy group | Platform `db/authz/ipms.json` | Startup'ta upsert edilir |
| Abonelik planları, fiyat, feature | Platform `db/subscription-data.json` | `appCode: ipms` |
| Kurum → modül satın alma kaydı | Platform (hedef) | Şu an UI fail-closed, bkz. Açık işler |
| PMS domain verisi (mülk, daire, kira, iş emri…) | PMS backend (`/pms/api`, port 8105) | HRM'deki veri yapısı deseni izlenir |
| Persona → menü/dashboard/landing eşlemesi | PMS UI `config/personas.ts`, `config/nav.ts` | Veri değil, sunum kuralı |
| Signup wizard | PMS UI + PMS backend `/pms/api/signup/*` | Platform auth'a bağlanır |

Kural: **kimlik ve yetki platformdan gelir, domain verisi PMS'te kalır.** PMS backend'deki `authz/ipms.json`, platform dosyasının kopyasıdır. Kopya ayrışırsa (bu oturumda zaten ayrışmıştı) yetki hataları çıkar. Bkz. Açık işler.

## 3. Persona matrisi

Buildium rolü → ipms rolü → PMS UI persona → mobil aile → varsayılan landing.

| Buildium rolü | ipms rolü (platform) | Web persona (PmsPersona) | Mobil aile | Landing |
|---|---|---|---|---|
| Administrator | ORGANIZATION_ADMINISTRATOR | ORGANIZATION_ADMINISTRATOR | manager | /app/dashboard |
| Property Manager | PROPERTY_MANAGER | PROPERTY_MANAGER | manager | /app/dashboard |
| Leasing Agent | LEASING_AGENT | LEASING_AGENT | manager | /app/dashboard |
| Accountant | ACCOUNTANT | ACCOUNTANT | manager | /app/dashboard |
| Community Association Manager | COMMUNITY_ASSOCIATION_MANAGER | COMMUNITY_ASSOCIATION_MANAGER | manager | /app/dashboard |
| Maintenance Manager | MAINTENANCE_ORGANIZATION | MAINTENANCE_ORGANIZATION | manager | /app/dashboard |
| Maintenance Worker | MAINTENANCE_STAFF | MAINTENANCE_STAFF | field | /app/tasks |
| Vendor | VENDOR | VENDOR | field | /app/maintenance/work-orders |
| Rental Owner | PROPERTY_OWNER | PROPERTY_OWNER | resident | /app/portals/owner |
| Resident | TENANT | TENANT | resident | /app/portals/tenant |
| Field staff | FIELD_STAFF | FIELD_STAFF | field | /app/dashboard |

Notlar:
- `COMMUNITY_ASSOCIATION_MANAGER` bu çalışmada yeni eklendi (ipms.json'da yoktu). Policy group: associations, occupants, assessments, violations, architectural requests, accounting read/export, communication, tasks, files, reports, analytics read, portals read, settings read, properties read, rental owners read, dashboard read.
- Mobil "aile" üç değerlidir (`PmsFamily`: manager / resident / field). Dashboard, FAB ve varsayılan menü aileye göre belirlenir. Persona (`PmsPersona`) 11 değerlidir ve etiket/ikon/e-posta bilgisini taşır.

### 3.1 Dashboard widget'ları

`config/dashboardWidgets.ts` her widget'ı rol listesiyle tanımlar. `primaryPersona` öncelik sırasıyla belirlenir:
ORGANIZATION_ADMINISTRATOR → PROPERTY_MANAGER → COMMUNITY_ASSOCIATION_MANAGER → ACCOUNTANT → LEASING_AGENT → MAINTENANCE_ORGANIZATION → FIELD_STAFF → MAINTENANCE_STAFF → VENDOR → PROPERTY_OWNER → TENANT.

## 4. Modül kataloğu ve fiyat

Fiyatlar USD cent / ay. Yıllık fiyat tanımlı değil (bkz. Açık işler).

| Kod | Ad | Aylık | Referans Buildium bölümü | Ücret |
|---|---|---|---|---|
| IPMS_CORE | Çekirdek (panel, görev, dosya, ayarlar, kullanıcı/rol) | 0 | Dashboard, Tasks, Files, Settings | Dahil |
| IPMS_RENTALS | Kiralamalar (mülk, daire, kiracı, kira listesi, mal sahibi) | 4900 | Rentals | Ek |
| IPMS_LEASING | Kiralama süreci (ilan, başvuru, sözleşme) | 2900 | Leasing | Ek |
| IPMS_ASSOCIATIONS | Site yönetimi (sahiplik, ihlal, mimari talep) | 3900 | Associations | Ek |
| IPMS_ACCOUNTING | Muhasebe (defter, banka, fatura, EFT, bütçe) | 5900 | Accounting | Ek |
| IPMS_MAINTENANCE | Bakım (talep, iş emri, tedarikçi, denetim) | 2900 | Maintenance | Ek |
| IPMS_COMMUNICATION | İletişim (duyuru, SMS, posta, şablon) | 1900 | Communication | Ek |
| IPMS_PORTALS | Portallar (sakin, mal sahibi, kiracı, web sitesi) | 1900 | Resident Center / Portals | Ek |
| IPMS_ANALYTICS | Analiz merkezi (gelişmiş raporlar) | 2500 | Reports / Analytics | Ek |
| IPMS_TR_COMPLIANCE | Türkiye operasyonları (gecikme cezası, sayaç, ATS kodu, koli, devriye, geçiş, puantaj) | 2500 | (Türkiye'ye özgü, Buildium'da karşılığı yok) | Ek |

Paid planlarda `trialDays: 14`. Plan kodları `subscription-data.json` içinde uuid5 ile üretilmiştir.

Demo kurum (`demo_ayanlab`) için satın alınmış modüller: CORE, RENTALS, LEASING, ASSOCIATIONS, ACCOUNTING, MAINTENANCE, COMMUNICATION, PORTALS, TR_COMPLIANCE. **ANALYTICS bilinçli olarak satın alınmamış** tutuldu; upsell akışını demo üzerinden göstermek için.

## 5. Akışlar

### 5.1 Login
1. Kullanıcı e-posta/şifre ile `POST /core/api/login` çağırır (X-App-Id header'ı ile).
2. Yanıttaki `roles` persona'ya eşlenir (`mapRoles`). Eşleşen persona yoksa **giriş reddedilir** (fail-closed; önceki sürümde PM'e düşüyordu).
3. Yanıttaki `modules` kod listesi `entitledModules`'a eşlenir. `modules` yoksa yalnızca IPMS_CORE varsayılır.
4. `login()` kullanıcıyı döndürür; LoginPage `landingForRoles(user.roles)` ile persona'nın landing'ine gider.
5. Login ekranında "Hesap oluştur" bağlantısı `/signup`'a gider.

### 5.2 Signup wizard (6 adım)
`views/auth/SignupPage.tsx`. Taslak `pms_signup_v1` cookie'sinde tutulur (1 gün; şifre yazılmaz).

1. **Hesap**: ad, soyad, e-posta, telefon ülkesi, telefon, şifre (min 8), şifre tekrarı.
2. **Doğrulama**: e-posta kodu ve telefon kodu. Mock modda kod `123456`.
3. **Hesap türü**: Bireysel veya Kurum.
4. **Ayrıntılar**:
   - Bireysel → rol: Sakin/Kiracı (TENANT_RENTER), Mülk sahibi (PROPERTY_OWNER), Tedarikçi (VENDOR), Bakım personeli (MAINTENANCE).
   - Kurum → üç mod: yeni kurum oluştur / davet kodu ile katıl / mevcut kuruma katılma talebi (isimle arama).
5. **Modüller**: Core dahil, diğerleri ayrı fiyatla; aylık toplam canlı hesaplanır.
6. **Özet ve gönderim**: `completeSignup` → otomatik `login()` → persona landing.

Mock modda (`VITE_MOCK_ONLY`, varsayılan true) tüm adımlar `api/services/signup.ts` içinde bellek içinde çalışır. Gerçek modda adımlar `/pms/api/signup/*` uçlarına gider.

### 5.3 Modül erişim kapısı (web)
`ui/layout/AppShell.tsx`:
- Menü, persona'nın izinli modüllerine göre filtrelenir. Satın alınmamış modül Lock ikonuyla ve "Satın alınmadı" etiketiyle görünür.
- Ana içerik: rol izni yoksa `ModuleUpsellPage reason="role"`; satın alma yoksa `reason="purchase"`; ikisi de tamamsa `<Outlet />`.
- Upsell butonu `/app/settings/subscriptions`'a gider.

### 5.4 Demo hesapları
- Kaynak: `ayanlab-platform/.../db/authz/ipms.json` (11 persona + `system@ipms.local`). Şifre `password`, kurum `demo_ayanlab`.
- `AuthorizationCatalogLoader` startup'ta (`platform.db.load-authorization-catalog: true`) `AuthorizationCatalogImportService.importCatalog` çağırır. Bu, org/permission/policy/rol/kullanıcı/profil kayıtlarını e-posta+app anahtarıyla upsert eder. **Silinen demo hesap bir sonraki başlatmada geri gelir.**
- Bu import yalnızca eksikleri ekler/günceller; katalogda olmayan kullanıcıları silmez.
- Web demo girişleri: `config/demoAccounts.ts` (11 hesap). Mobil demo girişleri: `core/mock/pms_mock.dart` `demoLogins` (aynı 11 hesap).

### 5.5 Mobil
- `PmsPersona` 11 değer, `PmsFamily` 3 değer. Dashboard/FAB/menü/bildirim kararları ailede verilir.
- Persona seçimi SharedPreferences'ta `mock.persona.v2` anahtarıyla **isimle** saklanır (eski `mock.persona` int anahtarı okunmaz; eski değer çakışmasın diye yeni anahtar).
- Demo girişi e-postaya göre persona'yı seçer; eşleşmezse `propertyManager`.

## 6. Çok dilli destek (i18n)

- **Web**: `src/i18n/catalog/en.ts` ve `tr.ts`. Diğer 23 yerel `packs.ts` içinde `LOCALE_PATCHES` olarak deep-merge edilir; eksik anahtar İngilizceye düşer. Dil seçimi arayüzden yapılır (`state/locale.tsx`). Bu oturumda eklenen anahtarlar: `modules.*`, `signup.*`, `login.signUp`.
- **Mobil**: 25 ARB dosyası (`lib/core/i18n/app_*.arb`), her biri 69 anahtar, parite doğrulandı. Bu oturumda yeni anahtar **eklenmedi**: persona etiketleri ve PMS mock metinleri Dart içinde Türkçe sabit yazılıdır.
- Platform locale kataloğu `locales/ayanlab-locales.json` 25 kodu içerir.

## 7. Uygulanan değişiklikler

### Platform (`ayanlab-platform`)
- `db/authz/ipms.json`: COMMUNITY_ASSOCIATION_MANAGER rolü + policy group; 6 yeni demo kullanıcı. Sayılar: roller 15, policy group 15, kullanıcı 20. Mevcut uncommitted `system@ipms.local` değişikliği korundu.
- `db/subscription-data.json`: `appCode: ipms` kataloğu, 10 plan, aylık fiyat, feature'lar.
- Test: `IpmsBuildiumPersonaCatalogTest` (4 test): persona rolleri ve policy group'ları var; demo kullanıcılar mevcut org ve rollere bağlı; her persona'nın demo hesabı var; modül planları fiyatlı ve benzersiz.

### PMS backend
- `src/main/resources/authz/ipms.json`: platform dosyasının kopyasıyla değiştirildi (eski kopya ayrışmıştı).
- Test: `IpmsAuthorizationCatalogTest` geçti.

### PMS web UI (`ayanlab-pms-ui`)
- Yeni: `config/modules.ts`, `config/personas.ts`, `api/services/signup.ts`, `views/auth/SignupPage.tsx`, `views/billing/ModuleUpsellPage.tsx`, `e2e/persona-modules.spec.ts`.
- Yeniden yazıldı: `types/auth.ts`, `config/dashboardWidgets.ts`, `config/demoAccounts.ts`.
- Değiştirildi: `config/nav.ts` (modül alanları, `moduleForPath`), `mock/mockDb.ts` (11 hesap, `registerMockUser`), `api/services/auth.ts` (`mapModules`, fail-closed rol), `ui/layout/AppShell.tsx` (kapılar), `state/auth.tsx` (`login` kullanıcıyı döndürür), `views/auth/LoginPage.tsx` (kayıt bağlantısı, landing), `router/index.tsx` (`/signup`), `i18n/catalog/en.ts` ve `tr.ts`.

### PMS mobil (`ayanlab-pms-mobile`)
- `core/mock/pms_mock.dart`: `PmsFamily`, 11 `PmsPersona` (family/email/label/icon), `personaFromEmail`, `demoLogins` (11), bildirim ve modül kapsamları aileye göre.
- `core/state/app_state.dart`: isim tabanlı persona saklama.
- `features/home/home_page.dart`, `features/shell/main_shell.dart`, `features/pms/pms_pages.dart`, `features/search/search_page.dart`: aile kullanımı.

### Çalıştırma betikleri
- `run-apps.sh` `seed_demo_users()`: PMS demo hesapları listelendi; katalog import'unun eksikleri her başlatmada geri eklediği not edildi.

## 8. Doğrulama (bu oturumda çalıştırıldı)

| Alan | Komut | Sonuç |
|---|---|---|
| Platform | Maven offline, Java 21: `IpmsBuildiumPersonaCatalogTest` (4), `PlatformAuthorizationCatalogFilesTest` | Geçti |
| PMS backend | `IpmsAuthorizationCatalogTest` | Geçti |
| PMS UI tip | `npx tsc --noEmit` | Hata yok (exit 0) |
| PMS UI build | `npx vite build` | Başarılı (uyarı: chunk > 500 kB, mevcut) |
| PMS UI e2e | `npx playwright test` (Chromium kuruldu) | 7/7 geçti |
| Mobil analiz | `flutter analyze` | Hata yok; 2 `info` (RadioListTile `groupValue` deprecation, `main_shell.dart:139-142`) |
| Mobil test | `flutter test` | 2/2 geçti |

E2E kapsamı: pm/owner/worker/accountant/pm-purchased senaryoları, mevcut 2 eski test, signup wizard'ın uçtan uca çalışması (hesap → doğrulama → kategori → detay → modüller → özet → giriş → dashboard).

Doğrulanmayanlar: gerçek backend (VPS Postgres, `.env.remote`) ile uçtan uca login ve signup çalıştırılmadı; UI yalnızca mock modda test edildi.

## 9. Açık işler

Öncelik sırasıyla.

1. **Gerçek login'de modül listesi**: platformun `/core/api/login` yanıtı `modules` döndürmüyor. Şu an UI fail-closed olarak yalnızca IPMS_CORE varsayıyor; yani gerçek ortamda ücretli modüller hiç açılmaz. Platforma kurum→modül satın alma kaydı ve yanıta `modules` ekleme gerekli.
2. **Signup'ta seçilen modüllerin kalıcılığı**: gerçek modda `completeSignup` modül seçimini göndermiyor; bu alan için backend ucu yok.
3. **Fail-open kalıntı kontrolü**: `mapRoles` artık boş eşleşmede hata atıyor. Platform tarafında rolsüz kullanıcı oluşturulabiliyorsa bu hata kullanıcıya düz "giriş yapılamadı" olarak görünür; mesaj iyileştirilmeli.
4. **Authz kopya ayrışması**: PMS backend `authz/ipms.json` ile platform `db/authz/ipms.json` elle senkron tutuluyor. Bir CI kontrolü (dosya eşitliği testi) eklenmeli.
5. **Yıllık fiyat**: ipms planlarında yalnızca aylık fiyat var. Fiyatlar placeholder; ürün sahibi onayı gerekiyor.
6. **Buildium ekran birebir eşleme**: 74 ekran görüntüsü tek tek modüllere eşlenmedi; modül düzeyinde eşleme yapıldı. Her Buildium ekranı için bir sayfa/veri listesi eşlemesi (ekran → route → bileşen) yazılmalı.
7. **Mobil signup ve login parity**: mobil tarafta 6 adımlı signup wizard yok; login ekranı persona'ya göre landing yapmıyor (demo seçimi var, yönlendirme aileye göre yapılıyor). Web'deki modül kapıları mobilde yok (menü aileye göre filtreleniyor, satın alma kontrolü yok).
8. **Mobil i18n**: persona etiketleri ve yeni mobil metinler Dart'ta sabit Türkçe. 25 ARB'ye anahtar eklenmeli ve `AppLocalizations` üzerinden okunmalı.
9. **Web i18n kapsamı**: yeni anahtarlar yalnızca `en` ve `tr` içinde. Diğer 23 dil İngilizceye düşer; çeviri gerekiyor.
10. **Mobil `RadioListTile` deprecation**: `RadioGroup`'a geçiş (2 info).
11. **Gerçek ortam doğrulaması**: `.env.remote` ile VPS Postgres'e karşı platform başlatıp demo hesapların her başlatmada geri geldiği, login ve signup'ın uçtan uca çalıştığı doğrulanmalı.
12. **Git**: değişiklikler commit edilmedi. Commit ve push kullanıcı onayıyla yapılacak.
13. **Yetki denetimi**: API tarafında modül kapısı yok; yalnızca UI kapılıyor. Doğrudan API çağrısı satın alınmamış modüle erişebilir. Backend'de modül bazlı yetki kontrolü gerekli.
