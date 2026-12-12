# Yazılım Dokümantasyon Paketi

Bu paket, kaynak olarak verilen ekran kaydındaki **çalışan (işçi) mobil uygulamasının** analizinden üretilmiştir. Yapay zekâ kodlama araçlarının doğrudan okuyup uygulayabileceği biçimde hazırlanmıştır.

## Önemli not: Kaynak ve kapsam

| Bölüm | Kaynak | Güven seviyesi |
|---|---|---|
| Çalışan (işçi) uygulaması | Ekran kaydı (`ScreenRecording_12-03-2026_01-20-31_1.mp4`, 325 sn, 1320x2868 dikey) | Videodan doğrudan gözlemlenen ekranlar. Doğrulandı. |
| İşveren arayüzü | Videoda yok | **Önerilen tasarım.** Videodaki iş akışlarından (onay kapıları, aday değerlendirme, pozisyon onayı) türetilmiştir. Gerçek ürün kararlarıyla doğrulanmalıdır. |
| Sistem yöneticisi / uygulama sorumlusu paneli | Videoda yok | **Önerilen tasarım.** Aynı şekilde türetilmiştir. |
| Teknik ve sistem tasarımı | Videoda yok | **Önerilen mimari.** Varsayımlar açıkça işaretlidir. |

Videoda görülen markalar ve metinler (ör. "Instawork", "IW Assistant") gözlemlenen ürünün bir parçasıdır. Yeni bir ürün geliştiriyorsanız bu isimleri kendi markanızla değiştirin.

## Dosya listesi

| No | Dosya | İçerik |
|---|---|---|
| 01 | `01_kullanim_senaryolari_isci.md` | Her ekran için kullanım senaryoları (işçi) |
| 02 | `02_teknik_gereksinimler.md` | Teknik gereksinimler (platform, performans, güvenlik, entegrasyon) |
| 03 | `03_urun_gereksinimleri_PRD.md` | Ürün gereksinimleri dokümanı (PRD) |
| 04 | `04_fonksiyonel_gereksinimler.md` | Fonksiyonel gereksinimler (FR-ID’li) |
| 05 | `05_ui_ekran_dokumani.md` | Ekran bazlı UI dokümanı ve ekran görüntüsü referansları |
| 06 | `06_sistem_tasarimi.md` | Sistem tasarımı (mimari, veri modeli, API, durum makineleri) |
| 07 | `07_detayli_akis_adimlari.md` | Detaylı akış adımları (onay kapıları dahil) |
| 08 | `08_isveren_arayuzu.md` | İşveren arayüzü: kullanım senaryoları, gereksinimler, akışlar |
| 09 | `09_sistem_yoneticisi_uygulama_sorumlusu.md` | Sistem yöneticisi / uygulama sorumlusu: onay kuyrukları, yönetim akışları |

## Ekran görüntüleri

`ekran_goruntuleri/` klasöründe videonun **her saniyesinden bir kare** bulunur (325 dosya, 600 px genişlik).

- Dosya adı formülü: `kare_NNN.jpg` → videonun **(NNN − 1). saniyesi**.
  - Örnek: `kare_001.jpg` = 0. saniye, `kare_097.jpg` = 96. saniye.
- Dokümanlardaki zaman damgaları (ör. `[0:16]`) bu düzene göre verilmiştir: `kare_017.jpg`.

## Önerilen kullanım (yapay zekâ ile kodlama)

1. Önce `06_sistem_tasarimi.md` ve `03_urun_gereksinimleri_PRD.md` ile kapsamı anlatın.
2. Ardından `04_fonksiyonel_gereksinimler.md` ve `07_detayli_akis_adimlari.md` ile davranışı verin.
3. Ekran kodlaması için `05_ui_ekran_dokumani.md` ile ilgili kareleri ekleyin.
4. Her modül için (ör. "FR-SHF-003 kodla") tek tek ilerleyin. Belge kimliklerini (FR-*, UC-*, API-*) commit mesajlarında ve testlerde referans olarak kullanın.

## Açık kararlar → MVP kilidi

Bu maddeler `07_detayli_akis_adimlari.md` içindeki **Sabit kararlar (MVP — 2026-12-03)** tablosunda kilitlenmiştir (`TODO.md` ile uyumlu):

- Ödeme / bordro: MVP’de yok; kazanç yalnızca görüntü (`B1-10`).
- Kimlik: Platform telefon OTP (`P0-04`, `M3-22`).
- Screening call: iç reviewer kuyruğu (dış Calendly yok).
- W-2: pazar eklentisi; MVP jenerik onboarding checklist (`AKIŞ-20`).
- KVKK: hesap silme 30 gün, fotoğraf erişim süreleri `AKIŞ-08` / `AKIŞ-18`.
