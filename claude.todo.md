# Claude TODO — HRM & Platform eksikleri

> Tarih: 2026-12-10 · Kaynak: `README*.md`, `ayanlab-hrm/docs/03`, `07`, `TODO.md`, `docs/superpowers/specs/2026-11-25-coople-berry-function-map.md`, ve kod taraması (`ayanlab-hrm-backend`, `ayanlab-platform-backend`).
> **Hedef:** InstaWork / Coople benzeri, Uber benzeri **konum + profil + puan** bazlı otomatik iş ataması; yasal uyum, eğitim, dil, sertifika kurallarıyla.
> **Kural:** Bitince `- [x]` + kısa not (tarih). Önce P0, sonra P1.
> **Not:** `ayanlab-hrm/docs/TODO.md` içindeki birçok `[x]` madde mock/iskelet. Bu dosya kodda doğrulanan gerçek boşlukları tutar.

---

## Mevcut durum özeti (kanıt)

| Konu | Durum | Kanıt |
|---|---|---|
| Otomatik eşleştirme motoru | **Yok** | `MarketplaceShiftService.java:129` — `auto_matching` sadece uygun çalışan "Book" dediğinde anında `booked` yapıyor. Kimseyi atamıyor. |
| `smart-assign` / `top-pros-only` | UI'da var, backend'de yok | `StaffingRules.java:23`, `JobCreationWizard.tsx` |
| Konum (enlem/boylam) | Kısmi | `Location.java:42-43` alanları var; çalışan konumu yapılandırılmış değil (`ProfileLocationDetail.details` JSON blob). Mesafe hesaplama/filtre yok. |
| Puan / güvenilirlik | Alan var, formül yok | `Worker.java:25-28` (`rating`, `reliability`, `acceptanceRate`); hesaplama kuralı (BK-08) ve `priority_penalty` uygulanmıyor. |
| Müsaitlik | Veri var, eşleştirmeye bağlı değil | `FreeTimeWindowController` / `FreeTimeWindowService` var. |
| Sertifika / onboarding / doğrulama gereksinimi | **Stub — her zaman geçer** | `RequirementStatusChecker.java:43`: `case "certificate", "onboarding", "verification" -> true;` |
| Yaş / yasal alanlar | Kısmi | `platform User.java:44` `birthDate` (MM/DD/YYYY) var; yaş kuralı yok. |
| Rıza / kullanım koşulları / KVKK onayı | **Yok** | `platform` ve `hrm-backend` içinde consent/terms kaydı yok. |
| Eğitim, dil, sertifika şeması | Şemasız JSON | `Education`, `ProfileLanguage`, `WorkerCertificate`, `WorkExperience` → `details JsonNode`. Doğrulama ve tip yok. |
| Pozisyon gereksinimi tipleri | Dil/eğitim/yaş yok | `quiz`, `skill`, `attire`, `certificate`, `onboarding`, `verification` (`RequirementStatusChecker.java`) |
| Şema yönetimi | Flyway yok | `README.md`: Hibernate `ddl-auto`. |
| HRM backend test | Çok az | `src/test` altında 9 dosya. |

---

## P0 — Yasal uyum & güvenlik (önce bunlar)

- [~] **L0-01** Sertifika gereksinimi gerçek kontrol. _2026-12-10:_ `certificate` artık onaylı + süresi dolmamış + `requirementCode` eşleşmesi ile kontrol ediliyor. Bilinmeyen tipler fail-closed (`default -> false`). **Kalan:** `onboarding` ve `verification` hâlâ stub (`RequirementStatusChecker`).
- [x] **L0-02** Sertifika süre (expiry) kontrolü. _2026-12-10:_ `expiresOn` geçmişse eksik sayılır (`RequirementStatusCheckerTest`).
- [ ] **L0-03** Rıza ve kullanım koşulları modülü: sürümlü metin, kabul kaydı (kim, ne zaman, hangi sürüm, IP/cihaz), KVKK/GDPR açık rıza.
  - Kanıt: Coople profil ekranında "Koşullar" yok; kodda consent/terms yok.
- [ ] **L0-04** Yaş doğrulama kuralı (pazar bazlı minimum yaş). `birthDate` zorunlu/doğrulanmış olsun; yaşı yetmeyen çalışan eşleştirmeye girmesin.
  - Kanıt: `User.java:44`, `birthdateVerified` var ama kural yok.
- [ ] **L0-05** Çalışma izni / right-to-work alanı ve pazar eklentisi (ABD W-2 `07` kararında MVP dışı; jenerik alan gerekli).
- [ ] **L0-06** Eşleştirme girdilerinde korumalı özniteliklerin (yaş, cinsiyet, etnik köken, din, gebelik, engellilik) **kullanılmaması** kuralı. `07` red nedenleri beyaz listesiyle tutarlı olsun.
- [ ] **L0-07** Kıyafet fotoğrafı ve kimlik belgesi saklama süresi + otomatik silme job'u (KVKK silme kuyruğu `AKIŞ-07/18`).

---

## P1 — Otomatik eşleştirme çekirdeği (Uber benzeri)

### P1-A — Konum
- [x] **M1-01** Çalışan konum profili: ev/merkez koordinatı + yarıçap (km) + yaşadığı şehir. Typed alanlar (JSON blob değil).
- [x] **M1-02** Vardiya/lokasyon koordinatlarından mesafe hesaplama (haversine veya PostGIS). `Location.latitude/longitude` kullanılsın.
- [x] **M1-03** Shift listesine mesafe filtresi (`FR-SHF-005`); konum izni yoksa uyarı (`07` AKIŞ-02).
- [ ] **M1-04** Bölge/şehir bazlı arz-talep görünümü (hangi bölgede kaç açık vardiya / aktif çalışan).

### Aşama 1 & 2 (job profile + belge) — 2026-12-10 ilerleme
- [x] **A1-01** `MarketplacePosition.jobRoleId` (job definition) + `JobProfileMatcher` (`position/JobProfileMatcher.java`). Null = açık pozisyon; çalışanın profilinde rol yoksa gizli / başvuru ve rezervasyon `JOB_PROFILE_MISMATCH`.
- [x] **A1-02** Vardiya listesi çalışanın job profile'ına göre filtreli (`MarketplaceShiftService.listPublished`). Filtre cache'ten sonra uygulanır (cache kullanıcılar arası ortak; sızıntı olmasın).
- [x] **A1-03** `PositionAccessService.apply` job profile kontrolü yapıyor.
- [x] **A1-04** `PositionRequirement.requirementCode` (sertifika tipi adı için metin anahtarı) + sertifika kontrolü.
- [x] **A1-05** _(2026-12-10 çözüldü: `MarketplacePositionAdminController` — `/hrm/api/admin/positions`)_ **Eski engel:** `MarketplacePosition` oluşturan/düzenleyen admin endpoint'i yok (yalnız testte oluşturuluyor). `jobRoleId` ve gereksinimler şu an elle DB'ye yazılmalı. Admin CRUD gerekli.
- [ ] **A1-06** Dil (`language`) ve eğitim (`education`) / deneyim gereksinimleri: P2-01..04 typed şema bekliyor. Şu an fail-closed (eksik sayılır).
- [x] **A1-07** Aşama 3 (konum/zaman) — 2026-12-10: `ShiftEligibility` (yarıçap + çakışma), listede ve rezervasyonda uygulanır.

### P1-B — Profil uygunluğu
- [~] **M1-05** Müsaitlik (`FreeTimeWindow`) → eşleştirme girdisi olarak bağla.
- [x] **M1-06** Çakışan vardiya kontrolü (aynı çalışanın zaman aralığı çakışmasın).
- [x] **M1-07** Pozisyon uygunluğu (`worker_position_access` Eligible) → eşleştirme ön filtresi.

### P1-C — Puan & sıralama
- [ ] **M1-08** Çalışan puanı formülü (BK-08): yalnızca tamamlanmış vardiya değerlendirmeleri, ağırlıklı ortalama.
- [ ] **M1-09** Güvenilirlik skoru: `onTimeStarts`, `lateStarts`, `noShows`, `jobsCompleted`, `acceptanceRate` birleşimi (ağırlık tablosu config'ten).
- [ ] **M1-10** `priority_penalty` (no-show / geç iptal) uygulaması.
- [ ] **M1-11** İşveren tercihleri: favoriler önce, `top-pros-only` eşiği, `request-approval` akışı.

### P1-D — Eşleştirme motoru
- [x] **M1-12** Eşleştirme servisi: `MatchingService` — girdi: vardiya (konum, zaman, pozisyon, kapasite) + çalışan uygunluğu/puanı/mesafesi; çıktı: sıralı aday listesi + skor kırılımı (açıklanabilirlik için).
- [x] **M1-13** Teklif (offer) durum makinesi: `offered` → `accepted` / `declined` / `expired` (süre sonu). Kapasite dolana kadar sıradaki adaya.
- [~] **M1-14** `auto_matching` davranışını düzelt: "Book" yerine motor çalıştırılsın (şu an `MarketplaceShiftService.java:129` doğrudan `booked`).
- [~] **M1-15** `smart-assign` modu: vardiya yayınlanınca eşleştirme otomatik tetiklensin (event: `shift.published`).
- [~] **M1-16** Eşleştirme sonucu bildirim (teklif, kabul, süre dolumu) — `NotificationPort` üzerinden.
- [ ] **M1-17** Eşleştirme denetim izi: neden seçildi/elendi (`07` şeffaflık ilkesi, PRD §6.3).
- [~] **M1-18** Eşleştirme birim testleri (sınır değerler: mesafe 0 / yarıçap dışı, puan eşiği, kapasite dolu).

---

## P2 — Profil: eğitim, dil, sertifika

- [ ] **P2-01** `Education` için typed şema: kurum, derece, alan, başlangıç/bitiş, belge (`details` JSON kaldır veya doğrula).
- [ ] **P2-02** `ProfileLanguage` için typed şema: dil kodu (ISO 639-1), seviye (CEFR A1–C2 veya sözlü/yazılı ayrımı).
- [ ] **P2-03** `WorkerCertificate` için typed şema: tür (katalog), veren kurum, numara, veriliş, son geçerlilik, belge, durum (`pending|approved|rejected|expired`).
- [ ] **P2-04** Pozisyon gereksinim tipi ekle: `language` (min seviye), `education` (min derece), `experience` (deneyim bandı).
- [ ] **P2-05** Deneyim bandı (Berry): `<1 ay`, `1–6 ay`, `6–12 ay`, `12+ ay` — kayıt ve filtre.
- [ ] **P2-06** Profil formu (`TODO.md` M3-18 `[x]` ama notta "form detayı sonraki" yazıyor): sertifika/eğitim/deneyim gerçek form + API bağlantısı.
- [ ] **P2-07** Berry kayıt sihirbazı: kategori seçimi, posta kodu, tavsiye kaynağı, bildirim izni.
- [ ] **P2-08** Eşleştirme girdisi olarak dil + eğitim + sertifika (P1-D ile bağla).

---

## P3 — Coople / InstaWork fonksiyon boşlukları (işveren + işçi)

Kaynak: `docs/superpowers/specs/2026-11-25-coople-berry-function-map.md` → "yok" işaretliler.

### İşveren ilanı
- [ ] **C3-01** Saatlik ücret ve hesaplanan maliyet formülü (£ özet, PO).
- [ ] **C3-02** Kıyafet (dress code) hazır seti + katalog (`dress_codes` izni var, ekran/katalog yok).
- [ ] **C3-03** Otomatik işe alım: "güvenilen / seçilen" aday havuzu (P1-D ile bağla).
- [ ] **C3-04** Görünürlük: tüm eşleşenler / favoriler / daha önce çalışanlar.
- [ ] **C3-05** İlan sihirbazında zorunlu yetenek çipleri (`WorkerSkillTag`).
- [ ] **C3-06** Yayın sonrası gün çipleri ve doluluk göstergesi.
- [ ] **C3-07** Haftalık takvim şeridi (`/app/shifts` yalnız liste).
- [ ] **C3-08** Aday kartı: puan, ücret, favori sayısı, yol süresi (mesafe, M1-02), yetenek teyit sayıları, dil seviyeleri, iş geçmişi, DBS/SIA (UK) alanları.
- [ ] **C3-09** İşe alımı durdurma nedeni listesi.
- [ ] **C3-10** Hire / Decline kuralı (Coople): decline sonrası aynı ilanda tekrar teklif kuralı.

### İşçi
- [ ] **C3-11** Clock-in / clock-out (check-in ±15 dk var; gerçek GPS doğrulamalı giriş-çıkış yok).
- [ ] **C3-12** Kazanç ekranı (işçi kabuğunda). Şu an finans rolüne bağlı.
- [ ] **C3-13** Kendi takvimi haftalık görünüm.

### İşveren profili
- [ ] **C3-14** İletişim formu (ayrı).
- [ ] **C3-15** Hesap silme için platform ucu (şu an istek gönderilmiyor).
- [ ] **C3-16** "Koşullar" sayfası (işveren + işçi) — bkz. L0-03.

---

## P4 — Altyapı & kalite

- [ ] **I4-01** Flyway migrasyonu: `ddl-auto` yerine versiyonlu şema (HRM + platform). Prod riski.
- [ ] **I4-02** HRM backend test kapsamı: eşleştirme, gereksinim kontrolü, booking, check-in, puan.
- [ ] **I4-03** `TODO.md` ile gerçek durum senkronu: mock/iskelet olan `[x]` maddeleri ayır (ör. M3-18, B1-02 için gerçek entegrasyon).
- [ ] **I4-04** Platform `README.platform.md` içinde HRM/Coople eşleştirme sorumlulukları netleşsin (platform vs HRM sınırı; `TODO.md` katman sözleşmesiyle uyumlu).
- [ ] **I4-05** Demo seed'de eşleştirme senaryosu (konumlu çalışan, sertifikalı çalışan, uygun/uygunsuz örnekler).

---

## Sıra önerisi

1. **L0-01, L0-02, L0-03, L0-04** — yasal/güvenlik (önce, çünkü stub "her zaman geçer" riskli)
2. **P2-01..03** — typed profil şeması (eşleştirmenin veri temeli)
3. **M1-01..02** — konum + mesafe (eşleştirmenin girdisi)
4. **M1-08..09** — puan formülü
5. **M1-12..14** — eşleştirme motoru + `auto_matching` düzeltmesi
6. **M1-13, M1-16** — teklif akışı + bildirim
7. Kalanlar (P3, P4) ihtiyaca göre

---

## Karar kayıtları (2026-12-10)

- **Pazar:** Şimdilik yalnız **ABD**. Yasal kurallar (yaş, çalışma izni, rıza, eyalet bazlı) US için tanımlanır; diğer pazarlar sonra.
- **Teklif süresi ve kademeli gönderim (auto acceptance):**
  1. En uygun 1 aday → 10 dk teklif.
  2. Cevap yoksa 2 aday → 10 dk.
  3. Cevap yoksa 4 aday → 10 dk. Sayı her turda ikiye katlanır (1 → 2 → 4 → 8 …), kapasite dolana veya aday kalmayana kadar.
  4. **İlk kabul eden** işe atanır. Diğer bekleyen adaylara "bu vardiya başkası tarafından alındı" bilgi mesajı gider.
- **Eşleştirme sırası (aşamalı filtre):** Her aşama bir önceki geçildikten sonra çalışır.
  1. **İş tanımı uyumu (job profile):** Çalışanın job profile'ı, ilanın job definition gereksinimlerini karşılıyor mu?
  2. **Gereksinim belgeleri:** Dil, sertifika, doküman gereksinimi varsa kontrol edilir (geçerlilik süresi dahil).
  3. **Konum ve zaman:** Lokasyon mesafesi/yarıçapı ve vardiya zamanı ile çakışma.
  4. **Hiç iş almamış olma:** Hiç işi olmayan çalışan öncelik kriteri olarak değerlendirilir (ayrıntı sonra).
  5. **Rating / güvenilirlik:** Sıralama için son aşama.
  - Yalnız 1–3 geçen adaylar teklif listesine girer; 4 ve 5 sıralama ağırlığıdır (ayrıntılar aşama aşama netleştirilecek).
- **Çalışanın ekranı:** Çalışan yalnız kendi job profile'ına uyan işleri görür. Uygunluk: lokasyon ve zaman kontrolü. Çalışan kendisi **apply** edebilir (manuel akış). Auto acceptance ayrı, teklif tabanlı akış.

### Güncellenen öncelik
- **İlk iş:** Aşama 1 (job profile uyumu) + Aşama 2 (belge/dil/sertifika gereksinimi). Bu, L0-01 (stub kaldırma) ile birleşir.
- Sonra: Aşama 3 (konum/zaman), M1-12..14 (motor + teklif döngüsü), sonra Aşama 4–5.

---

### Durum — 2026-12-10 (ikinci tur)

**Yapıldı (HRM backend, 54 test geçiyor, JDK 21 ile `mvn -o test`):**
- Admin pozisyon ve gereksinim uçları (`/hrm/api/admin/positions`), yetki kaynağı `positions` eklendi.
- Çalışan konum tercihi (`PUT/GET /hrm/api/me/location-preference`): enlem, boylam, yarıçap (km ≤ 500).
- Aşama 3: vardiya listesinde ve rezervasyonda yarıçap ve çakışma kontrolü. Konum tercihi yoksa hiçbir vardiya görünmez (fail closed).
- Teklif döngüsü (`OfferService`): tur başına 1 → 2 → 4 → 8 kişi, teklif süresi 10 dk. Tur, bekleyen teklif kalmayınca ve kontenjan açıkken ilerler. İlk kabul eden kazanır, diğer teklifler `lost` olur ve bildirim gider. Zamanlayıcı 30 sn'de bir süresi dolanları işaretler ve auto-matching vardiyalarını ilerletir.
- Aday sıralaması: iş tamamlamamış olanlar önce, sonra puan (yüksek), sonra mesafe (yakın). İlk öncelik bir varsayım; onaylanmalı.
- Teklif uçları: `GET /hrm/api/me/offers`, `POST /hrm/api/offers/{id}/accept|decline`.

**Açık kararlar ve sınırlar:**
- Manuel "Book" hâlâ `auto_matching` vardiyasında doğrudan `booked` yapıyor; döngüyü atlıyor. Kaldırılsın mı?
- `smart-assign` modu döngüyü tetiklemiyor; yalnızca `auto_matching` tetikleniyor.
- Shift `locationId` değerinin `Location.id` ile eşleştiği varsayılıyor; gerçek veriyle doğrulanmalı.
- Veritabanı, Kafka ve kilit davranışı gerçek ortamda henüz çalıştırılmadı; yalnızca birim testler var.
- Zamanlayıcı her turda tüm yayındaki auto-matching vardiyalarını için aday sorgusu çalıştırır; vardiya sayısı artınca optimizasyon gerekir.
- Eşik aşamaları (dil, eğitim, deneyim, onboarding, verification) hâlâ P2 / L0 kalemlerinde.

> Açık konular (ayrıntı sonra): hiç iş almamış önceliğinin ağırlığı; puan formülü; US eyalet bazlı yasal kurallar (yaş, çalışma izni).


## Mimari — UI/mobil yalnızca kendi backend'ini çağırsın (2026-12-13)

> Kural: Hiçbir UI veya mobil uygulama kendi backend'i dışında bir URL çağırmaz. Core/platform gerekiyorsa uygulama backend'i `CorePlatformProxy` ve `CoreIdentityProxyController` (platform-core) üzerinden çağırır.

- [x] **ARCH-01** CRM ve PMS auth: `/crm/api/auth/**`, `/pms/api/auth/**` (login, register, refresh, me, logout, şifre akışları). _2026-12-13:_ CRM/PMS UI, CRM mobil ve HRM mobil refresh bu yapıya geçti. Backend'ler derleniyor; uçtan uca test bekliyor.
- [x] **ARCH-02** OAuth başlatma. _2026-12-13:_ HRM UI ve mobil `GET /hrm/api/auth/oauth/{provider}/start` açıyor; `HrmOauthController` core'dan provider URL'ini sunucu-tarafı alıp tarayıcıyı oraya yönlendiriyor. HRM Vite `/core` proxy'si kaldırıldı. **Kalan (ayrı karar):** provider callback'i hâlâ core'da (redirect URI core'a kayıtlı). Callback'i de HRM'e taşımak için core'un redirect URI ayarı değişmeli.
- [x] **ARCH-02b** Booking ve Comm backend'lerine `/booking/api/auth`, `/comm/api/auth` (`CoreIdentityProxyController`) eklendi. Booking/Comm UI'larında henüz login yok; hazır pattern olarak duruyor.
- [ ] **ARCH-03** Uçtan uca test: CRM ve PMS backend'lerini yeniden başlatıp `/crm/api/auth/login`, `/pms/api/auth/login`, `/me` ve hatalı giriş (401) yanıtlarını doğrula. `CorePlatformProxy` için birim testi yaz (MockRestServiceServer ile).
- [x] **ARCH-04** Vault UI'da core çağrısı yok (doğrulandı). Vault backend'ine `/vault/api/auth` (`VaultAuthController`, `CoreIdentityProxyController`) eklendi. _2026-12-13_
- [ ] **ARCH-05** `durationMs` ve `statusCode`: `ApiResponse` dönmeyen ~37 endpoint (ham DTO, `ResponseEntity<Void>`, byte[] indirme, Spring Security 401/403) kapsam dışı. Karar: dönüş şekli değişmeden kalsın mı, yoksa zarfa mı alınsın?
- [ ] **ARCH-06** `ApiResponseTimingTest` ve yeni `core/config` dosyaları commit edilmedi; commit öncesi gözden geçir.
