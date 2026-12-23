# Organizasyon kayıt ve onay akışı (Org onboarding)

Durum: **Faz 1–3 ve yönetici onayları kodlandı, platform yeniden başlatılmadığı için canlı doğrulanmadı.** Backend: veri modeli, geçişler, servis, kullanıcı ve yönetici uç noktaları, erişim kapısı (`AuthorizationResolverService`), mevcut kayıtların geri doldurulması (`OrganizationOnboardingBackfill`), app admin hesabı (`app.admin@platform.test`, rol ADMIN). Belgeler mevcut `CloudFile` altyapısıyla (`entityType=ORGANIZATION_DOCUMENT`) tutulur; onay `CloudFile.isApproved` ile yapılır. Accounting UI: onboarding ekranı (`Onboarding.tsx`). Platform UI: onay kuyruğu (`/approvals/onboarding`). Eksik: Yetkiler (read/edit matrisi) ekranı, mobil ekranlar, bildirimler. Katılım isteği ayrı tablo değil, `OrganizationMembership` satırının `REQUESTED` durumudur.

## 1. Akış

1. **Kişisel kayıt.** Kişi kendi bilgileriyle üye olur (ad, soyad, e-posta, telefon, şifre). Mevcut `POST /core/api/register` bunu zaten yapar. Bu aşamada kişi `PERSONAL` kiracılıkta bir profille girer, ama hiçbir iş ekranına erişemez.
2. **Organizasyon adımı.** İki yol:
   - **Yeni organizasyon:** şirket bilgilerini girer (ad, vergi no / EIN, adres, tür). Kayıt `PENDING` durumunda oluşur ve kişi bu organizasyonun **kurucu adayı** olur.
   - **Mevcut organizasyonu bul ve katılım iste:** isim/vergi no ile arama yapar, bulduğu organizasyona `JoinRequest` gönderir. Durum `REQUESTED`.
3. **Onay.**
   - Organizasyon onayı: platform yöneticisi (`SUPER_ADMIN`) yeni organizasyonu onaylar veya reddeder.
   - Katılım onayı: o organizasyonun `ORGANIZATION_ADMINISTRATOR`'ı talebi kabul eder veya reddeder.
4. **Belge onayı.** Organizasyon türüne göre gerekli belgeler listelenir (örn. EIN belgesi, işletme ruhsatı, vergi levhası, kimlik). Kullanıcı belgeyi yükler; `SUPER_ADMIN` veya uygulama yöneticisi onaylar, reddeder veya ek belge ister.
5. **Erişim.** Organizasyon onaylanınca üyelere varsayılan rol ve izinler atanır. Üye, **Kullanıcı Yönetimi (Users) hariç** tüm ekranlara erişir. Erişim izinleri org yöneticisi tarafından ayrı bir **Yetki** ekranından okuma/düzenleme olarak değiştirilir.

Erişim kuralı tek cümlede: **organizasyon `ACTIVE` ve kişinin üyeliği `ACTIVE` değilse hiçbir iş ekranı açılmaz.**

## 2. Durum makineleri

**Organizasyon (`OrganizationVerification`)**

```
DRAFT → SUBMITTED → IN_REVIEW → APPROVED (ACTIVE)
                        │  ↘ NEEDS_DOCUMENTS → SUBMITTED
                        └→ REJECTED
```

**Üyelik (`OrganizationMembership`)**

```
REQUESTED → ACTIVE      (org admin kabul)
REQUESTED → REJECTED    (org admin red)
ACTIVE → SUSPENDED      (org admin)
```

**Belge (`OrganizationDocument`)**

```
MISSING → UPLOADED → APPROVED
                  ↘ REJECTED → (yeniden yükleme) UPLOADED
```

Kural: her geçiş bir `actor` ve `reason` ile loglanır (`OrganizationVerificationEvent`), böylece kim neyi neden onayladı izlenebilir.

## 3. Veri modeli (platform, şema `core`)

Mevcut tabloları değiştirmeden eklenecek yeni tablolar (ddl `update`, `create-drop` **kesinlikle yok** — paylaşılan uzak DB):

| Tablo | Amaç |
|---|---|
| `OrganizationVerification` | org başına doğrulama durumu, gönderen, onaylayan, not |
| `OrganizationMembership` | kullanıcı ↔ organizasyon, durum, istenme/kabul tarihleri (mevcut `OrganizationUser` bunun yerine geçmez; önce sadece durum eklenir, sonra taşınır) |
| `OrganizationJoinRequest` | katılım talebi: istek sahibi, hedef org, mesaj |
| `DocumentRequirement` | organizasyon türü × belge tipi (`ID_CARD`, `CONTRACT`, … mevcut `DocumentTypeEnum` + yeni `EIN_LETTER`, `BUSINESS_LICENSE`, `TAX_CERTIFICATE`) |
| `OrganizationDocument` | yüklenen dosya (mevcut `CloudFile` altyapısı üzerinden, presign+complete), durum, reddetme nedeni |
| `OrganizationVerificationEvent` | denetim kaydı |

Not: `EIN` alanı zaten `Customer`/`Supplier` tarafında maskeleniyor; org için de aynı kural uygulanır (son 4 hane gösterilir).

## 4. API (platform `core`)

- `POST /core/api/organizations/onboarding` — yeni org taslağı + gönderim
- `GET  /core/api/organizations/search?q=` — onaylı org arama (sadece ad/kod, adres yok)
- `POST /core/api/organizations/{id}/join-requests` — katılım isteği
- `GET  /core/api/organizations/{id}/join-requests` — org admin listesi
- `PUT  /core/api/organizations/{id}/join-requests/{reqId}` — kabul / red
- `GET  /core/api/organizations/{id}/documents/requirements`
- `POST /core/api/organizations/{id}/documents` — presign (mevcut `CloudFile` akışı)
- `PUT  /core/api/organizations/{id}/documents/{docId}/review` — `SUPER_ADMIN` veya uygulama yöneticisi: approve / reject / request-more
- `PUT  /core/api/organizations/{id}/verification` — `SUPER_ADMIN`: approve / reject
- `GET  /core/api/me/access` — kullanıcının aktif org, rol ve izinleri (UI menüsünü buna göre çizer)

Yetkiler: `SUPER_ADMIN` her şeyi görür. `ORGANIZATION_ADMINISTRATOR` yalnızca kendi organizasyonunun üyelerini ve izinlerini yönetir. Normal üye kendi belgelerini yükler ve durumunu görür.

## 5. Yetki modeli

- Mevcut `accounting.json` kataloğu korunur (`accounting:<kaynak>:<işlem>`).
- Yeni varsayılan rol `MEMBER`: tüm accounting kaynaklarında `read`, `users` hariç. Org yöneticisi bunu kaynak bazında `read` / `edit` olarak değiştirir.
- "Kullanıcı yönetimi" kaynağı (`users`) `MEMBER`'da yoktur ve bu bir kilittir: org admin dahil, bu kaynağa erişim yalnızca `ORGANIZATION_ADMINISTRATOR` ve `SUPER_ADMIN`'dadır.

## 6. Ekranlar

**Accounting web UI**
- Kayıt sonrası sihirbaz: 1) kişisel bilgiler (mevcut) → 2) organizasyon seç / oluştur → 3) belgeler → 4) bekleme ekranı (durum canlı)
- Bekleme ekranında sadece "durum", "eksik belgeler" ve "çıkış" görünür; menü yoktur
- Org admin: Üyeler (katılım istekleri dahil), Yetkiler (kaynak × read/edit matrisi)
- Belge kartı: her belgenin durumu, yükleme, red nedeni

**Platform UI (yönetici)**
- Onay kuyruğu: bekleyen organizasyonlar, belgeler, katılım istekleri
- Organizasyon detayı: belgeler, karar, geçmiş

**Mobil**
- Aynı sihirbaz ve bekleme ekranı (`lib/screens/onboarding/`), aynı API'ler
- Bekleme ekranında durum değişince push bildirimi (FCM altyapısı mevcut)

## 7. Fazlar

1. **Faz 1 — backend veri modeli ve durum makineleri.** Yeni tablolar, enum'lar, servisler, `GET /me/access`, birim testleri (H2). Mevcut giriş/kayıt bozulmaz.
2. **Faz 2 — kayıt sihirbazı ve katılım.** Org oluşturma, arama, join request, org admin kararı.
3. **Faz 3 — belgeler.** Gereksinim tanımları, yükleme (CloudFile), inceleme.
4. **Faz 4 — erişim kapısı ve yetki matrisi.** Bekleme ekranı, menü kapısı, Users hariç varsayılan, Yetkiler ekranı.
5. **Faz 5 — platform onay kuyruğu, mobil ekranlar, bildirimler.**

Her faz kendi başına çalışır durumda bırakılır; faz 4'e kadar mevcut kullanıcılar erişimini kaybetmez (geriye dönük: mevcut org üyeleri `ACTIVE` olarak migrate edilir).

## 8. Açık kararlar (varsayılan ile ilerlenecek)

- Belge gereksinimleri org türüne göre değişir; ilk sürümde tek liste (ABD: EIN belgesi + işletme ruhsatı + kimlik) ile başlanır.
- Katılım isteği kabul edilince rol `MEMBER` olur; org admin sonradan yükseltir.
- Mevcut `OrganizationUser` tablosu bu fazda silinmez; `OrganizationMembership` yanına eklenir ve veri taşınınca eski tablo kaldırılır.
