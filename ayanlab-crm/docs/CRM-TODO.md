# CRM — Yapılacaklar

Durum: backend çalışıyor ve doğrulandı (bkz. `CRM-DONE.md`). Aşağıdakiler açık.

## 1. CRM UI — BÜYÜK ÖLÇÜDE TAMAMLANDI (bkz. CRM-DONE.md)

- Kalan: tarayıcıda görsel doğrulama (Playwright kilitli), Teamgram ekran görüntüleriyle tasarım karşılaştırması, kişi/şirket detay sayfaları ve belge (not/ek) paneli.

### (eski not)

- Şu an şablon ve mock veri; gerçek API'ye bağlı değil.
- `vite` proxy: `/core` → 8102, `/crm` → 8106; port 3106.
- Her istekte `Authorization`, `X-Client-Token`, `X-Client-Refresh-Token`, `X-App-Id`, `X-Profile-Id`, `X-Org-Id`, `X-Client-Type`, `X-Client-Language`, `X-Correlation-Id` başlıklarını gönder (eksik refresh-token başlığı 403 üretiyor).
- Giriş ekranı (5 demo hesabı ile test).
- Modüller: dashboard, şirketler, kişiler (A–Z), fırsatlar (kanban aşamalar), teklifler (toplam hesaplama), siparişler, ürünler, ekler, etiketler, kullanıcılar/departmanlar, raporlar, ayarlar, erişim hakları paneli.
- Teamgram ekran görüntüleriyle (`reference-screenshots/teamgram/`) tasarım uyumu.
- Build ve tarayıcı doğrulaması.

## 2. CRM Mobil (`ayanlab-crm/ayanlab-crm-mobile`) — SIRADA (henüz başlanmadı)

- Mock veri yerine gerçek API: giriş, modüller, formlar.
- `http` paketi eklenmeli; aynı başlık seti gönderilmeli.
- `flutter analyze` temiz olmalı; `/Users/ugurayan/flutter/bin/flutter`.

## 3. Platform ortak kütüphanesi (karar gerekli)

- `ayanlab-platform-core` → `ClientHeadersArgumentResolver`: eksik zorunlu başlıkta `MissingRequestHeaderException(name, null)` NPE üretiyor ve yanıt 403 oluyor. Doğrusu 400 olmalı (parametre bilgisi verilmeli). Ortak kütüphane olduğu için onayınızla düzeltilecek.
- Ayrıca `@ClientHeaders(requireTokens=false)` seçeneği CRM için değerlendirilebilir.

## 4. Platform katalog yükleyicisi

- `AuthorizationCatalogLoader` açılışta `db/authz/*.json` import etmiyor; sebep teşhis edilmedi. Geçici çözüm: CRM kendi kataloğunu açılışta yayınlıyor.
- Platform `User` tablosu şu an 44 kayıt; düşen diğer uygulama kullanıcıları (`create-drop` olayı) geri yüklenmedi. Geri yükleme stratejisi kararı gerekli.

## 5. Dokümantasyon

- `docs/CRM-SYSTEM-DESIGN.md` son durumla güncellenmeli (bu iki dosya referans alınabilir).
- Çalıştırma talimatları: `./run-apps.sh .env.remote crm backend`; `JAVA_HOME` Zulu 21.

## 6. Temizlik / isteğe bağlı

- Fiziksel isimlendirme için `CamelCaseToUnderscoresNamingStrategy` değerlendirilebilir (opsiyonel).
- `crm.demo.reset-on-startup` üretim ortamında kapatılmalı (şimdilik yalnızca demo/geliştirme).

## 7. Teamgram ekran eşlemesi — kalan boşluklar

Ayrıntı: `TEAMGRAM-SCREEN-MAP.md`. Özet: haber akışı sağ paneli, pano grafikleri, aktivite takvimi, lead sekansları, form tasarımcısı, e-posta gönderimi, webhook teslimi, AI asistan, entegrasyonlar, içe/dışa aktarma ve kayıt sihirbazı açık.
