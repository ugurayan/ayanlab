# ayanlab-accounting — TODO (ABD, v1 → genişleme)

> Tarih: 2026-12-18 (son güncelleme 2026-12-20) · Tasarım: `docs/superpowers/specs/2026-12-18-accounting-us-design.md`
> Kural: Bitince `- [x]` + kısa not. Önce P0, sonra P1.
> Parasut'un *iş akışları* (fatura → tahsilat → rapor) referans alındı; arayüz, metin, marka ve kod kopyalanmadı.
> ⚠️ = vergi/yasal bilgi; üretime geçmeden önce uzman doğrulaması gerekir.

---

## 2026-12-20 (2) — Kapsam genişletme: tedarikçi, çalışan, gider, kasa, stok sayımı (US standardı)

> Kaynak: `/Users/ugurayan/Desktop/Projects/Accounting` ekran görüntüleri. Yapılacaklar sırayla işaretlenecek.
> Amerika standartları: TC kimlik → SSN (maskeli), IBAN → routing + account number, KDV → sales/use tax, TL → USD.

### Plan

> Kalanlar: mobilde depo, transfer ve irsaliye için ekran yok (yalnızca API metodları ve model ayrıştırma testleri). Demo verisine tedarikçi, gider ve çek eklenmedi.

- [x] 1. Menü: gruplar (Satışlar, Giderler, Nakit, Stok), daha az boşluk, modern kompakt sidebar (2026-12-20)
- [x] 2. Tedarikçiler (supplier): CRUD, EIN/SSN, adres, bank routing/account, yetkili kişiler, fiyat listesi, para birimi (2026-12-20)
- [x] 3. Çalışanlar (employee): CRUD, e-posta, SSN (son 4 gösterilir), bank routing/account, kategori (2026-12-20)
- [x] 4. Giderler (expense / bill): liste, yeni/düzenle, tedarikçi veya çalışan, kategori, tutar + sales tax, vade, ödeme durumu (Ödenecek / Ödendi / Çalışan cebinden ödedi), ödeme kaydı (kasa hesabından) (2026-12-20)
- [x] 5. Kasa ve bankalar: nakit giriş/çıkış hareketi (manuel), bakiye = açılış + tahsilat − ödeme ± hareket (2026-12-20)
- [x] 6. Çekler: alınan/verilen çek kaydı, vade, durum (beklemede / tahsil edildi / karşılıksız), tahsilde kasaya yazılır (2026-12-20)
- [x] 7. Raporlar: Giderler raporu (kategori), Ödemeler raporu (yöntem), Kasa/banka raporu (giriş/çıkış/net), Nakit akışı raporu (12 hafta / 12 ay tahmini), mevcut KDV raporu menüye taşınır (2026-12-20)
- [x] 8. Stok güncelleme (sayım): ürün × depo ızgarası, sayılan miktar kaydı → ADJUSTMENT hareketi (2026-12-20)
- [x] 9. Ürün detayı: Stok geçmişi, Fiyat geçmişi (yeni tablo), Satışlar (fatura satırları), Alışlar (gelen irsaliye) (2026-12-20)
- [x] 10. Yetki kataloğu: suppliers, employees, expenses, checks, stock_counts kaynakları ve rol grantleri (2026-12-20)
- [x] 11. Backend testleri (yeni uçlar, yetkiler, nakit etkisi, rapor toplamları) (2026-12-20)
- [x] 12. Web UI: yeni sayfalar, ortak bileşenler, i18n paketleri (2026-12-20)
- [x] 13. Mobil: tedarikçi, çalışan, gider (liste/yeni/öde), çek, kasa-banka ve nakit akışı raporu ekranları; stok sayımı API'si (2026-12-20)
- [x] 14. Uçtan uca kontrol: backend testleri, `tsc`, UI build, `flutter analyze` ve `flutter test` (2026-12-20)

### Kapsam dışı (not)

- E-Ticaret menüsü (ekran görüntüsünde yok, bu sürümde yok)
- Gider fişi görseli yükleme (dosya depolama altyapısı yok; alan UI'da pasif)
- Asistan (BETA) menü öğesi

## 2026-12-20 — Teklif, müşteri, depo ve transfer

> Kapsam: teklif ekranı (çoklu dil/para birimi, müşteri arama, yeni müşteri paneli), depo kartı ve adres araması, depolar arası transfer onay akışı.
> Yapılmadıysa `- [ ]`, bittiyse `- [x]` ve tarih.

### Tamamlanan

- [x] Teklif ekranı: çoklu dil (25 dil paketi), çoklu para birimi (USD ana para, kur girişi), vade seçenekleri (2026-12-20)
- [x] Müşteri arama: 3 harften itibaren ad, şirket ve vergi no ile arama; bulunamazsa sağdan yeni müşteri paneli (Kişi / Şirket) (2026-12-20)
- [x] Müşteri, teklif: backend (V7 migration, Currencies, QuoteService), UI, mobil (Flutter) (2026-12-20)
- [x] Platform: `GET /core/api/places/autocomplete` (en fazla 5 öneri) ve `GET /core/api/places/details` (adres parçaları, koordinat). Testler geçiyor (2026-12-20)
- [x] Depo kartı: resmi ad, görünen ad, US adresi (satır 1, satır 2, şehir, eyalet, ZIP), açıklama, varsayılan depo (şirkette tek) (V8 migration) (2026-12-20)
- [x] Depo adres araması: 3 karakterden sonra Google önerileri, seçilince satır 1, şehir, eyalet, ZIP otomatik dolar; satır 2 elle girilir (2026-12-20)
- [x] Depo listesi: görünen ad, adres, güncel stok özeti (ürün sayısı, birim, satış değeri) (2026-12-20)
- [x] Depo detayı: ADRES bloğu, "Ürünler" ve "Stok Geçmişi" sekmeleri, DÜZENLE (2026-12-20)
- [x] Depolar arası transfer: yeni kayıt IN_PROGRESS olarak açılır, stok hareketi yazılmaz (V9 migration) (2026-12-20)
- [x] Transfer yazdırma: "Depolar arası transfer fişi" çıktısı (adresler, ürünler, teslim eden/alan imza alanları) (2026-12-20)
- [x] Transfer onay ekranı (ayrı sekme, yalnızca `accounting:stock_transfers:approve` yetkisi olanlara): onay, düzeltme iste (not zorunlu), reddet (not zorunlu) (2026-12-20)
- [x] Dört göz kuralı: transferi oluşturan kişi kendi transferini onaylayamaz (2026-12-20)
- [x] Düzeltme akışı: CHANGES_REQUESTED durumunda transfer düzenlenip kaydedilince tekrar IN_PROGRESS olur (2026-12-20)
- [x] Tamamlama: onaylanan transfer "sevk edildi" ile COMPLETED olur; stok hareketleri bu anda yazılır ve stok yeniden kontrol edilir (2026-12-20)
- [x] Transfer olay geçmişi (oluşturuldu, düzenlendi, onaylandı, düzeltme istendi, reddedildi, tamamlandı) (2026-12-20)
- [x] Yetki kaynağı `stock_transfers` (read, create, update, approve, manage); Manager ve Bookkeeper rolleri güncellendi (2026-12-20)
- [x] Doğrulama: accounting backend 31/31 test geçiyor (JDK 21); UI `tsc -b` ve build geçiyor; platform places testleri geçiyor (2026-12-20)

### Yapılmadı / karar bekliyor

- [ ] **Ek depo alanları** — kullanıcı onayı bekleniyor. Adaylar: kısa depo kodu, depo tipi (kendi / yalnızca depo / 3PL / transit), irtibat kişisi ve telefonu, negatif stok izni, raf/bin. Araştırma kaynakları: Zoho Inventory "Warehouses overview" (https://www.zoho.com/us/inventory/help/warehouses/warehouses-overview.html), Sage Intacct "Warehouses" (https://www.intacct.com/ia/docs/en_US/help_action/Inventory_Control/Setting_up_Inventory_Control/Warehouses/warehouses.htm)
- [ ] **Google Places uçlarının herkese açık olması** — `/core/api/places/details` ve `autocomplete` şu an `permitAll`. Google faturalaması ve kötüye kullanım riski için kimlik doğrulamalı hale getirme ya da hız sınırı kararı verilmeli
- [ ] **Mobil depo ve transfer ekranları** — yok; yalnızca web UI'da
- [ ] **Transfer için sevk öncesi stok rezervasyonu** — şu an stok kontrolü oluşturma ve tamamlama anında yapılır; araya giren hareketler tamamlamayı engelleyebilir
- [ ] **Transfer baskı görünümü** — yazdırma CSS'i tarayıcıda gerçek yazdırma önizlemesiyle doğrulanmadı
- [ ] **Teklif: birim ve satınalma sipariş alanları** — ekran görüntüsündeki ek alanlar eklenmedi
- [ ] **Faturada çoklu para birimi** — teklifler yalnızca USD dönüşümüyle fatura olur; fatura para birimi desteklenmiyor (409 dönüyor)
- [ ] **Döviz kuru kaynağı** — kur kullanıcı tarafından giriliyor; otomatik kur servisi yok
- [ ] **Vergi kimlik numarası (EIN/SSN) şifreleme** — şu an düz metin saklanıyor
- [ ] **Makine çevirisi** — 25 dil paketi Google gtx ile üretildi; ana dil kontrolü gerekiyor
- [ ] **Platform: `PLATFORM_INTERNAL_TOKEN`** — accounting yetki kataloğu yayınlaması bu ortamda doğrulanmadı

## Durum özeti

| Katman | Durum | Not |
|---|---|---|
| Backend (Spring Boot 4.2.1, Java 21) | Çalışıyor | 10 test geçiyor (7 birim, 3 uçtan uca H2/PostgreSQL modu) |
| Vergi motoru | Çalışıyor | Eyalet + yerel oran, nexus, muafiyet, yuvarlama |
| Veritabanı | Şema + örnek seed | Gerçek Postgres ile doğrulama **bekliyor** (Docker kapalıydı) |
| UI (React 19 + Vite) | Build geçiyor | Gösterge, fatura, müşteri, ürün, vergi raporu, ayarlar |
| Mobil (Flutter) | `analyze` ve test geçiyor | Fatura listesi, hızlı fatura, ödeme. Emülatörde çalıştırılmadı |
| Auth | **Yok** | Platform (ayanlab-platform) entegrasyonu P0 |

---

## Karşılaştırma: Parasut iş akışları → ABD karşılığı

| Parasut'taki akış | ABD v1 karşılığı | Durum |
|---|---|---|
| Müşteri (cari) kartı | Customer (teslimat adresi, muafiyet) | ✅ |
| Ürün/hizmet kartı | Product (vergili/vergisiz) | ✅ |
| Fatura oluşturma + vergi | Invoice + eyalet/yerel sales tax | ✅ |
| Fatura gönderme | Durum: DRAFT → SENT | ✅ (e-posta gönderimi yok) |
| Tahsilat (kısmi/tam) | Payment, PARTIALLY_PAID / PAID | ✅ |
| Teklif (quote/estimate) | — | ⬜ P1 |
| Gider / fatura alımı (bill) | — | ⬜ P1 |
| Banka hesabı + mutabakat | — | ⬜ P2 (banka entegrasyonu gerekir) |
| Stok | — | ⬜ P2 |
| Çoklu para birimi | — | ⬜ P3 |
| KDV beyannamesi | Sales tax raporu (eyalete göre) | ✅ rapor / ⬜ beyanname dosyası |
| Muhasebe defteri / yevmiye | — | ⬜ P2 (çift taraflı muhasebe) |
| E-fatura entegrasyonu (TR) | Yok — ABD'de karşılığı yok | — |

---

## P0 — Çalışır temel (kapatılmalı)

- [x] Backend iskeleti, Flyway şeması, JPA entity'leri (2026-12-18)
- [x] `TaxCalculator`: eyalet + yerel oran, nexus, muafiyet, HALF_UP yuvarlama (2026-12-18)
- [x] Uçtan uca test: işletme → müşteri → ürün → fatura → gönderme → kısmi/tam ödeme → rapor (2026-12-18)
- [x] Hibernate şema doğrulaması: `CHAR(2)` ↔ `VARCHAR` uyuşmazlığı yakalandı ve düzeltildi (2026-12-18)
- [ ] **Gerçek PostgreSQL ile çalıştırma** — `docker compose` ile Postgres ayağa kaldır, `ddl-auto=validate` ve Flyway'in Postgres'te temiz geçtiğini doğrula
- [ ] **Auth entegrasyonu** — `ayanlab-platform` token doğrulaması + işletme (business) bağlamı. Şu an API açık. Entegrasyon yapılmadan dış erişime açılmamalı
- [ ] ⚠️ **Vergi oranlarını doğrula** — seed'deki 5 eyalet oranı (CA 7.25%, TX 6.25%, NY 4%, FL 6%, WA 6.5%) eyalet vergi dairelerinden doğrulanıp `verified=TRUE` yapılmalı. Kaynak: Tax Foundation 2026 tablosu (ikincil kaynak)
- [ ] ⚠️ **Ekonomik nexus eşiklerini doğrula** — şu an tüm eyaletlerde `NULL`. Bir kaynak CA, NY, TX için $500.000 diyor ancak bu pazar yeri (marketplace facilitator) bağlamında geçiyor; ayrıca doğrulanmalı. FL ve WA için eşik bulunamadı
- [ ] Gerçek bir Postgres'te `InvoiceFlowTest`'in H2 yerine çalışması (ya da Testcontainers ile)

---

## P1 — Kullanılabilir v1

- [ ] ⚠️ **Yerel oranlar** — county/city oranları (şu an yalnızca eyalet oranı var, `locality_code` altyapısı hazır). Kaynak olarak bir vergi oran servisi ya da veri seti seçilmeli
- [ ] ⚠️ **Eyalete özgü kurallar** — `TaxRule` tablosu eklenmeli: ürün kategorisine göre muafiyet (ör. gıda, ilaç, hizmet). Hangi eyaletin neyi vergiye tabi tuttuğu araştırılıp veri olarak girilmeli. Şu an yalnızca ürün bazlı `taxable` bayrağı var
- [ ] ⚠️ **Muafiyet sertifikası doğrulama** — sertifika numarası şu an sadece metin. Eyalet bazlı sertifika formatı ve geçerlilik tarihi kontrolü eklenmeli
- [ ] Teklif (Estimate) → fatura dönüşümü
- [ ] Fatura PDF çıktısı (ABD formatı: Bill To / Ship To, tarih MM/DD/YYYY, USD)
- [ ] Fatura e-posta gönderimi (şu an sadece durum değişiyor)
- [ ] Fatura numarası eşzamanlılığı — şu an sayım tabanlı; eşzamanlı isteklerde çakışabilir. Sıra tablosu ya da DB sequence'a geçilmeli
- [ ] Ödeme yöntemleri: ACH, kart, çek, nakit (şu an serbest metin)
- [ ] Gecikmiş fatura takibi (due_date geçmiş, ödenmemiş)
- [ ] UI: fatura düzenleme (şu an DRAFT düzenlenemiyor), müşteri düzenleme, ürün düzenleme
- [ ] Mobil: müşteri ekleme, ürün ekleme, vergi raporu görüntüleme
- [ ] Mobil: auth ekranı (platform token)

---

## P2 — Genişleme

- [ ] Gider (expense) ve satın alma faturası (bill) — gider kategorileri
- [ ] Çift taraflı muhasebe: hesap planı, yevmiye (journal entry), mizan. Şu an yalnızca fatura ve tahsilat var
- [ ] Banka hesabı bağlantısı (Plaid ya da benzeri) ve mutabakat
- [ ] ⚠️ **1099 raporları** — ücret ödediğin serbest çalışanlar için 1099-NEC. Eşik ve kapsam her yıl değişebilir; güncel federal kuralı doğrula (2026 için kesin eşiği kontrol et)
- [ ] ⚠️ **Vergi beyannamesi dosyası** — eyalet bazında sales tax beyanname dökümü (CSV/PDF). E-file entegrasyonu yok; dosya üretimi ve manuel gönderim
- [ ] ⚠️ **Oran güncelleme süreci** — eyalet oranları değiştiğinde otomatik ya da yarı-otomatik güncelleme (vergi API'si: Avalara, TaxJar vb. değerlendirilmeli)
- [ ] ⚠️ **Marketplace facilitator** kuralları — pazar yeri üzerinden satışlarda vergi sorumluluğunun kime ait olduğu
- [ ] Çok kiracılılık (multi-tenant): şu an tek işletme (id=1). Platform ile birlikte her işletme için ayrı veri
- [ ] Roller ve yetkiler (sahip, muhasebeci, sadece görüntüleme)
- [ ] Denetim izi (audit log): fatura ve ödeme değişiklikleri
- [ ] Veri yedekleme ve saklama süresi (⚠️ muhasebe kayıtları için kaç yıl saklanacağını doğrula)

---

## P3 — Ölçek ve kalite

- [ ] Testcontainers ile gerçek Postgres entegrasyon testleri
- [ ] OpenAPI/Swagger dokümanı (springdoc 3.3.0 eklendi, sayfa doğrulanmadı)
- [ ] Gözlemlenebilirlik: metrik ve yapılandırılmış log
- [ ] CI: backend test, UI build, Flutter analyze + test
- [ ] Docker: backend, UI için Dockerfile ve compose; repodaki diğer servislerle aynı kalıp
- [ ] Yerelleştirme: UI metinleri şu an Türkçe karışık (Gösterge, Faturalar…). İngilizceye çevir ya da i18n ekle — ABD pazarı için İngilizce öncelikli olmalı

---

## 2026-12-20 (3) — Ayarlar, bildirimler, responsive, yazı boyutu

> Tamamlananlar `[x]`, sonradan yapılacaklar `[ ]`. Referans ekranlar: Masaüstü `categories.png`, `sirket settings.png`, `template create.png`, `users.png`.

### Tamamlandı
- [x] Yazı boyutu A+ / A− kontrolü (web, topbar; tercih tarayıcıda saklanır, `.content` zoom) (2026-12-20)
- [x] Bireysel tedarikçi SSN: yalnızca son 4 hane saklanır, API `taxIdMasked` döner (V12) (2026-12-20)
- [x] Yetki kataloğu: demo kullanıcı telefon çakışması giderildi (manager `+12125550204`) (2026-12-20)
- [x] Platform `scripts/run-backend.sh` Java 21 zorlaması (2026-12-20)
- [x] Sol menü varsayılan olarak tüm gruplarıyla açık (2026-12-21)
- [x] Yazı boyutu varsayılanı bir kademe küçük; A+/A− tüm kabukta (menü dahil) (2026-12-21)
- [x] Tasarım: ana alan gri, kutular beyaz, sayfa başlıkları koyu lacivert (2026-12-21)
- [x] Menü ikonları her sekme için ayrı (2026-12-21)
- [x] Grafikler yeniden yapıldı: alan grafiği (haftalık tahsilat), çizgi grafik (aylık fatura/tahsilat), halka grafik (alacak dağılımı) (2026-12-21)
- [x] Dil seçici bayraklı (2026-12-21)
- [x] Açık / koyu tema anahtarı (güneş / ay), tercih saklanır (2026-12-21)
- [x] Tam ekran düğmesi (2026-12-21)

### Yapılacak
- [ ] **Yetki kataloğunun platforma yayını doğrulanacak**: accounting backend yeniden başlatılmalı; `AuthzCatalogPublisher` "yayınlandı" demeli. Şu an platform 500 dönüyor (`uk_user_mobile_appid`, veritabanındaki viewer satırı telefonu eski değerde). Roller ve kullanıcı izinleri platformda görünmeden menüler boş kalır.
- [ ] **Ayarlar — Firma Bilgileri** (`sirket settings.png`): ticari unvan, müşteri no, evrak türü, sektör, açık adres, vergi bilgileri, hesap sahibi, DÜZENLE. Abonelik/erişim izni/veri aktarımı blokları kapsam dışı (ilk sürüm).
- [ ] **Ayarlar — Kategori ve Etiketler** (`categories.png`): Satış, Gider, Çalışan, Müşteri ve Tedarikçi, Hizmet/Ürün kategorileri (kartlar, YENİ EKLE); Gelir ve Gider Etiketleri; sürükle-bırak hiyerarşi. Veri modeli ve migrasyon gerekiyor.
- [ ] **Ayarlar — Kullanıcılar** (`users.png`): ad soyad, e-posta, durum (Aktif / Hesap sahibi), çalışan kaydı, yetki; KULLANICI DAVET ET. Platform davet akışına bağlanacak.
- [ ] **Yazdırma şablonu editörü** (`template create.png`): sol üst başlık ve kaydetme çubuğu, sayfa özellikleri (yazı tipi, boyut), alan kutuları, sağ panel (Müşteri Bilgileri, Fatura Bilgileri, Hizmet/Ürün, Toplam, Özel Notlar), test çıktısı. Mevcut Şablonlar sekmesi listeleme; editör sürükle-bırak alanlarla yeniden yazılacak.
- [x] **Müşteri listesi**: satır sonunda ⋯ menüsü (Düzenle, Görüntüle, Pasifleştir / Etkinleştir), durum sütunu (2026-12-21)
- [ ] **Pasif müşteri kuralı**: pasif müşteri yeni fatura / teklifte seçilemesin (backend doğrulama + seçici filtresi)
- [ ] **Responsive**: mobil, iPad ve geniş ekran için kılavuz noktaları (≤600, ≤1024, ≥1600); sidebar mobilde çekmece, tablolar kart görünümü.
- [ ] **Bildirimler (bell sağ üst)**: zil zaten var ama şirket geneli ve kullanıcıya özel bildirim ayrımı yok. Entity (`notification`: scope COMPANY/USER, okundu, hedef kullanıcı), API, web paneli, mobil ekranı.
- [ ] **Ana sayfa akışı (feed)**: CRM ana sayfasındaki gibi zaman çizelgesi; satış, gider, transfer, bildirim olayları.
- [ ] **Mobil yazı boyutu** (A+ / A−) ve mobil depo, transfer, irsaliye ekranları (önceki eksik).
- [ ] **Google Storage ve Places canlı doğrulaması**: platform 8102 çalışıyor, presign ve autocomplete çağrıları yapılacak.

## Teknik notlar

- Spring Boot **4.2.1** (Maven Central'daki en son kararlı sürüm, 2026-12-18 kontrolü). Repodaki diğer servisler 3.3.x kullanıyor; bu proje bilinçli olarak en güncel sürümde.
- Testlerde `AutoConfigureMockMvc` paketi Boot 4'te değişti: `org.springframework.boot.webmvc.test.autoconfigure`.
- Lombok kullanılıyor (repodaki CRM ile tutarlı).
- Şema yalnızca Flyway ile yönetilir. `ddl-auto` `validate`. `create`/`create-drop` **kullanılmamalı**.
- Mobil `API_BASE` derleme parametresi ile ayarlanır. Android emülatörde `http://10.0.2.2:8109`.
- UI geliştirme proxy'si: `/api` → `http://localhost:8109` (`ACCOUNTING_API_URL` ile değiştirilebilir).
- Flutter SDK yolu bu makinede `/Users/ugurayan/flutter/bin/flutter` (PATH'te değil).

## Kaynaklar

- Spring Boot sürümü: Maven Central `spring-boot-starter-parent` metadata (4.2.1 en son kararlı)
- Eyalet satış vergisi oranları (ikincil): Tax Foundation — https://taxfoundation.org/data/all/state/2026-sales-tax-rates/
- ⚠️ Birincil kaynaklar (eyalet vergi daireleri) henüz kontrol edilmedi.
