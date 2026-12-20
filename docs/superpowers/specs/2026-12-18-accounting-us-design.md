# ayanlab-accounting (US, v1) — Tasarım

Tarih: 2026-12-18
Durum: **Onaylandı (2026-12-18)** — uygulama başladı.

**Onaylanan kararlar:** Spring Boot en son kararlı sürüm (4.2.1, Maven Central); klasör adları `ayanlab-accounting-backend`, `ayanlab-accounting-ui`, `ayanlab-accounting-mobile` (parent: `ayanlab-accounting/`); diğer kararlar ajan tarafından alındı (bkz. `ayanlab-accounting/TODO.md`).

## Amaç (intent)

Küçük işletmeler (freelancer, tek kişilik işletme, 1–10 çalışanlı ekipler) için ABD pazarına yönelik, **sade ve hızlı kullanılan** bir muhasebe/fatura uygulaması. Temel işi şudur: müşteriye fatura kesmek, ödemeyi kaydetmek, doğru eyalet vergisini hesaplamak ve dönem sonunda vergi raporunu çıkarmak.

Bu ürün **özgün bir tasarımdır**. Parasut'un (ya da başka bir ürünün) arayüzü, metni, markası veya kodu kullanılmayacak. Yalnızca genel iş akışı (fatura → tahsilat → rapor) ortaktır.

## Hedefler (goals)

- Müşteri, ürün/hizmet ve fatura yönetimi (taslak → gönderildi → ödendi).
- Ödeme kaydı (kısmi ödeme dahil), USD.
- **Eyalet bazlı vergi hesabı**: eyalet satış vergisi (state sales tax) + yerel vergi (county/city) ayrı ayrı hesaplanır. Hangi vergilerin uygulanacağı işletmenin "nexus" eyaletine ve müşterinin teslimat adresine göre belirlenir.
- Vergi oranlarının **veri olarak** tutulması (kodda sabit değil). Yeni eyalet veya oran değişikliği için kod değişikliği gerekmemeli.
- Vergi muafiyeti (exemption) kaydı: müşteri bazında muafiyet sertifikası numarası.
- Dönemsel vergi raporu (eyalete göre toplam satış, vergiye tabi satış, toplanan vergi). CSV dışa aktarma.
- Mobil: fatura görüntüleme, hızlı fatura oluşturma, ödeme kaydı.

## Hedef olmayanlar (non-goals, v1)

- Bordro (payroll) ve çalışan vergileri.
- Banka hesabı entegrasyonu / otomatik işlem çekme.
- Tam çift taraflı muhasebe (general ledger, yevmiye kayıtları). v1 fatura ve tahsilat odaklıdır.
- 1099 formu üretimi ve eyalet vergi beyannamesinin doğrudan **e-file** ile gönderimi.
- Çoklu para birimi.
- Çok kiracılı (multi-tenant) kurumsal yetkilendirme. v1'de her işletme kendi verisini görür.

## Karşı-hedefler (anti-goals)

- Mevcut bir ürünün tasarımını, metnini, logosunu veya kodunu kopyalamak.
- Vergi oranlarını doğrulanmadan "doğru" diye sunmak. Her oran kaynağı (eyalet vergi dairesi) ve son güncelleme tarihi ile saklanır.

## Kısıtlar (constraints)

- Mevcut repo konvansiyonlarına uyulacak: Java 21, Spring Boot 3.3.x, PostgreSQL, React 19 + TypeScript + Vite (UI), Flutter (mobil).
- Kimlik doğrulama mevcut **ayanlab-platform** (auth/core) üzerinden yapılacak. Kendi auth'u yazılmayacak. (Entegrasyon şekli plan aşamasında doğrulanacak.)
- Vergi oranları eyalet vergi dairelerinden doğrulanmadan üretimde kullanılmayacak. Seed verisi **örnek/doğrulanacak** olarak işaretlenir.

## Yaklaşımlar (approaches)

**A. Mevcut stack ile ayrı modül (önerilen).** `ayanlab-accounting` altında `core` (Spring Boot), `ui` (React/Vite), `mobile` (Flutter). Repo'daki CRM ve PMS ile aynı kalıp. Artısı: tutarlılık, mevcut deploy ve auth. Eksisi: vergi bilgisini kendimiz bakımlamamız gerekir.

**B. Harici vergi API'si (Avalara, TaxJar vb.) + kendi fatura katmanı.** Vergi hesabını ve oranları dış servis yapar. Artısı: doğruluk ve bakım yükü düşük. Eksisi: aylık maliyet, dış bağımlılık ve v1 için gereğinden büyük. **v2'de** vergi motorunu bu servisle değiştirmek mümkün olacak şekilde arayüz soyutlanır.

**C. Hazır muhasebe API'si üzerinde ince bir UI (QuickBooks/Xero).** En hızlı başlangıç, ama ürünün çekirdeği başkasının platformunda olur ve özgün bir ürün ortaya çıkmaz.

**Öneri: A**, vergi motoru arayüzünü B'ye açık tutarak (ileride dış servis takılabilsin).

## Tasarım

### Modül yapısı

```
ayanlab-accounting/
  ayanlab-accounting-backend/   Spring Boot 4.2.1 + Java 21 + JPA + Flyway + Postgres (domain, API, vergi motoru)
  ayanlab-accounting-ui/        React 19 + TypeScript + Vite (web yönetim paneli)
  ayanlab-accounting-mobile/    Flutter (hızlı fatura, fatura listesi, ödeme kaydı)
  TODO.md
```

### Domain (core)

- `Business`: işletme; `nexusStates` (vergi yükümlülüğü olan eyaletler), varsayılan para birimi USD, saat dilimi.
- `Customer`: ad, e-posta, faturalama ve teslimat adresi (eyalet, county, city, zip), `taxExemptionCertificateNo` (opsiyonel).
- `Product`: ad, birim fiyat, `taxable` (vergiye tabi mi), `taxCategory` (ör. genel mal, hizmet — eyalete göre değişebilir).
- `Invoice` + `InvoiceLine`: durum (DRAFT, SENT, PARTIALLY_PAID, PAID, VOID), tarihler, ara toplam, vergi kırılımı, toplam.
- `Payment`: fatura başına, tutar, tarih, yöntem.
- `TaxJurisdiction`: eyalet / county / city hiyerarşisi, kod (ör. eyalet posta kodu).
- `TaxRate`: jurisdiction, oran, geçerlilik başlangıcı/bitişi, **kaynak URL**, son doğrulama tarihi.
- `TaxRule`: eyalete özgü kurallar (ör. hangi ürün kategorisi vergiye tabi, gıda muafiyeti, ürün bazlı istisna). Veri olarak tutulur, kod dalları olarak değil.

### Vergi motoru

- Arayüz: `TaxCalculator.calculate(invoice, shipTo, nexus) -> TaxBreakdown`.
- v1 implementasyonu: **kaynak-hedef kuralı (destination-based)** — çoğu eyalette satış vergisi teslimat adresine göre. Bazı eyaletlerde farklı davranış olabilir; bu, eyalete özgü `TaxRule` ile ifade edilir.
- Vergi kırılımı: eyalet oranı + county oranı + city oranı ayrı satırlar halinde saklanır.
- Eyaletin nexus listesinde değilse vergi hesaplanmaz (fatura uyarısı verir).
- Yuvarlama: satır bazında, sent cinsinden (`BigDecimal`, HALF_UP).
- Muafiyet: müşteride sertifika varsa vergi 0, ama sertifika kaydı zorunlu.

### Veri ve seed

- Postgres şema: `accounting`.
- Seed: birkaç eyalet (örn. CA, NY, TX, FL, WA) **örnek oranlar** olarak, her kayıtta `verified=false` ile. Gerçek oranlar eyalet vergi dairesi kaynağından doğrulanınca `verified=true` olur.
- Migration aracı: Flyway (repo'da zaten kullanılıyorsa onu, değilse Flyway).

### API (core)

- REST, `/api/accounting/...` altında. Örnekler: `/customers`, `/products`, `/invoices`, `/invoices/{id}/payments`, `/tax/estimate`, `/reports/sales-tax?period=`.
- Auth: platform'dan gelen token; işletme (business) bağlamı istek başlığı veya token claim'i ile.
- OpenAPI: repo'daki `springdoc` kalıbı.

### UI

- Sade bir yönetim paneli: Gösterge (bu ay ödenmeyen, vergi özeti), Müşteriler, Ürünler, Faturalar, Raporlar, Ayarlar (nexus eyaletleri, işletme bilgileri).
- Özgün tasarım; repo'daki mevcut UI bileşenleri ve tema varsa yeniden kullanılacak.

### Mobil (Flutter)

- v1: giriş, fatura listesi, fatura detayı, hızlı fatura (müşteri + kalemler + otomatik vergi), ödeme kaydı.
- Rapor ekranı v1'de yok; web'de.

## Yapılmayacaklar ve açık konular

- **Doğrulanmamış vergi oranları** üretimde kullanılmaz. Bu bir yasal uyum konusudur; üretime geçmeden önce bir muhasebeci/vergi uzmanı ile gözden geçirilmeli.
- ABD'de eyalet kuralları sık değişir. Oran güncelleme süreci (manuel veya dış kaynak) v2 kararıdır.
- Hangi eyaletlerle başlanacağı kullanıcı kararıdır. Önerilen başlangıç: **işletmenin bulunduğu eyalet + en çok satış yapılan 2–3 eyalet**.

## Adım planı (onaydan sonra)

1. `ayanlab-accounting/` iskeleti: `core`, `ui`, `mobile` (sadece yapı, çalışır boş uygulamalar).
2. `core`: domain + Flyway şeması + jurisdiction/tax-rate seed (örnek eyaletler).
3. `core`: `TaxCalculator` + birim testleri (eyalet, county, city, muafiyet, yuvarlama).
4. `core`: Customer / Product / Invoice / Payment API'leri.
5. `ui`: müşteri, ürün, fatura ekranları.
6. `mobile`: fatura listesi + hızlı fatura + ödeme.
7. Rapor (`sales-tax`) ve CSV çıktısı.
8. Platform auth entegrasyonu.

## Onay

Bu tasarım onaylandıktan sonra `superpowers:writing-plans` ile uygulama planı yazılacak ve iskelet kurulacak.
