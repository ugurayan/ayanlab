# CRM Mobil — CRM ekranları tasarımı

Tarih: 2026-12-11
Kapsam: `ayanlab-crm/ayanlab-crm-mobile` (Flutter)
Durum: **Taslak — onay bekliyor**

---

## 1. Neden

Mobil uygulama bugün HRM şablonundan kopyalanmış (Vardiyalar, İş bul, İşim, Mesajlar, Profil). CRM ile hiçbir ilgisi yok. Amaç: uygulamayı gerçek bir satış ve müşteri ilişkileri (CRM) uygulamasına çevirmek — ürün, fırsat, satış, satın alma, müşteri, tedarikçi, organizasyon ve teklif ekranları düzgün çalışsın; ardından Teamgram tarzı haber akışı ve kurum içi mesajlaşma eklensin.

## 2. Mevcut durum (doğrulandı)

- `lib/main.dart` ve `lib/features/` → HRM şablonu. Çalışan uygulama bunu gösteriyor.
- `lib/app/` → CRM kodu, ama **git'e eklenmemiş** (untracked):
  - `models/models.dart`: Company, Contact, Opportunity, Quote, SalesOrder, Product, Member, Department, AccessProfile, TagItem.
  - `api/api_client.dart`, `data/crm_repo.dart`: CRM endpoint'lerini çağıran repo.
  - `nav/modules.dart`: modül menüsü. Referans verdiği 13 ekran dosyası **yok** (`features/companies`, `contacts`, `quotes`, `orders`, `opportunities`, `products`, `tags`, `admin/*`, `access`, `settings`, `generic/module_list_page`).
- Backend (`ayanlab-crm-backend`, `:8106`, `/crm/api`) hazır:
  - Müşteri/tedarikçi kaydı: `companies`, `contacts`
  - Fırsat: `opportunities` (+ `stages`, `stage` patch)
  - Teklif: `quotes` (+ `status`, `quotes/{id}/order`)
  - Satış/satın alma: `orders` (`direction` = `CUSTOMER` | `SUPPLIER`)
  - Ürün: `products`
  - Organizasyon: `members`, `departments`, `access-profiles`, `members/me`
  - Akış: `feed` (+ `comments`, `like`)
  - Diğer: `leads`, `activities`, `tickets`, `contracts`, `forms`, `goals`, `tags`, `reports/*`, `dashboard`

## 3. Entity eşlemesi

| İstenen | Mevcut karşılık | Karar |
|---|---|---|
| **Customer** | `companies` (direction yok) + `contacts` | Şirket ve kişi listesi; "Müşteri" sekmesi şirketleri gösterir. |
| **Vendor** | Backend'de yok | **Eklenecek:** `crm_company.role` alanı (`CUSTOMER` / `VENDOR` / `BOTH`, varsayılan `CUSTOMER`). Mobil, Vendor sekmesinde `VENDOR` ve `BOTH` kayıtlarını gösterir. |
| **Sale** | `orders` direction=`CUSTOMER` | Satış siparişleri listesi (müşteri siparişleri). |
| **Purchase** | `orders` direction=`SUPPLIER` | Satın alma siparişleri listesi. Aynı ekran, filtre farklı. |
| **Offer** (teklif) | `quotes` | "Teklif" ekranı. Kullanıcının dediği "Offer vs" bu entity. Satır ekleme, indirim, durum, siparişe dönüştürme. |
| **Product** | `products` | Liste, arama, detay, fiyat/vergi. |
| **Opportunity** | `opportunities` | Liste + aşama değişimi (pipeline görünümü). |
| **Organization** | `members`, `departments`, platform org adı | Organizasyon ekranı: org adı, departmanlar, üyeler (salt okunur; düzenleme yönetici yetkisi ile). |
| **Feed** (Teamgram haber akışı) | `feed` + `comments`/`like` | Faz 2. |
| **Message** (kurum içi) | Backend'de yok | Faz 3; yeni entity gerekir (`crm_message` / thread). |

Mobilde "Müşteri" ve "Tedarikçi" tek şirket modelini paylaşır; liste filtresi `role` ile yapılır.

## 4. Hedefler (goals)

- Mobil, HRM ekranlarını tamamen kaldırır; alt gezinme CRM modüllerine göre olur.
- Her entity için: liste (arama, filtre), detay, oluşturma/düzenleme formu, silme (yetkiye göre).
- Gerçek CRM API'si (`CRM_API_BASE`) kullanılır; mock veri kullanılmaz.
- Çevre: `CRM_API_BASE` ile backend adresi; varsayılan yerel `http://localhost:8106` (CRM endpoint'leri) + `:8102` (giriş, platform).
- Yetki: `authorization/context` ve `access-profiles/modules` ile görünür modüller belirlenir (backend'in verdiği modül listesi).

## 5. Hedef dışı (non-goals)

- Tablet/masaüstü özel düzeni (önce telefon).
- Dosya yükleme (ek) — Faz 1 dışı.
- Form tasarımcısı (`forms`) ve raporların grafikleri — Faz 1 dışı; liste/detay yeterli.
- Lead/aktivite/destek/sözleşme/hedef ekranları Faz 1'de **yok**. Menü bunları gizler; ilerleyen fazda eklenir.
- Çok dilli çeviri (Faz 1 İngilizce + Türkçe UI metinleri gerekmez; mevcut arb dosyalarına dokunulmaz).

## 6. Başarısızlık tanımı (anti-goals)

- Ekranlar çalışıyor ama mock veri ile → başarısız.
- HRM ekranlarından biri hâlâ görünüyorsa → başarısız.
- Backend'e yazma işlemi sessizce başarısız olup kullanıcıya hata göstermezse → başarısız.

## 7. Kısıtlar

- Flutter SDK: `/Users/ugurayan/flutter/bin/flutter`. `flutter analyze` temiz olmalı.
- Backend ve platform yerelde çalışır olmalı (`.env.remote` ile VPS Postgres). Memory kuralı: platform `PLATFORM_DDL_AUTO=update` kalmalı, `create-drop` kullanılmamalı.
- Backend'e yapılan değişiklik (Vendor için `role` alanı) şema değişikliği ister; mevcut `crm.*` tablosuna `ALTER` gerekir (demo seeder her açılışta yeniden yüklediği için kolay).
- `lib/app/` git'te yok; ilk adımda izlenir hale getirilmesi gerekir (commit yalnızca istenirse).

## 8. Yaklaşımlar

1. **Seçilen — `lib/app/` üzerine kur:** Mevcut model ve repo'yu kullan, eksik 13 ekranı yaz, HRM dosyalarını kaldır. Gerçek API. Trade-off: önce backend ayakta olmalı; eksik ekranları yazmak zaman alır.
2. Mock veriyle ekranları önce bitir, API'yi sonra bağla. Hızlı görsel sonuç, ama repo ve modeller işe yaramaz, iki kez iş.
3. Sıfırdan yeni bir mimari (ör. Riverpod + Dio + Freezed). Temiz ama `lib/app/` emeği çöpe gider ve kapsam büyür.

Seçim: **1**. Kullanıcı onayladı.

## 9. Faz planı

**Faz 1 — CRM ekranları (bu doküman)**

1. Temizlik: HRM ekranlarını (`lib/features/` içindeki Vardiyalar, İş bul, İşim, Mesajlar, Profil) kaldır; `lib/app/` git'e ekle.
2. Ortak katman: `ApiClient` başlıkları (Authorization, X-App-Id, X-Profile-Id, X-Org-Id, X-Client-Token, X-Client-Refresh-Token, X-Client-Type, X-Client-Language, X-Correlation-Id) — kayıp başlık 403 üretir (CRM-DONE.md).
3. Giriş: platform `/core/api/login` (appKey=`crm`), token saklama, refresh.
4. Gezinme: `appModules` (mevcut modül listesi) + alt sekmeler: Home, Sales, Customers, Vendors, Products, Organization.
5. Ekranlar (her biri liste + detay + form):
   - Customers (şirket + kişi)
   - Vendors (şirket, `role` ∈ {VENDOR, BOTH})
   - Products
   - Opportunities (liste + aşama)
   - Offers (quotes; satır, indirim, durum, siparişe dönüştür)
   - Sales (orders, direction=CUSTOMER)
   - Purchases (orders, direction=SUPPLIER)
   - Organization (salt okunur)
6. Backend: `crm_company.role` alanı + DTO + demo seed güncellemesi.
7. Doğrulama: `flutter analyze`; iOS simülatörde her ekranı aç, backend yanıtlarını kontrol et.

**Faz 2 — Teamgram haber akışı:** `feed` listesi, gönderi oluşturma, yorum, beğeni. Backend hazır.

**Faz 3 — Kurum içi mesajlar:** Backend entity + API (yeni), sonra mobil ekran. Ayrı tasarım gerekir.

## 10. Açık kalan küçük kararlar (benim seçimlerim)

- Vendor için `role` alanı: şirketin rolü tek alan olarak tutulur (ayrı tablo değil). Bir şirket hem müşteri hem tedarikçi olabilir → `BOTH`.
- Organization ekranı yalnızca okuma. Yönetim (kullanıcı ekleme, departman) web UI'da kalır.
- Ürün, fırsat ve teklif formları mevcut backend DTO'larını birebir kullanır; yeni alan eklenmez.
- Dil: Faz 1 metinleri İngilizce (backend ve demo veri İngilizce, US öncelikli).
