# ayanlab-accounting — TODO (ABD, v1 → genişleme)

> Tarih: 2026-12-18 · Tasarım: `docs/superpowers/specs/2026-12-18-accounting-us-design.md`
> Kural: Bitince `- [x]` + kısa not. Önce P0, sonra P1.
> Parasut'un *iş akışları* (fatura → tahsilat → rapor) referans alındı; arayüz, metin, marka ve kod kopyalanmadı.
> ⚠️ = vergi/yasal bilgi; üretime geçmeden önce uzman doğrulaması gerekir.

---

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
