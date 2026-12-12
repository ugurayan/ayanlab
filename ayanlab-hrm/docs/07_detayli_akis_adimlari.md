# 07 - Detaylı Akış Adımları

Her akış, yapay zekâ kodlama aracının doğrudan uygulayabileceği biçimde adım adım yazılmıştır. Format:

- **Aktör:** Kim yapıyor.
- **Tetikleyici:** Akışı başlatan olay.
- **Ön koşul:** Akıştan önce doğru olması gereken durum.
- **Adımlar:** Sıralı işlemler. `[SİSTEM]` otomatik, `[KULLANICI]` / `[İŞVEREN]` / `[YÖNETİCİ]` insan eylemi.
- **Hata durumları:** Her adım için beklenen davranış.
- **Son durum:** Akış bittiğinde veri ve ekran.
- **Test senaryosu:** Doğrulama için girdi ve beklenen çıktı.
- **TODO eşlemesi:** `TODO.md` maddeleri (uygulama sırası için).

Onay kapıları özellikle vurgulanmıştır. **Kural:** Hiçbir belge, fotoğraf veya sertifika yönetici onayı olmadan işverene gösterilmez; hiçbir çalışan onaysız pozisyona vardiya rezerve edemez.

---

## Sabit kararlar (MVP — 2026-12-03)

`TODO.md` + PRD kapsamına göre açık `[KARAR GEREKLİ]` maddeleri burada kilitlenmiştir. Kod ve testler bu tabloyu esas alır.

| Konu | Karar | Kaynak |
|---|---|---|
| Kimlik doğrulama | Telefon OTP (platform `P0-04`). E-posta OTP opsiyonel ikinci kanal. Resmi kimlik belgesi MVP dışı. | FR-AUTH-*, B1-02, M3-22 |
| Ödeme / bordro / referans ödemesi | **Yok.** Kazanç ve ödül yalnızca görüntü + durum (`pending` / `earned` / `paid_stub`). Ödeme sağlayıcısı sonraki faz. | B1-10, PRD kapsam dışı |
| W-2 | ABD’ye özel form paketleri **pazar eklentisi**. MVP’de jenerik **onboarding belge checklist** (`FR-ONB-*`); W-2 kartı UI’da “yakında / pazar paketi” veya boş adım olarak kalabilir. | FR-ONB, PRD |
| Telefon beceri değerlendirmesi | **İç kuyruk.** Çalışan slot seçer → `skill_assessments(method=phone)` → reviewer görüşme notu girer → `review_items(skill_phone)`. Dış Calendly yok. | FR-SKL-003, B1-06 |
| Video değerlendirme | Platform presigned upload + EXIF/meta temizleme; inceleme `review_items(skill_video)`. | P0-03, B1-06 |
| Pozisyon kataloğu | **Merkezi katalog.** İşveren özel pozisyon ekleyemez; uygulama sorumlusu ekler (dört göz). | 09 §9.1, U2-05 |
| İşveren red nedenleri (beyaz liste) | `REQUIREMENTS_NOT_MET`, `CAPACITY_FULL`, `SCHEDULE_MISMATCH`, `OTHER` (+ zorunlu not). Yasaklı: yaş, etnik köken, din, cinsiyet, gebelik, engellilik. | FR-EMP-014 |
| İşveren iptal cezası | Vardiya başlangıcına ≤24 sa: işveren güven puanı −0.1 (min 1.0). >24 sa: ceza yok. Rezervasyonlu çalışanlara bildirim. | UC-E07 |
| Faturalama | MVP: dönem raporu + CSV. Ödeme/fatura paneli yok. | UC-E09, B1-10 |
| Ekran görüntüsü engeli | MVP’de **yok** (işveren aday fotoğrafı zaten onaylı ve kısa ömürlü URL). | 08 §7 |
| Auto-hire / stop-hiring | İşveren ilanında `hiring_mode`: `manual` \| `auto_matching` \| `selected_workers`. `stop_hiring` → yeni rezervasyon kapalı, mevcut `booked` korunur. | U2-07, M3-24 |
| Oturum | Access + refresh JWT (platform). Hareketsizlik: mobil 30 dk uyarı / 7 gün refresh; web işveren 30 dk. | FR-AUTH-003, checklist §4 |
| Hesap silme | Talep → 30 gün içinde işlenir; açık rezervasyonlar iptal; denetim/ödeme stub kayıtları anonimleşir. | FR-AUTH-005, B1-11, 09 §8.1 |
| Check-in | GPS/QR opsiyonel değil MVP’de: işveren veya sistem, vardiya başlangıç ±15 dk penceresinde `checked_in`; pencere kaçarsa ve tamamlanmazsa `no_show`. | 06 §4.4, FR-EMP-005 |

---

## AKIŞ-01: Çalışan kaydı ve giriş

- **Aktör:** Çalışan
- **Tetikleyici:** Uygulamayı ilk kez açma veya oturum yokken açma.
- **Ön koşul:** Uygulama sürümü minimum sürüm kontrolünü geçmiş olmalı (TR-OBS-006, Q4-03).
- **TODO:** M3-22, B1-02, P0-04

**Adımlar:**
1. `[SİSTEM]` Minimum sürüm kontrolü. Eski sürümse zorunlu güncelleme ekranı gösterilir.
2. `[KULLANICI]` Telefon numarasını girer ve "Devam" der.
3. `[SİSTEM]` Numarayı doğrular (biçim, ülke kodu). Hatalıysa alan altında hata gösterir.
4. `[SİSTEM]` Platform OTP portuna istek atar. Hız sınırı: aynı numaraya 60 sn'de bir, günde en fazla 10.
5. `[KULLANICI]` 6 haneli kodu girer.
6. `[SİSTEM]` Kodu doğrular (geçerlilik 5 dk). 5 yanlış denemeden sonra 15 dk kilitler.
7. `[SİSTEM]` Kullanıcı yoksa hesap oluşturur (`role=worker`, onay kuralı uygulama config’ine göre) ve profil taslağı açar. Varsa oturum açar.
8. `[SİSTEM]` Erişim ve yenileme token'ı üretir, cihazı kaydeder (`X-Client-Type: MOBILE`, `X-App-Id: hrm`).
9. `[SİSTEM]` İlk girişte oryantasyon (kısa tanıtım) ve profil tamamlama yönlendirmesi gösterir.
10. `[SİSTEM]` Header sözleşmesi: sonraki tüm çağrılarda `X-Correlation-Id`, `X-Client-Type`, `X-App-Id`, token’lar (platform checklist §1).

**Hata durumları:**
- Kod süresi dolmuş: "Kodun süresi doldu. Yeni kod gönder." Yeni kod butonu 60 sn sonra aktif.
- Ağ yok: Son başarılı veriyi göster, üstte "Bağlantı yok" şeridi.
- Hesap askıda / silinmiş: "Hesabınıza giriş yapılamıyor." Destek derin bağlantısı.

**Son durum:** Shifts sekmesi (boş veya öneri listesi) veya profil tamamlama.

**Test:** Geçerli OTP → oturum açılır. 5 yanlış deneme → 15 dk kilit, doğru kod bile reddedilir. Header’sız API → 4xx.

---

## AKIŞ-02: Vardiya arama ve filtreleme

- **Aktör:** Çalışan
- **Tetikleyici:** Shifts sekmesini açma veya filtre değiştirme.
- **Ön koşul:** Oturum açık.
- **TODO:** M3-03..M3-05, B1-03

**Adımlar:**
1. `[SİSTEM]` İskelet ekranı gösterir (FR-SHF-007).
2. `[SİSTEM]` Varsayılan sorgu: bugünden itibaren, `published` vardiyalar, tarih sıralı, sayfa boyutu 20. Liste Redis cache’ten okunabilir; yayın/iptalde invalidate (B1-03).
3. `[SİSTEM]` Oryantasyon tamam değilse "Set yourself up for success" kartını gösterir (FR-SHF-008).
4. `[KULLANICI]` Pozisyon filtresini açar, birden çok seçer, "Save" der.
5. `[SİSTEM]` Filtre sayısını çipte gösterir. Listeyi cursor sıfırlanarak yeniden yükler. Filtreler oturum boyunca saklanır (FR-SHF-006).
6. `[KULLANICI]` Vardiya türü, saat dilimi, mesafe ve tarih aralığını seçer.
7. `[SİSTEM]` Her değişiklikte sorguyu yeniler (250 ms gecikmeli, debounce).
8. `[KULLANICI]` Aşağı kaydırır.
9. `[SİSTEM]` Sonraki sayfayı yükler (cursor). Sayfa sonunda "Daha fazla yok" gösterir.
10. `[KULLANICI]` "View nationwide shifts" seçerse mesafe filtresi kaldırılır (FR-SHF-005).

**Hata durumları:**
- Sonuç yok: "Bu filtrelerle vardiya bulunamadı. Filtreleri genişletin." + "Filtreleri temizle".
- Konum izni yok ve mesafe filtresi seçili: Mesafe filtresini devre dışı bırakır, uyarı gösterir ("Mesafe için konum izni gerekli").

**Son durum:** Filtrelenmiş liste, aktif filtre sayısı.

**Test:** Pozisyon "Barista" + Morning → yalnızca bu koşulları karşılayan vardiyalar. "View nationwide shifts" → mesafe filtresi kalkar.

---

## AKIŞ-03: Vardiya detayı ve onay kapısı (kritik)

- **Aktör:** Çalışan
- **Tetikleyici:** Vardiya kartına dokunma.
- **Ön koşul:** Vardiya `published` (veya `filled` ama kapasite doluysa Book pasif).
- **TODO:** M3-06, M3-07, B1-03, B1-04

**Adımlar:**
1. `[SİSTEM]` Vardiya detayını yükler: gereksinimler, grooming, yetenek, görevler, ön koşullar, puan, tavsiyeler, konum, sağlık önlemleri, iptal politikası.
2. `[SİSTEM]` Vardiyanın pozisyonu için `requires_approval` değerini kontrol eder.
3. `[SİSTEM]` Çalışanın ilgili pozisyon durumunu okur (`worker_position_access.state`).
4. **Dal A — `eligible` ise:** "Book" düğmesi aktif. → AKIŞ-04'e geç.
5. **Dal B — `requires_approval` ve durum `eligible` değilse:** Alt sayfa "Needs approval" + "Continue" gösterir (UC-02).
6. `[KULLANICI]` "Continue" der.
7. `[SİSTEM]` Eksik adımları hesaplar (`GET /positions/{id}/requirements`). Sıralı liste: quiz, beceri doğrulama, kıyafet fotoğrafı, sertifika, belge/onboarding.
8. `[KULLANICI]` İlk eksik adımı seçer ve AKIŞ-06 / AKIŞ-07 / AKIŞ-08 / AKIŞ-09 / AKIŞ-20 ile devam eder.
9. `[SİSTEM]` Tüm adımlar tamamlanınca pozisyon `in_review` olur (AKIŞ-05). Yönetici kararından sonra `eligible` olur.
10. `[SİSTEM]` `eligible` olunca bildirim gönderir (FR-ACC-005, AKIŞ-12) ve vardiya "Book" aktif olur.

**Onay kapısı kuralları:**
- Gereksinim sağlanmadan rezervasyon API'si `409 APPROVAL_REQUIRED` döner.
- İstemci UI'da düğmeyi pasif gösterse bile sunucu kararı esastır.

**Hata durumları:**
- Pozisyon `not_eligible`: "Bu pozisyon için uygun değilsiniz. Sebep: {reason}." Yeniden başvuru tarihi (FR-ACC-007).
- Pozisyon `needs_more_info`: Eksik belge listesi ve "Belgeyi yükle".
- Vardiya `filled` / `cancelled`: Book gizli; "Bu vardiya artık müsait değil."

**Son durum:** Vardiya detayı, "Book" aktif veya "Onay bekleniyor".

**Test:**
- `available` + `requires_approval` → "Needs approval", Book pasif, API `409`.
- `eligible` → Book aktif, API `201`.

---

## AKIŞ-04: Vardiya rezervasyonu

- **Aktör:** Çalışan
- **Tetikleyici:** "Book" düğmesi.
- **Ön koşul:** AKIŞ-03 Dal A; ilan `hiring_mode` stop edilmemiş.
- **TODO:** M3-08, B1-03, Q4-01

**Adımlar:**
1. `[KULLANICI]` "Book" der. Onay sayfası: vardiya özeti, iptal politikası (24 saat kuralı), kıyafet hatırlatması.
2. `[KULLANICI]` İptal politikasını kabul eder (zorunlu onay kutusu).
3. `[SİSTEM]` `POST /shifts/{id}/bookings` çağrılır.
4. `[SİSTEM]` Sunucu kontrolleri (06 §7): yayınlanmış mı, dolu mu, çakışma var mı, onay var mı, gereksinimler geçerli mi, `stop_hiring` mi?
5. `[SİSTEM]` Hepsi geçerse `bookings` kaydı `booked` oluşturulur.
6. `[SİSTEM]` Kapasite dolduysa ilan `filled` olur; Redis list cache invalidate.
7. `[SİSTEM]` Hatırlatma planlar (24 sa ve 2 sa önce) → AKIŞ-12.
8. `[SİSTEM]` Başarı ekranı: "Vardiya rezerve edildi" + "Vardiyalarıma git".
9. Auto-hire ilanında bu adım işveren kararı olmadan tamamlanır; manuel ilanda aday önce işveren kuyruğuna düşer (AKIŞ-23) — **MVP kuralı:** `hiring_mode=auto_matching` ise doğrudan `booked`; `manual` ise booking `pending_employer` ara durumu ile oluşturulur, işveren kabulünden sonra `booked`.

**Hata durumları:**
- Yarış koşulu: koşullu güncelleme; diğerine `409 SHIFT_FULL` + benzer vardiya önerisi.
- Çakışma: "Bu saatte başka bir vardiyanız var." + çakışan vardiya adı.
- `stop_hiring`: `409 HIRING_STOPPED`.

**Son durum:** My work > My shifts'te vardiya görünür.

**Test:** Eş zamanlı 2 rezervasyon, kapasite 1 → biri `201`, diğeri `409 SHIFT_FULL`.

---

## AKIŞ-05: Pozisyon başvurusu ve otomatik ön kontrol

- **Aktör:** Çalışan, sistem
- **Tetikleyici:** Pozisyon için "Apply" veya "Manage positions"'dan ekleme.
- **Ön koşul:** Pozisyon `available`.
- **TODO:** M3-11, M3-12, B1-04

**Adımlar:**
1. `[KULLANICI]` Pozisyonu seçer ve başvurur (`POST /positions/{id}/apply`).
2. `[SİSTEM]` Durumu `applied` yapar.
3. `[SİSTEM]` Gereksinimleri kontrol eder (`position_requirements`):
   - Zorunlu quiz geçildi mi? (FR-QZ-002)
   - Zorunlu beceri doğrulaması onaylı mı? (FR-SKL-006)
   - Zorunlu sertifika geçerli mi? (süre)
   - Kıyafet onayı var mı? (BK-06)
   - Zorunlu belgeler / onboarding tamam mı? (FR-ONB-*)
4. **Eksik varsa:** Durum `needs_more_info`. Eksik adım listesi gösterilir.
5. **Eksik yoksa:** Durum `in_review` ve `review_items` (`position_application`) oluşturulur → Kafka `review.item.created`.
6. `[SİSTEM]` Çalışana bildirim: "Başvurunuz alındı. Sonuç genellikle 1–2 gün içinde."
7. → AKIŞ-10 (yönetici kararı).
8. Karar `eligible` / `not_eligible` / `needs_more_info` → sayaçlar güncellenir (FR-ACC-001).

**Hata durumları:**
- Zaten `in_review` / `eligible`: `409 ALREADY_APPLIED`.
- `not_eligible` ve yeniden başvuru tarihi gelmemiş: `403 REAPPLY_NOT_ALLOWED`.

**Son durum:** My work > Shift access sayaçları güncellenir.

**Test:** Quiz ve kıyafet eksik → `needs_more_info`. Tümü tamam → `in_review`.

---

## AKIŞ-06: Quiz çözme

- **Aktör:** Çalışan
- **Tetikleyici:** Profil > Quiz veya "Required tasks" > quiz.
- **Ön koşul:** Quiz pozisyonla ilişkili ve yayınlı.
- **TODO:** M3-14, B1-07, U2-05

**Adımlar:**
1. `[SİSTEM]` Quiz listesini kategoriye göre gösterir (FR-QZ-001).
2. `[KULLANICI]` Bir quiz seçer. Sistem son deneme tarihi ve tekrar bekleme süresini kontrol eder.
3. `[SİSTEM]` Bekleme süresi dolmamışsa: "{tarih} tarihinden sonra tekrar deneyebilirsiniz."
4. `[KULLANICI]` "Başla" der.
5. `[SİSTEM]` Soruları sırayla gösterir. Sınav modunda anlık geri bildirim yok; pratik modunda var (quiz ayarı).
6. `[KULLANICI]` Son soruyu cevaplar ve "Bitir" der.
7. `[SİSTEM]` Puanı hesaplar, `quiz_attempts` kaydı oluşturur.
8. Geçerse: "Quiz tamamlandı" + yeşil onay. Profil gücü güncellenir (AKIŞ-15).
9. Geçmezse: Yanlış cevaplar (FR-QZ-004), tekrar deneme tarihi.
10. Zorunlu adımsa `position_requirements` yeniden değerlendirilir → gerekirse AKIŞ-05 adım 3.

**Hata durumları:**
- Uygulama kapanırsa: Yarıda kalan deneme 30 dk saklanır, "Devam et".
- Ağ kesilirse: Cevaplar yerelde tutulur, bağlantıda gönderilir.

**Test:** Eşik 70, puan 69 → başarısız. 70 → başarılı. Tekrar 7 gün → 6. günde reddedilir.

---

## AKIŞ-07: Beceri doğrulama (telefon veya video)

- **Aktör:** Çalışan, yönetici
- **Tetikleyici:** Beceri detayında "Complete a phone assessment" veya "Upload a video".
- **TODO:** M3-13, B1-06, P0-03

### 7A: Telefon değerlendirmesi (iç kuyruk)

1. `[KULLANICI]` "Complete a phone assessment" seçer.
2. `[SİSTEM]` Uygun zaman dilimlerini gösterir (iç takvim: reviewer çalışma saatleri + 30 dk slotlar; sonraki 7 gün).
3. `[KULLANICI]` Zaman seçer ve onaylar.
4. `[SİSTEM]` `skill_assessments` (`method=phone`, `status=scheduled`) + hatırlatma bildirimi.
5. Görüşme saatinde reviewer not girer (`status=submitted`).
6. `[SİSTEM]` `review_items` (`skill_phone`) kuyruğa girer.
7. Yönetici karar verir → AKIŞ-10.

### 7B: Video yükleme

1. `[KULLANICI]` "Upload a video" seçer.
2. `[SİSTEM]` Kayıt ipuçları (ses, ışık, tüm vücut, 60–120 sn).
3. `[KULLANICI]` Kamerayla çeker veya galeriden seçer.
4. `[SİSTEM]` Tür (mp4, mov), boyut (≤ 200 MB), süre kontrolü.
5. `[SİSTEM]` Platform presign → chunked upload; ilerleme çubuğu.
6. `[SİSTEM]` Arka plan: sıkıştırma, küçük resim, EXIF/meta temizleme, tarama.
7. `[SİSTEM]` `review_items` (`skill_video`) `queued`.
8. Yönetici → AKIŞ-10.

**Hata durumları:**
- Yükleme yarıda: chunk resume.
- Video reddedilir: neden kodu + en fazla 3 yeniden yükleme.
- Slot dolu: alternatif slot listesi.

**Test:** 300 MB → `422 FILE_TOO_LARGE`. 60 sn mp4 → kuyruğa girer. Telefon slot seçimi → `scheduled`.

---

## AKIŞ-08: Kıyafet doğrulaması (fotoğraf)

- **Aktör:** Çalışan, yönetici
- **Tetikleyici:** Profil > Attire > "Verify attire" veya Required tasks > kıyafet.
- **TODO:** M3-15, B1-06, P0-03

**Adımlar:**
1. `[SİSTEM]` Kıyafet türlerini listeler (yönetici tanımlı katalog).
2. `[KULLANICI]` Tür seçer; açıklama + örnek görsel.
3. `[KULLANICI]` "Upload a full body photo" — kılavuz: tam boy, tek kişi, yüz görünür, düz ışık.
4. `[KULLANICI]` "Take photo" veya "Choose from gallery".
5. `[SİSTEM]` Önizleme; "Kaydet" fotoğraf seçilene kadar pasif.
6. `[KULLANICI]` "Kaydet".
7. `[SİSTEM]` EXIF temizler, nesne depolamaya yükler, `attire_submissions` oluşturur.
8. `[SİSTEM]` `review_items` (`attire_photo`). Fotoğraf yalnızca yönetici görür (BK-06).
9. Yönetici → AKIŞ-10.
10. Onay: `worker_position_access` yeniden değerlendirilir.
11. Red: neden + "Yeniden çek" + bildirim (FR-ATT-006).

**Gizlilik:**
- Onay öncesi işveren API’sinde `null`.
- Onaylı fotoğraf yalnızca ilgili vardiya bağlamında; vardiya bitince 30 gün kısıtlı erişim.
- "Fotoğrafımı sil" talebi → KVKK silme kuyruğu (AKIŞ-18 ile uyumlu).

**Test:** Onaysız → işveren `null`. Onaylı → yalnızca ilgili vardiya işvereninde.

---

## AKIŞ-09: Sertifika ve belge yükleme

- **Aktör:** Çalışan, yönetici
- **Tetikleyici:** Profil > Certificates > "+" veya Required tasks > sertifika.
- **Ön koşul:** Oturum açık; sertifika türü katalogda.
- **TODO:** M3-18, B1-06

**Adımlar:**
1. `[KULLANICI]` Sertifika türünü seçer (ör. Alcohol / TIPS).
2. `[KULLANICI]` Belgeyi yükler; düzenlenme ve son geçerlilik tarihini girer.
3. `[SİSTEM]` Tarih kontrolü: son geçerlilik < bugün → reddeder.
4. `[SİSTEM]` Presign upload; `certificates` `pending`; `review_items` (`certificate`).
5. Yönetici → AKIŞ-10.
6. Onay: pozisyon gereksinimleri yeniden değerlendirilir.
7. `[SİSTEM]` Cron: süre dolmadan 30 gün önce ve dolduğunda `expired` + bildirim; ilgili `eligible` → `needs_more_info`.

**Hata durumları:**
- Desteklenmeyen dosya tipi: `422 INVALID_FILE_TYPE` (pdf, jpg, png).
- Boyut > 20 MB: `422 FILE_TOO_LARGE`.

**Son durum:** Profilde onaylı sertifika rozeti.

**Test:** Geçmiş tarih → red. Onay sonrası zorunlu sertifika pozisyonunda `in_review` yolu açılır.

---

## AKIŞ-10: Yönetici onay kararı (ortak akış)

Kıyafet, beceri, sertifika, belge, pozisyon başvurusu, işveren ilanı, işveren doğrulama, referans katkı önerisi.

- **Aktör:** Yönetici (reviewer)
- **Tetikleyici:** Kuyrukta yeni öğe (`review.item.created`).
- **TODO:** U2-03, U2-04, B1-05, P0-07

**Adımlar:**
1. `[SİSTEM]` Önceliğe göre sıralar (SLA, vardiya başlangıcına kalan süre).
2. `[YÖNETİCİ]` "Üstüne al" ile claim. Başka yönetici aynı anda göremez.
3. `[SİSTEM]` Belgeyi kısa ömürlü URL ile gösterir; her görüntüleme `audit_events`.
4. `[YÖNETİCİ]` Kontrol listesini doldurur.
5. `[YÖNETİCİ]` Karar:
   - **Onay:** neden kodu gerekmez; not isteğe bağlı.
   - **Red:** zorunlu neden kodu + not.
   - **Ek bilgi iste:** mesaj şablonu + son tarih → `needs_info`.
   - **Yükselt:** üst yetkili.
6. `[SİSTEM]` `review_decisions` + `audit_events`; Kafka `review.decided`.
7. `[SİSTEM]` Kaynak modül durumu günceller.
8. `[SİSTEM]` Çalışan/işverene bildirim (AKIŞ-12).
9. Claim serbest; öğe kapanır.

**SLA:** Standart 24 sa; vardiya <24 sa ise 4 sa; aşım → `escalated`.

**Hata durumları:**
- Claim 15 dk işlem yok → serbest; karar kaydedilmez.
- Belge açılamıyor → `needs_info` + yeniden yükleme.

**Test:** İki reviewer aynı anda claim → biri `409 ALREADY_CLAIMED`. SLA aşımı → `escalated`.

---

## AKIŞ-11: Vardiya iptali (çalışan)

- **Aktör:** Çalışan
- **Tetikleyici:** My shifts > vardiya > "Cancel".
- **Ön koşul:** Booking `booked` veya `pending_employer` (henüz başlamamış).
- **TODO:** M3-08, B1-03

**Adımlar:**
1. `[SİSTEM]` Başlangıca kalan süreyi hesaplar.
2. >24 sa: "İptal ettiğinizde bir sorun olmaz." Onay.
3. ≤24 sa: Uyarı + View policy; `priority_penalty` açıklaması.
4. `[KULLANICI]` Onaylar.
5. `[SİSTEM]` `cancelled_by_worker`; ≤24 sa ise `priority_penalty=true`.
6. `[SİSTEM]` İşverene bildirim; kapasite açılırsa `filled` → `published`; cache invalidate.
7. `[SİSTEM]` İptal onayı + benzer açık vardiya önerisi.

**Hata durumları:**
- `checked_in` / `completed`: iptal kapalı → `409 CANCEL_NOT_ALLOWED`.

**Test:** 25 sa önce → ceza yok. 23 sa → `priority_penalty=true`.

---

## AKIŞ-12: Bildirim akışı

- **Aktör:** Sistem (+ kullanıcı tercihi)
- **Tetikleyici:** Domain olayı (`review.decided`, `booking.*`, `shift.*`, mesaj).
- **TODO:** M3-20, B1-09, P0-05

**Adımlar:**
1. Olay oluşur (ör. `review.decision.approved`).
2. HRM `notification` tüketir → platform notify portu.
3. `notifications` satırı (in-app).
4. Tercihe göre push / SMS / e-posta.
5. Hata → en fazla 5 deneme, üstel geri çekilme.
6. Kullanıcı dokunursa deep link (FR-NTF-004).
7. Onay metni şablonu: "Hi {ad}, good news! You've been approved to work {pozisyon} shifts." (FR-NTF-002).

**Hata durumları:**
- Push token yok: yalnızca in-app.
- Kullanıcı türü kapalı: kanal atlanır, audit’e yazılmaz hata olarak sayılmaz.

**Test:** Onay kararı → in-app + tercih açıksa push. Deep link → pozisyon erişim ekranı.

---

## AKIŞ-13: Referans (işletme veya arkadaş)

- **Aktör:** Çalışan
- **Tetikleyici:** Üst hediye ikonu / Earnings > Refer.
- **TODO:** M3-21, M3-02

**Adımlar:**
1. `[KULLANICI]` "Refer a business" veya "Refer a friend".
2. `[SİSTEM]` Benzersiz kod + paylaşım URL (`referrals`, `pending`).
3. `[KULLANICI]` Sistem paylaşım sayfası ile paylaşır.
4. Referans olunan işletme kaydolur ve **ilk vardiyasını tamamlar** (`booking.completed`).
5. `[SİSTEM]` Ödül `earned` (BK-09). Tutar UI’da gösterilir; ödeme yok → durum `earned` kalır (ödeme fazında `paid`).
6. Bildirim: "Referans ödülünüz kazanıldı (ödeme yakında)."

**Hata durumları:**
- Kendi kodunu kullanma: `422 SELF_REFERRAL`.
- Aynı işletme ikinci kez: `409 ALREADY_REFERRED`.

**Test:** İlk completed vardiya → `earned`. Self-referral → 422.

---

## AKIŞ-14: Asistan sohbeti

- **Aktör:** Çalışan
- **Tetikleyici:** Messages > Assistant veya vardiya detayından Yardım.
- **TODO:** M3-19

**Adımlar:**
1. `[KULLANICI]` Sohbeti açar.
2. `[SİSTEM]` AI etiketi + uyarı metni her yanıtta (FR-MSG-002).
3. `[KULLANICI]` Soru yazar.
4. `[SİSTEM]` Yalnızca kendi durumunu okur; yanıt üretir.
5. Hukuki / tıbbi / ödeme kararı → destek talebi oluşturur, asistan karar vermez.
6. Konuşma `messages`’a yazılır; kullanıcı silebilir (FR-MSG-005); saklama politikası uygulanır.

**Kural:** Başka kullanıcı verisine erişmez.

**Test:** "Neden onay bekliyorum?" → eksik adım listesi. "İlaç kullanmalı mıyım?" → destek yönlendirme.

---

## AKIŞ-15: Profil gücü hesaplama

- **Aktör:** Sistem
- **Tetikleyici:** Profil alanı / quiz / belge onayı değişimi.
- **TODO:** M3-17

**Adımlar:**
1. Adımlar: doğum tarihi, iş deneyimi, işveren doğrulaması, quiz, profil fotoğrafı, gönüllü kimlik beyanı, beceri değerlendirmesi (FR-PRO-003).
2. `profile_strength = completed / total × 100`.
3. Seviye: 0–29 Weak, 30–59 Medium, 60–84 Good, 85–100 Strong.
4. Profil ekranında yeşil ilerleme çubuğu.

**Test:** 7 adımdan 4’ü → ~57 Medium.

---

## AKIŞ-16: İş ilanları ve Easy apply

- **Aktör:** Çalışan
- **Tetikleyici:** Jobs sekmesi; Open / Applied.
- **Ön koşul:** Oturum açık.
- **TODO:** M3-10, B1-04 (başvuru olayları)

**Adımlar:**
1. `[SİSTEM]` "Open jobs" listesini yükler (iskelet).
2. `[KULLANICI]` Filtreler: Interviews only, Easy apply only, istihdam türü, yayın tarihi, mesafe (FR-JOB-003).
3. `[KULLANICI]` İlan açar veya "Easy apply" (FR-JOB-004).
4. `[SİSTEM]` `POST /jobs/{id}/applications` — Easy apply tek dokunuş; diğerinde kısa form.
5. `[SİSTEM]` Applied jobs’a ekler; boş durumda "Applications take 1-2 days to appear." (FR-JOB-002).
6. Durum değişince bildirim (FR-JOB-006) → AKIŞ-12.
7. Filtre Recent / Past (FR-JOB-005).

**Hata durumları:**
- Çift başvuru: `409 ALREADY_APPLIED`.
- İlan kapalı: `409 JOB_CLOSED`.

**Son durum:** Applied jobs’ta kayıt.

**Test:** Easy apply → Applied’da görünür. Boş Applied → boş durum metni.

---

## AKIŞ-17: Kazanç özeti (görüntü)

- **Aktör:** Çalışan
- **Tetikleyici:** My work > Earnings.
- **Ön koşul:** Oturum açık.
- **TODO:** M3-16, B1-10

**Adımlar:**
1. `[SİSTEM]` `GET /me/earnings?month=` — ay özeti (tam sayı kuruş, FR-WRK-005).
2. Kartlar: dönem kazancı, Top Pro ilerleme (ör. 65 günde 5 vardiya), referans, onboarding/W-2 placeholder, işletme katkı (FR-WRK-003..004).
3. `[SİSTEM]` `completed` booking’lerden tutar toplar; iptal/no-show dahil edilmez.
4. Ödeme butonu **yok**; "Ödemeler sonraki sürümde" bilgi metni.

**Hata durumları:**
- Ay verisi yok: $0 + boş illüstrasyon.

**Test:** 2 completed × $100 → $200.00 (veya yerel biçim). `booked` sayılmaz.

---

## AKIŞ-18: Çıkış ve hesap silme

- **Aktör:** Çalışan (veya işveren kullanıcı)
- **Tetikleyici:** Settings > Sign out / Delete account.
- **TODO:** U2-06, B1-11, FR-AUTH-003/005

### 18A: Çıkış

1. `[KULLANICI]` Bu cihazdan veya tüm cihazlardan çıkış seçer.
2. `[SİSTEM]` Refresh token(ları) iptal; yerel cache temizlenir.
3. Giriş ekranı.

### 18B: Hesap silme

1. `[KULLANICI]` Delete account → uyarı (açık vardiyalar iptal edilir).
2. `[KULLANICI]` OTP veya şifre ile onaylar.
3. `[SİSTEM]` `deletion_requests` (`pending`); açık `booked` → `cancelled_by_worker` (ceza yok, sistem kaynaklı).
4. 30 gün içinde işlenir: PII anonimleştirme; audit satırları kalır.
5. Bildirim: talep alındı / tamamlandı.

**Test:** Silme talebi → rezervasyon iptal + `pending`. Çıkış → API 401.

---

## AKIŞ-19: Profil güncelleme ve fotoğraf

- **Aktör:** Çalışan
- **Tetikleyici:** Profile kalem / bölüm düzenleme.
- **TODO:** M3-17, M3-18, FR-SET-002, FR-PRO-*

**Adımlar:**
1. `[KULLANICI]` Bölüm düzenler (kişisel, deneyim, eğitim, fotoğraf).
2. `[SİSTEM]` `PATCH /me/profile` veya ilgili alt kaynak.
3. Profil fotoğrafı: presign + yükleme; avatar güncellenir (yönetici onayı gerekmez; kıyafet fotoğrafından ayrı).
4. Gönüllü kimlik beyanı isteğe bağlı; gizli tutulur (FR-PRO-004).
5. AKIŞ-15 tetiklenir.

**Test:** Doğum tarihi eklenince profil gücü artar.

---

## AKIŞ-20: Onboarding belge checklist

- **Aktör:** Çalışan, yönetici
- **Tetikleyici:** "Start onboarding" veya Required tasks > onboarding.
- **TODO:** M3-18, FR-ONB-*, B1-06

**Adımlar:**
1. `[SİSTEM]` `GET /me/onboarding` — adım listesi + ilerleme (FR-ONB-002).
2. MVP adımları (jenerik): kimlik doğrulama beyanı, vergi/ödeme stub (bilgi formu, ödeme yok), acil iletişim, isteğe bağlı pazar paketi (W-2) bayrağı kapalıysa gizlenir.
3. `[KULLANICI]` Her adımda belge/form doldurur, yükler.
4. `[SİSTEM]` Adım `submitted` → `review_items` (`onboarding_document`) (FR-ONB-003).
5. Yönetici → AKIŞ-10.
6. Tüm zorunlu adımlar onaylı → onboarding `complete`; pozisyon gereksinimleri yeniden değerlendirme.

**Test:** Bir adım eksik → rezervasyonda BK-04 engeli. Hepsi onaylı → checklist %100.

---

## AKIŞ-21: Check-in, tamamlanma ve no-show

- **Aktör:** İşveren (veya sistem zamanlayıcı), çalışan
- **Tetikleyici:** Vardiya başlangıç penceresi / bitiş.
- **Ön koşul:** Booking `booked`.
- **TODO:** B1-03, B1-08, FR-EMP-005, 06 §4.4

**Adımlar:**
1. `[SİSTEM]` Başlangıç −15 dk: hatırlatma push.
2. `[İŞVEREN]` veya `[SİSTEM]` (işveren onayı kuralı): check-in → `checked_in`.
3. Vardiya bitişinde `[İŞVEREN]` "Vardiyayı tamamladı" → `completed` → kazanç olayına eklenir (AKIŞ-17) + referans dinleyicisi (AKIŞ-13).
4. Başlangıç +15 dk geçti, check-in yok ve işveren "Gelmedi" işaretledi → `no_show`.
5. `[SİSTEM]` Cron: başlangıç + grace geçti, hâlâ `booked` → otomatik `no_show` adayı; işveren 24 sa içinde onaylar veya düzeltir.
6. No-show: çalışan güven/öncelik cezası (`priority_penalty` benzeri skor); bildirim.

**Hata durumları:**
- Erken check-in (>15 dk önce): `409 TOO_EARLY`.
- Çift complete: `409 INVALID_STATE`.

**Test:** Check-in → `checked_in` → complete → `completed` ve earnings’e yansır. No-show → earnings’e yansımaz.

---

## AKIŞ-22: İşveren vardiya ilanı oluşturma ve yayın

- **Aktör:** İşveren (rol: yönetici veya işe alım), sistem yöneticisi (onay)
- **Tetikleyici:** "Yeni ilan" / Create shift wizard.
- **Ön koşul:** İşveren hesabı `approved` (AKIŞ-26).
- **TODO:** U2-01, B1-08, Q4-02, FR-EMP-001..002

**Adımlar:**
1. `[İŞVEREN]` Pozisyon (merkezi katalog), tarih/saat, konum, tür, kapasite, ücret, gereksinim şablonları, iptal politikası, `hiring_mode`.
2. `[SİSTEM]` Çakışma uyarısı (kayda izin; yönetici görür). Ücret aralık uyarısı (FR-EMP-008).
3. `[İŞVEREN]` Önizleme (çalışan görünümü) → "Onaya gönder".
4. `[SİSTEM]` `draft` → `pending_review`; `review_items` (`employer_shift`).
5. Yönetici → AKIŞ-10.
6. Onay → `published` + cache invalidate + işverene bildirim.
7. Red → `draft` + neden; "İlanı düzenle".

**Hata durumları:**
- Onaysız işveren: oluşturma kapalı.
- Görüntüleyici rolü: `403`.

**Test:** Submit → `pending_review`. Admin approve → listede `published` (çalışan AKIŞ-02’de görür).

---

## AKIŞ-23: İşveren aday kabul / red

- **Aktör:** İşveren
- **Tetikleyici:** İlan > aday listesi > Hire / Decline.
- **Ön koşul:** İlan `published`; aday görünür bilgileri yalnızca onaylı (FR-EMP-003).
- **TODO:** U2-02, M3-27, B1-08

**Adımlar:**
1. `[İŞVEREN]` Aday listesini açar (rozettler: Onaylı / Bekliyor / Uygun değil).
2. Aday detayı: onaylı sertifika adı+tarih, onaylı kıyafet (yalnızca bu vardiya), beceri "doğrulandı" rozeti (video yok), puan, vardiya sayısı. Gizli: gönüllü kimlik, doğum tarihi, adres.
3. **Hire:** booking `pending_employer` → `booked` (veya auto zaten booked); bildirim çalışana; kapasite dolunca `filled`.
4. **Decline:** zorunlu beyaz liste nedeni; yasaklı neden API’de `422 FORBIDDEN_REASON`; audit (FR-EMP-015).
5. Her görüntüleme ve karar audit’e yazılır.

**Test:** Hire → çalışan bildirimi + My shifts. Yasaklı neden → 422. Onaysız kıyafet → işverende görünmez.

---

## AKIŞ-24: İşveren ilan iptali ve vardiya sonrası değerlendirme

- **Aktör:** İşveren
- **TODO:** B1-08, FR-EMP-005, UC-E07

### 24A: İlan / vardiya iptali

1. `[İŞVEREN]` İptal → zorunlu sebep.
2. Onay: "Bağlı {n} çalışan bilgilendirilecek." ≤24 sa ceza uyarısı (−0.1 puan).
3. `[SİSTEM]` İlan `cancelled`; booking’ler `cancelled_by_employer`; bildirimler; cache invalidate.

### 24B: Değerlendirme

1. Vardiya `completed` veya `no_show` sonrası 24 sa içinde.
2. `[İŞVEREN]` 1–5 yıldız + isteğe bağlı yorum; veya no-show onayı.
3. `[SİSTEM]` Puan ortalamasını günceller (vardiya detayı FR-DET-002).

**Test:** ≤24 sa iptal → işveren puanı düşer + çalışan bildirimi. 5 yıldız → ortalamaya yansır.

---

## AKIŞ-25: Auto-hire ve stop-hiring

- **Aktör:** İşveren
- **Tetikleyici:** Hiring options / Overview.
- **TODO:** U2-07, M3-24, M3-28

**Adımlar:**
1. `[İŞVEREN]` `hiring_mode` seçer: `manual` | `auto_matching` | `selected_workers` (+ favori listesi).
2. `auto_matching`: `eligible` çalışan Book dediğinde doğrudan `booked` (AKIŞ-04).
3. `selected_workers`: yalnızca davet edilenler Book edebilir; diğerleri `403 NOT_INVITED`.
4. `[İŞVEREN]` Stop hiring → yeni Book `409 HIRING_STOPPED`; mevcut booking’ler korunur.
5. Olaylar: `hiring.stopped` / `hiring.resumed` → push (M3-28).

**Test:** Stop sonrası Book → 409. Resume → Book again 201.

---

## AKIŞ-26: İşveren kaydı ve doğrulama

- **Aktör:** İşveren adayı, yönetici (işveren doğrulayıcı)
- **Tetikleyici:** İşveren kayıt formu.
- **TODO:** B1-08 (employer), 09 §7, UC-E01

**Adımlar:**
1. `[İŞVEREN]` Şirket bilgileri + yetkili kişi; e-posta + telefon OTP (platform).
2. Belge yükleme: vergi / ruhsat (sektöre göre).
3. `[SİSTEM]` `employer_verification` `pending` + `review_items` (`employer_org`).
4. Yönetici → AKIŞ-10 (manuel kayıt kontrolü; harici sicil sorgusu MVP’de yok — reviewer checklist).
5. Onay → ilan oluşturma açılır. Red / needs_info → panelde kart.
6. İhlalde askıya alma: açık ilanlar `closed`; rezervasyonlar bildirilir.

**Test:** Onaysız işveren Create shift → 403. Onay sonrası → AKIŞ-22.

---

## AKIŞ-27: Yapılandırma değişikliği (dört göz)

- **Aktör:** Uygulama sorumlusu + ikinci onaylayıcı
- **Tetikleyici:** Quiz eşiği, kıyafet türü, pozisyon gereksinimi, bildirim şablonu değişikliği.
- **TODO:** U2-05, FR-ADM-003, 09 §6 / §9

**Adımlar:**
1. `[YÖNETİCİ A]` Değişiklik taslağı + etki özeti.
2. `[SİSTEM]` `config_changes` `pending_approval`.
3. `[YÖNETİCİ B]` (farklı kullanıcı) onaylar veya reddeder — SoD.
4. Onay → canlı config; audit; gerekirse bildirim şablonu sürümleme.
5. Acil durum anahtarı: feature flag ile özellik kapatma (Q4-03) — tek yetkili + zorunlu gerekçe, 24 sa içinde ikinci göz.

**Test:** Aynı kullanıcı ikinci onay → 403. İki farklı kullanıcı → config güncellenir.

---

## AKIŞ-28: İşletme katkı önerisi (Contribute)

- **Aktör:** Çalışan, yönetici
- **Tetikleyici:** Earnings > Contribute now.
- **TODO:** FR-REF-004, M3-21

**Adımlar:**
1. `[KULLANICI]` İşletme adı, adres, iletişim formu.
2. `[SİSTEM]` `business_suggestions` `pending` + `review_items` (`business_contribute`).
3. Yönetici → AKIŞ-10.
4. Onay → operasyon takip kaydı (otomatik işveren hesabı oluşturmaz MVP’de).

**Test:** Gönderim → kuyrukta görünür.

---

## AKIŞ-29: Token yenileme ve oturum koruması

- **Aktör:** Sistem (istemci)
- **Tetikleyici:** Access token süresi dolmak üzere / 401.
- **TODO:** B1-02, platform JWT

**Adımlar:**
1. İstemci 401 veya expiry öncesi refresh dener.
2. Platform refresh geçerliyse yeni access (+ rotate refresh).
3. Geçersizse oturum kapat → AKIŞ-01.
4. Tüm isteklerde `X-Correlation-Id` korunur / yeniden üretilir.

**Test:** Access expired + geçerli refresh → sessiz yenileme. İkisi de geçersiz → login.

---

## AKIŞ-30: Favori çalışan ve tekrar davet (olabilir)

- **Aktör:** İşveren
- **Tetikleyici:** Önceki çalışanlara "Tekrar davet et".
- **Öncelik:** C (FR-EMP-011)
- **TODO:** M3-24 ile birlikte

**Adımlar:**
1. Liste: yalnızca `eligible` + daha önce `completed` olanlar.
2. Davet → `selected_workers` kümesine ekleme + bildirim.
3. Kabul → favoriler listesi.

**Test:** `not_eligible` listede görünmez.

---

## Akış bağımlılık haritası

```
AKIŞ-01 Giriş ──► AKIŞ-29 Token
   ├─► AKIŞ-02 Arama ──► AKIŞ-03 Detay
   │         ├─ eligible ──► AKIŞ-04 Book ──► AKIŞ-21 Check-in/Complete
   │         │                  ├─► AKIŞ-11 İptal (çalışan)
   │         │                  └─► AKIŞ-17 Earnings / AKIŞ-13 Referans
   │         └─ değil ──► eksik adımlar
   │                ├─ AKIŞ-06 Quiz
   │                ├─ AKIŞ-07 Beceri
   │                ├─ AKIŞ-08 Kıyafet
   │                ├─ AKIŞ-09 Sertifika
   │                ├─ AKIŞ-20 Onboarding
   │                └─ AKIŞ-05 Başvuru ──► AKIŞ-10 ──► AKIŞ-12
   ├─► AKIŞ-16 Jobs
   ├─► AKIŞ-14 Asistan / AKIŞ-19 Profil ──► AKIŞ-15
   ├─► AKIŞ-18 Silme/Çıkış
   └─► AKIŞ-13 / AKIŞ-28 Referans & katkı

İşveren:
AKIŞ-26 Doğrulama ──► AKIŞ-22 İlan ──► AKIŞ-10 ──► published
   ├─► AKIŞ-25 Hiring mode
   ├─► AKIŞ-23 Hire/Decline
   ├─► AKIŞ-24 İptal / değerlendirme
   └─► AKIŞ-30 Davet

Yönetim:
AKIŞ-10 Kuyruk · AKIŞ-27 Config (dört göz)
```

## Ekran karşılığı

| Akış | Ekran (05 / 08 / 09) | Video karesi / not |
|---|---|---|
| AKIŞ-01 | Giriş (mobil) | — |
| AKIŞ-02 | S-01, S-02, S-08–S-10 | kare_001, kare_009, kare_065, kare_089 |
| AKIŞ-03 | S-03–S-07 | kare_017, kare_033, kare_057 |
| AKIŞ-04 / 11 | S-03, My shifts | Book / Cancel |
| AKIŞ-05 | S-18, S-19 | kare_161, kare_169 |
| AKIŞ-06 | S-29, S-30 | kare_257, kare_265 |
| AKIŞ-07 | S-22–S-24 | kare_193, kare_209, kare_217 |
| AKIŞ-08 | S-36, S-37 | kare_305, kare_313 |
| AKIŞ-09 | S-34, S-35 | kare_297, kare_305 |
| AKIŞ-10 | 09 kuyruk ekranları | — |
| AKIŞ-12 | Bildirim listesi | kare ~ onay metni |
| AKIŞ-13 | S-11 | kare_097 |
| AKIŞ-14 | S-26, S-27 | kare_233, kare_241 |
| AKIŞ-15 / 19 | Profile | kare ~4:16 |
| AKIŞ-16 | Jobs Open/Applied | kare ~2:00 |
| AKIŞ-17 | Earnings | kare ~2:32 |
| AKIŞ-18 | Settings | — |
| AKIŞ-20 | Onboarding | S-04 prerequisites |
| AKIŞ-21–25 | 08 E-05–E-09, staffing mobile | — |
| AKIŞ-26–27 | 09 işveren doğrulama / config | — |
| AKIŞ-28 | Contribute | Earnings kartı |

## TODO çapraz referans (özet)

| TODO | Akışlar |
|---|---|
| M3-02..09 | 02, 03, 04, 11, 12, 13 |
| M3-10..16 | 05–09, 16, 17, 07, 08 |
| M3-17..22 | 14, 15, 18, 19, 01, 20 |
| M3-23..28 | 22–25, 30 |
| U2-01..07 | 10, 22–25, 27 |
| B1-02..11 | 01, 03–12, 17, 18, 21–23 |
| P0-03..07 | 07, 08, 09, 12, 10 |
| Q4-01..03 | 04, 22, 01, 27 |
