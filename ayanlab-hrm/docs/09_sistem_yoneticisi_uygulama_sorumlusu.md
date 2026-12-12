# 09 - Sistem Yöneticisi ve Uygulama Sorumlusu Dokümanı

**Kaynak:** Videoda yok. Önerilen tasarımdır. Onay kapıları ve kuyruk yapısı, çalışan uygulamasındaki gözlemlenen davranışlardan (onay bekleyen pozisyonlar, "Need further review", "Needs approval", tam boy kıyafet fotoğrafı, beceri doğrulama) türetilmiştir.

> **MVP kararları:** Admin / four-eye / review kilitleri `07` *Sabit kararlar* + AKIŞ-29..30 (D-03).

**Temel ilke:** Hiçbir belge, fotoğraf, sertifika veya işveren ilanı, yetkili bir yönetici onaylamadan kullanıcıların göreceği yere çıkmaz. Bu ilke sistemdeki her katmanda (API, veritabanı görünümü, arayüz) ayrı ayrı uygulanır.

## 1. Roller

| Rol | Kapsam | Ne yapabilir | Ne yapamaz |
|---|---|---|---|
| **Uygulama sorumlusu (app owner)** | Ürünün tamamı | Kural ve eşik tanımlama, şablon yönetimi, rol atama, yayın onayı, denetim raporu | Tek başına belge onaylayamaz (ayrım ilkesi) |
| **Sistem yöneticisi (sysadmin)** | Altyapı ve erişim | Kullanıcı hesabı yönetimi, sistem ayarları, entegrasyon anahtarları, izleme, yedekleme | Belge veya karar içeriğini göremez (rol ayrımı) |
| **Kıdemli inceleyici (senior reviewer)** | Tüm onay kuyrukları | Onay/red, yükseltilmiş öğeleri karara bağlama, ekip atama | Kural değiştiremez |
| **İnceleyici (reviewer)** | Atanmış kuyruklar | Onay/red/ek bilgi isteme, yükseltme | Kural değiştiremez, kendi kararını geri alamaz |
| **İşveren doğrulayıcı** | İşveren başvuruları | İşveren kaydı ve belge doğrulama, ilan onayı | Çalışan belgelerini onaylayamaz |
| **Denetçi (auditor)** | Salt okunur | Denetim izi, raporlar, dışa aktarma | Hiçbir değişiklik yapamaz |
| **Destek ekibi** | Kullanıcı sorunları | Hesap sorunları, kullanıcı mesajı, tekrar gönderim talebi | Belge görüntüleme yetkisi yok (gerekirse ayrı onay) |

### 1.1 Ayrım ilkeleri (SoD — Separation of Duties)

1. **Yapan ve onaylayan farklı kişi olmalı.** Bir yöneticinin kendi tetiklediği işlemi onaylaması engellenir.
2. **Kural koyan ve uygulayan farklı olmalı.** Uygulama sorumlusu bir kuralı değiştirirse, değişiklik başka bir uygulama sorumlusu tarafından onaylanır (dört göz).
3. **Sysadmin belge görmez.** Altyapı rolü, kullanıcı belgelerine erişemez.
4. **Denetim izi değiştirilemez.** Hiçbir rol denetim kaydını silemez veya değiştiremez.

## 2. Yönetim paneli ekranları

| No | Ekran | Rol | Açıklama |
|---|---|---|---|
| A-01 | Giriş (SSO veya e-posta + 2FA zorunlu) | Tümü | Yönetici girişi için iki faktörlü doğrulama zorunlu. |
| A-02 | Ana panel | Tümü (rol bazlı) | Kuyruk özeti, SLA uyarıları, bugünkü kararlar, bekleyen yayın onayları. |
| A-03 | Onay kuyrukları | İnceleyici+ | Sekmeler: Kıyafet, Beceri, Sertifika, Pozisyon başvurusu, İşveren ilanı, İşveren kaydı, Belge (onboarding), Referans. |
| A-04 | Onay detayı | İnceleyici+ | Belge görüntüleyici (kısa ömürlü), karar paneli, geçmiş, not alanı. |
| A-05 | Karar modalı | İnceleyici+ | Onay / Red (neden kodu zorunlu) / Ek bilgi iste / Yükselt. |
| A-06 | Toplu işlem | Kıdemli+ | Aynı tipteki kayıtları aynı gerekçeyle işleme (yalnızca düşük riskli tiplerde). |
| A-07 | Kullanıcı arama | Destek, sysadmin | Hesap bilgileri (belge içeriği yok). |
| A-08 | Kural ve eşik yönetimi | Uygulama sorumlusu | Quiz geçme puanı, tekrar bekleme, pozisyon gereksinimleri, kıyafet kataloğu, SLA süreleri. |
| A-09 | Pozisyon kataloğu | Uygulama sorumlusu | Pozisyon ekle/düzenle/pasifleştir. Ortalama ücret, kategori, gereksinim seti. |
| A-10 | Kıyafet kataloğu | Uygulama sorumlusu | Kıyafet türü, açıklama, örnek görsel, kabul ölçütleri. |
| A-11 | Quiz yönetimi | Uygulama sorumlusu | Soru bankası, puan, süre. |
| A-12 | Beceri kataloğu | Uygulama sorumlusu | Kategori ve beceri, doğrulama yöntemi. |
| A-13 | Değişiklik onayı | Uygulama sorumlusu (dört göz) | Bekleyen kural değişiklikleri, karşılaştırma (öncesi/sonrası). |
| A-14 | Kullanıcı ve rol yönetimi | Sysadmin | Rol atama, devre dışı bırakma, oturum sonlandırma. |
| A-15 | Denetim izi | Denetçi, uygulama sorumlusu | Filtreli arama, dışa aktarma. |
| A-16 | Raporlar | Uygulama sorumlusu, denetçi | SLA, onay oranı, red nedenleri, pozisyon doluluğu. |
| A-17 | İşveren yönetimi | İşveren doğrulayıcı | Başvuru kuyruğu, belge inceleme, askıya alma. |
| A-18 | Bildirim şablonları | Uygulama sorumlusu | Metin şablonları (TR/EN), değişken alanları. |
| A-19 | Sistem sağlığı | Sysadmin | Hata oranı, kuyruk derinliği, dış servis durumu. |
| A-20 | Entegrasyon ayarları | Sysadmin | SMS, e-posta, tarama, LLM anahtarları (gizli değerler maskeli). |
| A-21 | Acil durum anahtarı | Uygulama sorumlusu + sysadmin (iki kişi) | Belirli onay tipini geçici durdurma, pozisyonu kapatma. |

## 3. Onay kuyrukları — ortak kurallar

### 3.1 Kuyruk öğesi alanları

| Alan | Açıklama |
|---|---|
| ID | Benzersiz kimlik |
| Tip | Kıyafet / Beceri (video) / Beceri (telefon) / Sertifika / Pozisyon başvurusu / İşveren ilanı / İşveren kaydı / Belge / Referans |
| Kullanıcı | Maskeli ad + kullanıcı kimliği |
| Öncelik | Yüksek / Normal / Düşük (hesaplanır) |
| SLA | Kalan süre (renk kodlu: yeşil > 8 sa, sarı 2–8 sa, kırmızı < 2 sa) |
| Oluşturma | Zaman damgası |
| Atanan | İnceleyici veya boş |
| Durum | Kuyrukta / İncelemede / Ek bilgi bekleniyor / Yükseltildi / Kapandı |

### 3.2 Öncelik kuralı

1. Vardiya başlangıcına 24 saatten az kalan öğeler: **yüksek**.
2. Pozisyon başvurusu, kullanıcının diğer pozisyonlarının erişimini etkiliyorsa: **yüksek**.
3. SLA yaklaşıyorsa: **yüksek**.
4. Diğerleri: **normal**.
5. Ek bilgi beklenen öğeler, kullanıcı yanıt verdiğinde kuyruğun başına döner.

### 3.3 SLA

| Tip | Hedef | Aşım |
|---|---|---|
| Kıyafet fotoğrafı | 24 sa | Yükselt |
| Beceri video | 48 sa | Yükselt |
| Beceri telefon sonucu | 48 sa | Yükselt |
| Sertifika | 24 sa | Yükselt |
| Pozisyon başvurusu | 24 sa (öncelikli: 4 sa) | Yükselt |
| İşveren ilanı | 24 sa | Yükselt |
| İşveren kaydı | 48 sa | Yükselt |
| Referans | 72 sa | Bildir |

## 4. Karar kuralları ve gerekçe kodları

### 4.1 Red nedenleri (zorunlu seçim)

| Kod | Kullanıcıya gösterilen (örnek) | Uygulanabilir tipler |
|---|---|---|
| `WRONG_ATTIRE` | Fotoğrafta istenen kıyafet görünmüyor. | Kıyafet |
| `POOR_QUALITY` | Fotoğraf veya video okunabilir değil. | Kıyafet, Beceri video |
| `NOT_FULL_BODY` | Tam boy fotoğraf değil. | Kıyafet |
| `MULTIPLE_PEOPLE` | Fotoğrafta birden fazla kişi var. | Kıyafet |
| `DOCUMENT_EXPIRED` | Belgenin geçerlilik süresi dolmuş. | Sertifika, Belge |
| `DOCUMENT_UNREADABLE` | Belge okunamıyor. | Sertifika, Belge |
| `QUIZ_NOT_PASSED` | Quiz geçme eşiğinin altında. | Pozisyon |
| `SKILL_NOT_DEMONSTRATED` | Beceri yeterli şekilde gösterilmedi. | Beceri |
| `MISSING_REQUIREMENT` | Pozisyon için gerekli adım eksik. | Pozisyon |
| `EMPLOYER_INCOMPLETE` | İşveren bilgileri eksik. | İşveren kaydı, İlan |
| `POLICY_VIOLATION` | Platform kurallarına aykırı içerik. | Tümü |
| `SUSPECTED_FRAUD` | Kimlik veya belge sahteliği şüphesi (yükseltme gerekir). | Tümü |
| `OTHER` | Not zorunlu. | Tümü |

**Kural:** Kullanıcıya gösterilen metin, nedenin kendisidir. Kişisel veya hassas bir gerekçe (ör. sağlık, din, etnik köken, gebelik) **asla** kullanıcıya gösterilmez ve kayda serbest metin olarak girilmez.

### 4.2 Ayrımcılık karşıtı kontroller

- Kıyafet kararları, kataloğa yazılmış ölçütlere göre verilir. İnceleyici kişisel görünümü (saç, ten rengi, dini başörtüsü/takı gibi) gerekçe olarak kullanamaz. Sistem, bu tür serbest metin notlarını işaretler.
- Kıyafet kataloğundaki kurallar, dini ve kültürel uygulamaları dışlamayacak biçimde tasarlanır. MVP: kontrol listesi ölçütleri zorunlu; hukuk incelemesi yayın öncesi checklist (`07` / 09 §12).
- Aynı kategori kararları örneklem olarak denetlenir (aylık, %5 örneklem).
- Red oranı, inceleyici bazında izlenir. Sapma olduğunda kalite ekibine bildirim.

### 4.3 Ek bilgi isteme

1. İnceleyici, çalışana gidecek mesajı şablondan seçer ve gerekirse düzenler.
2. Son tarih belirler (varsayılan 3 gün).
3. Öğe `needs_info` olur. Son tarihe kadar yanıt yoksa otomatik kapanır ve çalışana bildirim gider.

## 5. Denetim izi

### 5.1 Kaydedilen olaylar

| Olay | Veri |
|---|---|
| Belge görüntüleme | Kim, hangi öğe, ne zaman, IP, görüntüleme süresi |
| Karar (onay/red/ek bilgi/yükselt) | Kim, karar, neden kodu, not, öncesi/sonrası durum |
| Claim / bırakma | Kim, ne zaman |
| Kural değişikliği | Kim, eski değer, yeni değer, onaylayan |
| Rol değişikliği | Kim, kime, hangi rol |
| Giriş / çıkış | Kim, IP, cihaz, başarısız deneme |
| Veri dışa aktarma | Kim, ne, kaç kayıt |
| Acil durum anahtarı | Kim, ne, neden |

### 5.2 Kurallar

- Denetim kayıtları **yalnızca eklenebilir**. Güncelleme ve silme yetkisi hiçbir role verilmez (veritabanı seviyesinde engellenir).
- Saklama: en az **5 yıl** (MVP varsayılan; yargıya göre uzatılır).
- Her ay özet rapor denetçiye otomatik gönderilir.

## 6. Kural ve yapılandırma yönetimi

### 6.1 Dört göz değişiklik süreci

1. Uygulama sorumlusu değişikliği taslak olarak girer (öncesi/sonrası karşılaştırmalı).
2. Sistem etki analizi gösterir: kaç çalışan etkilenir, hangi pozisyonlar değişir, aktif vardiyalar var mı.
3. Başka bir uygulama sorumlusu onaylar (kendi değişikliğini onaylayamaz).
4. Değişiklik, planlanmış bir zamanda yürürlüğe girer (anlık veya ileri tarih).
5. Değişiklik denetim izine yazılır. Geri alma, yeni bir değişiklik olarak yapılır (geçmiş silinmez).

### 6.2 Etki analizi örneği

> "Barista pozisyonu için kıyafet kuralı 'Black bistro' → 'Business casual' olarak değiştirilecek. 412 çalışanın erişim durumu yeniden hesaplanacak. 38 çalışan 'Eligible' → 'Need further review' durumuna geçecek. Yürürlük: yarın 09:00."

### 6.3 Acil durum anahtarı

- Bir kuralda güvenlik veya gizlilik sorunu tespit edilirse, iki kişi (uygulama sorumlusu + sysadmin) birlikte ilgili modülü geçici olarak durdurabilir.
- Durdurulan modülde yeni kayıt alınmaz. Mevcut kullanıcılara "Bakımda" mesajı.
- Her durdurma ve açma işlemi denetim izinde yer alır.

## 7. İşveren doğrulama süreci

1. İşveren kaydı gelir (FR-EMP-*).
2. İşveren doğrulayıcı kontrol eder:
   - Şirket adı, vergi numarası, adres (MVP: **manuel reviewer checklist**; harici sicil sorgusu sonraki — `07` / AKIŞ-26)
   - Yetkili kişi kimliği (OTP + belge)
   - Sektöre özel ruhsat (ör. alkollü içki servisi)
3. Karar: onay, red (neden kodu), ek belge iste.
4. Onaylı işveren, ilan yayınlayabilir.
5. Şikâyet veya ihlal durumunda: askıya alma (ilanlar kapanır, mevcut rezervasyonlar çalışanlara bildirilir).

## 8. Sistem yöneticisi (sysadmin) süreçleri

### 8.1 Kullanıcı hesabı

- **Devre dışı bırakma:** Sebep zorunlu, denetim izine yazılır. Açık rezervasyonlar iptal edilir ve bildirim gider.
- **Oturum sonlandırma:** Tüm cihazlardan çıkış (güvenlik ihlali durumunda).
- **Hesap silme (KVKK/GDPR talebi):** Talep 30 gün içinde işlenir. Yasal saklama gerektiren kayıtlar (ör. ödeme, denetim) anonimleştirilerek tutulur.

### 8.2 Altyapı izleme

| Metrik | Uyarı eşiği |
|---|---|
| API hata oranı (5xx) | > %1 (5 dk) |
| Onay kuyruğu derinliği | Normal > 2× son 7 gün ortalaması |
| SLA aşım sayısı | > 0 (kırmızı alarm) |
| Dış servis hatası (SMS, tarama, LLM) | Ardışık 5 hata |
| Veritabanı gecikmesi (p95) | > 300 ms |

### 8.3 Yedekleme ve geri yükleme

- Günlük tam yedek, 5 dakikalık artımlı (PITR).
- Aylık geri yükleme tatbikatı, sonuçları kayda geçer.
- Felaket kurtarma hedefleri (MVP): **RTO 4 saat, RPO 15 dakika**.

### 8.4 Gizli değerler

- Anahtarlar (API, veritabanı şifreleri) bir gizli yönetim servisinde tutulur. Kod deposuna girmez.
- Yıllık veya olay sonrası döndürme (rotation).
- Yönetim panelinde değerler maskeli görünür, yalnızca yeni değer girilebilir.

## 9. Uygulama sorumlusu süreçleri

### 9.1 Yeni pozisyon ekleme

1. Pozisyon bilgileri (ad, kategori, ortalama ücret, vardiya türleri).
2. Gereksinim seti: quiz, beceri, sertifika, kıyafet, onboarding, doğrulama.
3. Her gereksinim için zorunlu/opsiyonel işareti.
4. Dört göz onayı.
5. Pozisyon "aktif" olur. Mevcut çalışanlara, uygun görülenler için "Available" olarak görünür.

### 9.2 Kıyafet türü ekleme

1. Ad ve açıklama (TR/EN).
2. Örnek görsel (kamu malı veya lisanslı; kendi çekimi).
3. Kabul ölçütleri (inceleyici kontrol listesi).
4. Hangi pozisyonlarda zorunlu olduğu.
5. Dört göz onayı.

### 9.3 Quiz yayınlama

1. Soru bankası girişi (her soru için doğru cevap, açıklama).
2. Geçme puanı (varsayılan 70).
3. Tekrar bekleme süresi.
4. Dört göz onayı.

### 9.4 Bildirim şablonu düzenleme

1. Şablon seçimi, değişken alanları (`{ad}`, `{pozisyon}`, `{tarih}`).
2. Önizleme (TR ve EN).
3. Yayın. Geri alma mümkün (önceki sürüm saklanır).

## 10. Raporlar

| Rapor | Sıklık | İçerik | Alıcı |
|---|---|---|---|
| Günlük onay özeti | Günlük | Tip bazlı kuyruk, karar sayısı, SLA | Reviewer lideri |
| SLA raporu | Haftalık | Aşım, ortalama karar süresi | Uygulama sorumlusu |
| Red nedeni analizi | Aylık | Neden kodu dağılımı, inceleyici bazlı | Uygulama sorumlusu, kalite |
| Ayrımcılık denetimi | Aylık | Örneklem, sapma | Hukuk, uygulama sorumlusu |
| Pozisyon doluluğu | Haftalık | Eligible oranı, açık vardiya | Operasyon |
| Denetim özeti | Aylık | Erişim, değişiklik, dışa aktarma | Denetçi |

## 11. Olay yönetimi (incident)

| Seviye | Örnek | Müdahale süresi | Ekip |
|---|---|---|---|
| SEV-1 | Veri sızıntısı, belgenin onaysız gösterilmesi | 30 dk | Uygulama sorumlusu + sysadmin + hukuk |
| SEV-2 | Onay kuyruğu çalışmıyor, rezervasyon hatası | 2 sa | Sysadmin + geliştirme |
| SEV-3 | Bildirimlerde gecikme | 1 iş günü | Geliştirme |
| SEV-4 | Görsel hata | Sonraki sürüm | Geliştirme |

**SEV-1 akışı:**
1. Olay tespit edilir ve acil durum anahtarı değerlendirilir (bölüm 6.3).
2. Etkilenen veri ve kullanıcılar belirlenir.
3. KVKK/GDPR bildirim süresi başlar (**72 saat** iç kural).
4. Düzeltme, kanıt ve denetim kaydı hazırlanır.
5. Kapanış raporu yazılır (kök neden, önleyici aksiyon).

## 12. Kontrol listesi (yayın öncesi)

- [ ] Onaysız belge işveren API'sinde `null` dönüyor mu?
- [ ] Onaysız pozisyonda rezervasyon `409` dönüyor mu?
- [ ] Denetim izi her karar için kayıt üretiyor mu?
- [ ] Denetim kayıtları silinemiyor mu (veritabanı yetkisi)?
- [ ] Kıyafet fotoğrafı EXIF'ten temizlenmiş mi?
- [ ] Belge bağlantıları kısa ömürlü mü (≤ 5 dk)?
- [ ] Red nedenleri zorunlu mu?
- [ ] Dört göz kuralı değişiklik onayında çalışıyor mu?
- [ ] SLA uyarıları test edildi mi?
- [ ] Acil durum anahtarı iki kişi ile çalışıyor mu?

## 13. Açık sorular → MVP kilitleri

1. Yönetim paneli: uygulama sorumlusu + reviewer + EMPLOYER_VERIFIER rolleri (`09` §1).
2. Dış doğrulama sağlayıcı: **MVP yok**; iç kuyruk (`07`).
3. Denetim izi saklama: **5 yıl** (yukarı).
4. Ayrımcılık: beyaz liste red kodları + aylık %5 örneklem (`07` / §4.2).
5. Toplu işlem: yalnızca düşük riskli tipler (C öncelik; FR-ADM-007).
