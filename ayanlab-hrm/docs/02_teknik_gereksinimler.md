# 02 - Teknik Gereksinimler

Durum: Önerilen. Videodan çıkarılan davranışlara dayanır. Eski **[KARAR GEREKLİ]** maddeleri `07` Sabit kararlar tablosuna kilitlenmiştir.

## 1. Platform ve istemciler

| ID | Gereksinim | Öncelik |
|---|---|---|
| TR-PLT-001 | Çalışan uygulaması iOS (14+) ve Android (9+) için native veya cross-platform (React Native / Flutter) olmalı. | Zorunlu |
| TR-PLT-002 | İşveren ve yönetim paneli modern tarayıcılarda çalışan web uygulaması olmalı (son 2 sürüm: Chrome, Edge, Safari, Firefox). | Zorunlu |
| TR-PLT-003 | Dikey (portrait) tasarım temel alınmalı. Ekran boyutları: 375x667 ile 430x932 arası. | Zorunlu |
| TR-PLT-004 | Karanlık mod: MVP opsiyonel (sistem teması desteklenir; marka light-first). | Opsiyonel |
| TR-PLT-005 | Erişilebilirlik: WCAG 2.1 AA. Dinamik yazı boyutu, ekran okuyucu etiketleri. | Zorunlu |
| TR-PLT-006 | Yerelleştirme (i18n): en, tr minimum. Tarih, saat ve para birimi biçimleri bölgeye göre. | Zorunlu |

## 2. Mimari ve altyapı

| ID | Gereksinim |
|---|---|
| TR-ARC-001 | Mikroservis veya modüler monolit. Başlangıç için modüler monolit önerilir (bkz. 06). |
| TR-ARC-002 | REST API (JSON) ve olay tabanlı (event-driven) bildirim altyapısı. |
| TR-ARC-003 | Dosya yükleme (fotoğraf, video, PDF) için nesne depolama (S3 uyumlu) ve ön imzalı URL (presigned URL). |
| TR-ARC-004 | Kuyruk / iş yöneticisi (ör. SQS, RabbitMQ) — onay iş akışları, bildirimler, video işleme için. |
| TR-ARC-005 | Önbellek (Redis) — vardiya listeleri, filtre sonuçları, durum sayaçları. |
| TR-ARC-006 | Ortamlar: geliştirme, test, staging, üretim. Her biri ayrı veritabanı. |

## 3. Veri

| ID | Gereksinim |
|---|---|
| TR-DAT-001 | Ana veritabanı: PostgreSQL (ilişkisel veri, işlem bütünlüğü). |
| TR-DAT-002 | Zaman serisi / olay kaydı: append-only tablo veya log sistemi (denetim izi için). |
| TR-DAT-003 | Tüm tarih/saat alanları UTC olarak saklanır; sunumda kullanıcı saat dilimine çevrilir. |
| TR-DAT-004 | Para tutarları tam sayı (kuruş/cent) olarak saklanır. Kayan nokta kullanılmaz. |
| TR-DAT-005 | Yedekleme: günlük tam yedek, 5 dakikalık artımlı (PITR). Geri yükleme testi aylık. |
| TR-DAT-006 | Saklama: kıyafet foto 30 gün vardiya sonrası kısıtlı erişim; denetim 5 yıl; onboarding belgeler 5 yıl (`07` / AKIŞ-08/18). |

## 4. Güvenlik

| ID | Gereksinim |
|---|---|
| TR-SEC-001 | Kimlik doğrulama: telefon veya e-posta + OTP. Parola kullanılıyorsa bcrypt/argon2. |
| TR-SEC-002 | Oturum: kısa ömürlü erişim token'ı (JWT veya opak) + yenileme token'ı. Cihaz bazlı iptal. |
| TR-SEC-003 | Rol tabanlı yetkilendirme (RBAC) ve kiracı (tenant) izolasyonu. Bir işveren başka işverenin verisini göremez. |
| TR-SEC-004 | Tüm trafik TLS 1.2+ (tercihen 1.3). HSTS açık. |
| TR-SEC-005 | Yüklenen dosyalar: tür ve boyut doğrulaması, virüs taraması, EXIF (konum) bilgisinin temizlenmesi. |
| TR-SEC-006 | Hassas alanlar (kimlik numarası, banka bilgisi, belge) alan düzeyinde şifreli (AES-256). Anahtar yönetimi: KMS. |
| TR-SEC-007 | Denetim izi: onay, red, görüntüleme (belge) ve yetki değişikliği olaylarının kim/ne zaman/ne kaydı. Değiştirilemez. |
| TR-SEC-008 | Oran sınırlama (rate limiting): OTP ve giriş uçları için. |
| TR-SEC-009 | OWASP ASVS L2 hedefi. Bağımlılık taraması her derlemede. |

## 5. Performans ve ölçeklenebilirlik

| ID | Hedef |
|---|---|
| TR-PRF-001 | Vardiya listesi ilk yükleme (p95): < 1,5 sn (mobil, 4G). |
| TR-PRF-002 | Filtre uygulama (p95): < 500 ms. |
| TR-PRF-003 | Onay kararının kullanıcıya yansıması (p95): < 2 sn. Bildirim teslimi < 10 sn. |
| TR-PRF-004 | Eşzamanlı kullanıcı: başlangıçta 10.000, 12 ay içinde 100.000 hedefi. |
| TR-PRF-005 | Dosya yükleme (10 MB fotoğraf): 4G'de < 15 sn. Parçalı yükleme (chunked upload) desteklenmeli. |
| TR-PRF-006 | Uygulama açılış süresi (soğuk başlatma): < 2 sn. |

## 6. Dış entegrasyonlar

| ID | Entegrasyon | Not |
|---|---|---|
| TR-INT-001 | SMS / OTP sağlayıcısı | Platform `OtpPort` (Twilio/email adapter; `P0-10`) |
| TR-INT-002 | E-posta (işlemsel) | Transactional e-posta sağlayıcısı |
| TR-INT-003 | Push bildirim | APNs, FCM |
| TR-INT-004 | Harita / mesafe hesabı | Mesafe filtresi (mil/km) için |
| TR-INT-005 | Ödeme ve bordro | MVP yok — kazanç görüntü only (`07` / B1-10) |
| TR-INT-006 | Arka plan kontrolü (background check) | Ekranda "screening call" ve kimlik doğrulama var. Sağlayıcı kararı gerekli. |
| TR-INT-007 | Yapay zekâ asistanı (IW Assistant) | LLM sağlayıcısı. Yanıt uyarısı zorunlu. Konuşma kayıtlarına erişim kısıtlanır. |
| TR-INT-008 | Analitik | Olay izleme (event tracking), anonim ölçüm. |

## 7. Gözlemlenebilirlik ve operasyon

| ID | Gereksinim |
|---|---|
| TR-OBS-001 | Yapılandırılmış log (JSON), korelasyon kimliği (trace id) her istekte. |
| TR-OBS-002 | Metrik ve uyarı: hata oranı, gecikme, kuyruk derinliği, onay bekleyen sayısı (SLA aşımı). |
| TR-OBS-003 | Dağıtık izleme (OpenTelemetry). |
| TR-OBS-004 | Çökme raporlama (mobil): Crashlytics veya Sentry. |
| TR-OBS-005 | Sağlık kontrolü uçları (health endpoints) ve otomatik yeniden başlatma. |
| TR-OBS-006 | Sürüm yönetimi: zorunlu güncelleme (minimum sürüm kontrolü) uç noktası. |

## 8. CI/CD ve kalite

| ID | Gereksinim |
|---|---|
| TR-CI-001 | Her değişiklikte otomatik derleme, birim testi, lint ve güvenlik taraması. |
| TR-CI-002 | Test kapsamı hedefi: iş kuralları %80, genel %60. |
| TR-CI-003 | Uçtan uca testler (E2E): çalışan ve işveren ana akışları (bkz. 07). Mobil için Maestro veya Detox. Web için Playwright. |
| TR-CI-004 | Mobil sürüm yayını: TestFlight / Play dahili test kanalı, sonra aşamalı yayın. |
| TR-CI-005 | Özellik bayrakları (feature flags) ile kademeli açılım. |

## 9. Uyumluluk

| ID | Gereksinim |
|---|---|
| TR-LEG-001 | KVKK (Türkiye) ve GDPR (AB) uyumu: aydınlatma metni, açık rıza, silme ve taşınabilirlik talepleri. |
| TR-LEG-002 | Biyometrik yüz analizi MVP'de **yok**; kıyafet fotoğrafı yalnızca insan incelemesi. |
| TR-LEG-003 | Ayrımcılık karşıtı kurallar: kıyafet ve görünüm gereksinimleri (ör. saç, takı) iş ile ilgili ve orantılı olmalı. Dini ve kişisel inanç beyanları gereksiz toplanmaz. |
| TR-LEG-004 | Yaş kontrolü: asgari **18**. |
| TR-LEG-005 | Yapay zekâ çıktılarında açıklama ve uyarı (AI-generated). |

## 10. Test ortamı ve veriler

- Sahte (sentetik) veri üretici ile test çalışanları ve işletmeleri.
- Onay akışı testleri için her durumu (bekleyen, onaylı, reddedilmiş, eksik belge) kapsayan veri seti.
- Üretim verisi test ortamına kopyalanmaz. Gerekirse maskelenir.
