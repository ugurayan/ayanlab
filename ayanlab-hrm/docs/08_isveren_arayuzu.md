# 08 - İşveren Arayüzü

**Kaynak:** Videoda yok. Bu doküman önerilen tasarımdır. Çalışan uygulamasındaki onay kapıları, pozisyon sayaçları ve iptal politikası gibi kavramlardan türetilmiştir. Ürün ekibi tarafından doğrulanmalıdır.

> **MVP kararları:** İşveren akış kilitleri `07` *Sabit kararlar* + AKIŞ-22..27 (D-03).

Platform: Web (masaüstü öncelikli, tablet uyumlu). Dil: TR/EN.

---

## 1. Amaç ve kullanıcılar

İşveren arayüzü, işletmelerin vardiya ilanı açmasını, adayları değerlendirmesini ve çalışan performansını takip etmesini sağlar.

| Rol | Yetki |
|---|---|
| İşveren yöneticisi | Tüm ilan, aday ve ayar işlemleri. Kullanıcı davet eder. |
| İşe alım uzmanı (recruiter) | İlan oluşturur, aday seçer. Ödeme ve ayar değiştiremez. |
| İşveren görüntüleyici | Yalnızca okuma. |

## 2. Kullanım senaryoları (işveren)

### UC-E01: İşveren kaydı ve doğrulama
- **Aktör:** İşveren yöneticisi
- **Akış:** Şirket bilgileri (ad, vergi no, adres, sektör) → yetkili kişi doğrulaması (e-posta + telefon OTP) → belge yükleme (vergi levhası, işletme ruhsatı, gerekiyorsa alkol lisansı) → yönetici onayı → "Onaylı işveren" durumu.
- **Kural:** Onaylanmamış işveren ilan yayınlayamaz.

### UC-E02: Vardiya ilanı oluşturma
- **Aktör:** İşe alım uzmanı
- **Akış:** Pozisyon seçimi (kataloğdan) → tarih ve saat (başlangıç, bitiş) → konum (adres, mesafe hesabı için koordinat) → vardiya türü (Single, Long-term, Interview, Anywhere, Paid-backup) → saat ücreti ve toplam tutar (otomatik hesap) → kapasite (kaç kişi) → gereksinimler (kıyafet türü, grooming, yetenek, görev listesi, ön koşullar) → iptal politikası seçimi → önizleme → "Onaya gönder".
- **Kural:** İlan, yönetici onayı olmadan yayınlanmaz (FR-EMP-002).
- **Kural:** Gereksinimler, pozisyon kataloğundaki standart şablondan gelir. İşveren ek kural ekleyebilir ama yönetici onayı gerekir.

### UC-E03: İlan durumu takibi
- **Aktör:** İşe alım uzmanı
- **Durumlar:** Taslak → Onay bekliyor → Yayında → Dolu → İptal → Kapandı.
- **Gösterim:** Her ilan için kapasite (ör. 2/5), başvuran sayısı, onaylı aday sayısı, son başvuru tarihi.

### UC-E04: Aday listesi ve inceleme
- **Aktör:** İşe alım uzmanı
- **Akış:** İlanı açar → aday listesi (yalnızca yönetici onaylı bilgiler) → aday profili: ad, pozisyon uygunluğu, ortalama puan, tamamlanmış vardiya sayısı, onaylı sertifikalar, onaylı kıyafet fotoğrafı (**yalnızca bu vardiya için ve yalnızca onaylıysa**), beceri doğrulama durumu (onaylı/beklemede bilgisi, videonun kendisi değil).
- **Kural:** Onaylanmamış belge, fotoğraf, video ve sertifika işverene gösterilmez (BK-06). Yerine "Onay bekliyor" rozeti gösterilir.
- **Kural:** Kişisel veri (doğum tarihi, kimlik bilgisi, gönüllü kimlik beyanı) gösterilmez.

### UC-E05: Aday kabul veya red
- **Aktör:** İşe alım uzmanı
- **Akış:** Aday → "Kabul et" veya "Reddet". Red için zorunlu neden seçimi (ör. "Gereksinimleri karşılamıyor", "Kapasite dolu", "Diğer" + not). Seçim kişisel veri içermez.
- **Sonuç:** Çalışana bildirim (red nedeni genel ifadeyle).
- **Kural:** Ayrımcılık karşıtlığı: Red nedenleri yalnızca iş gereksinimlerine dayanabilir. Beyaz liste (`07`): `REQUIREMENTS_NOT_MET`, `CAPACITY_FULL`, `SCHEDULE_MISMATCH`, `OTHER` (+ zorunlu not). Yasak: yaş, etnik köken, din, cinsiyet, gebelik, engellilik.

### UC-E06: Vardiya sonrası değerlendirme
- **Aktör:** İşe alım uzmanı
- **Akış:** Vardiya bittikten sonra (ör. 24 saat içinde) → çalışanı 1–5 yıldız ve isteğe bağlı kısa yorum ile değerlendirir → "Gelmedi" (no-show) veya "Vardiyayı tamamladı" işaretler.
- **Kural:** Değerlendirme çalışanın ortalama puanını etkiler (BK-08). Yorumlar yönetici moderasyonuna düşer.

### UC-E07: İptal yönetimi
- **Aktör:** İşe alım uzmanı
- **Akış:** İşveren vardiya iptali yapar → sebep seçimi → bağlı çalışanlara bildirim → ilan tekrar açılır veya "kapat".
- **Kural:** Son 24 saatte işveren iptali, güven puanını −0.1 düşürür (min 1.0) (`07` Sabit kararlar / AKIŞ-24A).

### UC-E08: Çalışan ekibi ve tekrar eden vardiyalar
- **Aktör:** İşe alım uzmanı
- **Akış:** Son çalışılan çalışanlara "Tekrar davet et" (yalnızca uygun ve onaylı çalışanlar listelenir) → kabul edilen çalışanlar "Favoriler" listesine eklenir.

### UC-E09: Faturalama ve raporlar
- **Aktör:** İşveren yöneticisi
- **Akış:** Dönem seçimi → vardiya sayısı, toplam saat, toplam tutar, iptal kayıtları → CSV/PDF dışa aktarma.
- **Kapsam:** MVP'de yalnızca dönem raporu + CSV (`07`); ödeme/fatura paneli yok.

### UC-E10: Kullanıcı ve yetki yönetimi
- **Aktör:** İşveren yöneticisi
- **Akış:** Kullanıcı davet (e-posta) → rol atama (yönetici, işe alım uzmanı, görüntüleyici) → devre dışı bırakma.

### UC-E11: Destek ve şikâyet
- **Aktör:** İşe alım uzmanı
- **Akış:** Çalışanla ilgili şikâyet formu (olay tarihi, vardiya, açıklama, ek) → yönetici incelemesi → geri bildirim.

---

## 3. Ekran listesi

| No | Ekran | Açıklama |
|---|---|---|
| E-01 | Giriş / davet kabul | E-posta + şifre veya OTP. Davetle katılım. |
| E-02 | Kayıt ve işveren doğrulama | Şirket formu, belge yükleme, durum sayfası. |
| E-03 | Ana panel | Açık ilanlar, bekleyen adaylar, onay durumu, uyarılar. |
| E-04 | İlan listesi | Sekmeler: Taslak, Onay bekliyor, Yayında, Dolu, Kapandı. Filtre (tarih, pozisyon). |
| E-05 | İlan oluşturma sihirbazı | Adım adım form (UC-E02). |
| E-06 | İlan detayı | Özet, kapasite, başvuranlar, aday listesi, geçmiş. |
| E-07 | Aday listesi | Tablo: ad (kısaltılmış), pozisyon uygunluğu, puan, durum. Toplu işlem. |
| E-08 | Aday profili (kısıtlı) | Yalnızca onaylı bilgiler. Kabul/red düğmeleri. |
| E-09 | Red nedeni modalı | Zorunlu neden seçimi. |
| E-10 | Vardiya değerlendirme | Yıldız, yorum, no-show işareti. |
| E-11 | Takvim görünümü | Haftalık/aylık vardiya ve doluluk. |
| E-12 | Raporlar | Dönem seçimi, tablo, dışa aktarma. |
| E-13 | Ekip ve roller | Kullanıcı listesi, davet, rol değiştirme. |
| E-14 | Şirket ayarları | Adres, iletişim, iptal politikası şablonları, bildirim tercihleri. |
| E-15 | Destek / şikâyet | Form ve geçmiş talepler. |
| E-16 | Bildirimler | Aday başvurusu, onay sonucu, iptal, değerlendirme hatırlatması. |

## 4. Önemli ekran akışları

### 4.1 Yeni vardiya ilanı (E-05)
1. Pozisyon seç (katalogdan, arama ile).
2. Tarih ve saat. Çakışma kontrolü (aynı konumda aynı zamanda başka ilan var mı?).
3. Konum: adres girilir, harita üzerinde doğrulanır.
4. Kapasite ve ücret. Ücret, pozisyonun asgari ücret kuralına göre uyarı verir (ör. "Bu pozisyon için önerilen aralık: ...").
5. Gereksinimler: Kıyafet türü (katalogdan), grooming şablonu, yetenek, görev listesi. Her biri onaylı şablondan; özel metin için yönetici onayı uyarısı.
6. İptal politikası seç.
7. Önizleme (çalışanın göreceği şekilde). "Çalışan ekranında bu şekilde görünecek."
8. "Onaya gönder" → durum: Onay bekliyor. İşverene "Yönetici incelemesi 24 saat içinde" bilgisi.
9. Onaylanınca bildirim, ilan yayınlanır.

### 4.2 Aday inceleme (E-07 → E-08)
1. İlan seç → aday listesi açılır.
2. Her adayın yanında durum rozeti: **Onaylı**, **Onay bekliyor** (aday var ama uygunluk tamamlanmamış), **Uygun değil** (sadece sebep genel).
3. Adayı aç → yalnızca onaylı bilgiler gösterilir.
4. Kabul veya red. Red → E-09 modalı.
5. Kabul edilen aday, çalışana "Kabul edildi" bildirimi ile gider.

**Görünürlük kuralları:**
- Kıyafet fotoğrafı: Onaylıysa ve yalnızca bu vardiya için gösterilir. Diğer durumda "Onaylı kıyafet yok" metni.
- Beceri videosu: İşveren göremez. Yalnızca "Beceri doğrulandı" rozeti.
- Sertifika: Onaylıysa ad ve geçerlilik tarihi.
- Gönüllü kimlik beyanı, doğum tarihi, adres: Gösterilmez.

### 4.3 İlan iptali (E-06)
1. "İptal et" → sebep seçimi zorunlu.
2. Onay penceresi: "Bağlı {n} çalışan bilgilendirilecek."
3. Son 24 saat içindeyse ceza uyarısı.

## 5. Gereksinimler (işveren)

| ID | Gereksinim | Öncelik |
|---|---|---|
| FR-EMP-001 | İlan oluşturma (UC-E02), şablon kullanımı | M |
| FR-EMP-002 | İlan, yönetici onayı olmadan yayınlanmaz | M |
| FR-EMP-003 | Aday profili yalnızca onaylı bilgileri gösterir | M |
| FR-EMP-004 | Kabul/red, red için zorunlu neden | M |
| FR-EMP-005 | Vardiya sonrası değerlendirme ve no-show | M |
| FR-EMP-006 | İlan durum makinesi (bkz. 06 bölüm 4.3) | M |
| FR-EMP-007 | Çakışma kontrolü (aynı konum ve zaman) | S |
| FR-EMP-008 | Ücret uyarıları (önerilen aralık) | S |
| FR-EMP-009 | Rol bazlı erişim (yönetici, işe alım uzmanı, görüntüleyici) | M |
| FR-EMP-010 | Raporlama ve CSV/PDF dışa aktarma | S |
| FR-EMP-011 | Favori çalışan listesi ve tekrar davet | C |
| FR-EMP-012 | Takvim görünümü | S |
| FR-EMP-013 | Şikâyet bildirimi | S |
| FR-EMP-014 | Ayrımcılık karşıtı red nedeni filtresi | M |
| FR-EMP-015 | İşveren denetim izi (kim neyi ne zaman yaptı) | M |

## 6. Hata ve boş durumlar

| Durum | Davranış |
|---|---|
| İşveren onaysız | Ana panelde "Hesabınız inceleniyor" kartı, ilan oluşturma kapalı. |
| Aday yok | "Henüz başvuru yok. İlanı paylaşmak için bağlantı kopyalayın." |
| Onay bekleniyor | "Yönetici incelemesi sürüyor. Tahmini süre: 24 saat." |
| Yönetici reddetti | Red nedeni, düzenleme için "İlanı düzenle" düğmesi. |
| İlan çakışması | Uyarı, ama kaydetmeye izin verilir (yönetici onayında karar). |

## 7. Güvenlik ve gizlilik (işveren)

- İşveren verisi kiracı (tenant) bazında izole edilir.
- Aday verisi yalnızca ilgili ilanla bağlantılıysa görünür. Liste dışarı aktarımında kişisel veri maskelenir (ör. "A. Y.").
- Oturum zaman aşımı: 30 dk hareketsizlik.
- Her aday görüntüleme ve karar denetim izine yazılır (FR-EMP-015).
- Ekran görüntüsü engelleme (mobil): MVP'de **yok** (`07`).

## 8. Ekranlar için kısa tasarım notları

- Renk ve tipografi çalışan uygulamasıyla tutarlı olsun (ana mavi aksiyon rengi, yeşil başarı, kırmızı uyarı).
- Durum rozetleri: Onaylı (yeşil), Onay bekliyor (sarı), Reddedildi/Uygun değil (kırmızı), Taslak (gri).
- Tablo üstünde toplu işlem çubuğu (seçilenleri kabul et / reddet, yetkiye bağlı).
- Her karar onayında "Geri al" değil, "Düzeltme talebi" (yönetici incelemesine yeniden gönderme).

## 9. Açık sorular → MVP kilitleri

1. Pozisyon kataloğu: **yalnızca merkezi** (`07`).
2. Ödeme/fatura paneli: **yok**; rapor yeterli (`07` / UC-E09).
3. Aday değerlendirme için işveren kendi mülakatını (video) yapabilir mi?
4. Çok şubeli işveren için şube hiyerarşisi gerekli mi?
5. İşverenin çalışan verilerini dış sistemlere (bordro) aktarması gerekli mi?
