# 04 - Fonksiyonel Gereksinimler

Her gereksinim benzersiz bir kimliğe sahiptir (FR-...). Kodda ve testlerde bu kimlik referans olarak kullanılmalıdır. Öncelik: **M** (zorunlu), **S** (olması gereken), **C** (olabilir).

Gereksinimlerin ekran karşılıkları için bkz. 05. Akış adımları için bkz. 07.  
> **MVP kararları:** Eski `[KARAR GEREKLİ]` maddeleri `07` *Sabit kararlar* tablosuna referanslanır (D-03).

---

## FR-AUTH: Kimlik doğrulama ve hesap

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-AUTH-001 | Kullanıcı telefon numarası veya e-posta ile kayıt olabilir. | M | Önerilen |
| FR-AUTH-002 | Sistem tek kullanımlık kod (OTP) gönderir ve doğrular. Kod 5 dakika geçerli, 5 denemeden sonra kilitlenir. | M | Önerilen |
| FR-AUTH-003 | Kullanıcı oturumunu cihaz bazında kapatabilir ve tüm cihazlardan çıkış yapabilir. | M | Önerilen |
| FR-AUTH-004 | Rol belirlenir: çalışan, işveren kullanıcısı, yönetici, uygulama sorumlusu. Roller birbirinden bağımsızdır. | M | Önerilen |
| FR-AUTH-005 | Hesap silme talebi oluşturulabilir ve KVKK/GDPR süresi içinde işlenir. | M | Önerilen |

## FR-PRO: Çalışan profili

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-PRO-001 | Profil bölümleri: kişisel bilgi, doğum tarihi, iş deneyimi, eğitim, sertifikalar, beceriler, ilgi alanları, profil fotoğrafı. | M | Video UC-16 ~ UC-18 |
| FR-PRO-002 | Profil gücü (Weak → Strong) tamamlanan adım sayısına göre hesaplanır ve yeşil adımlarla gösterilir. | M | Video `[4:16]` |
| FR-PRO-003 | Profil gücü adımları: doğum tarihi, iş deneyimi, işveren doğrulaması, quiz, profil fotoğrafı, gönüllü kimlik beyanı, beceri değerlendirmesi. | M | Video `[4:16]`–`[4:40]` |
| FR-PRO-004 | Gönüllü kimlik beyanı isteğe bağlıdır. Yasal sınırlar içinde toplanır ve gizli tutulur. | M | Önerilen |
| FR-PRO-005 | Sertifika eklenebilir; zorunlu sertifikalar (ör. alkol sertifikası) pozisyonla ilişkilendirilir. | M | Video `[4:48]`–`[5:04]` |
| FR-PRO-006 | Eğitim bilgisi (okul, bölüm, dönem) eklenebilir. | S | Video `[5:04]` |
| FR-PRO-007 | İş deneyimi kaydı; işveren doğrulaması ("Verify employment") ile onaylanabilir. | S | Video `[4:16]` |

## FR-SHF: Vardiya arama ve listeleme

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-SHF-001 | Vardiyalar bugünden itibaren tarihe göre gruplanarak listelenir. | M | Video `[0:00]` |
| FR-SHF-002 | Her vardiya kartı: pozisyon, saat aralığı, işletme adı, konum, saat ücreti, toplam tutar, durum rozeti (ör. "NEEDS APPROVAL"). | M | Video `[0:00]` |
| FR-SHF-003 | Liste sayfalama ile yüklenir (cursor tabanlı). Aşağı kaydırmada sonraki sayfa yüklenir. | M | Önerilen |
| FR-SHF-004 | Filtreler: pozisyon (çok seçim), vardiya türü (Single, Long-term, Interviews, Anywhere, Paid-backup), saat dilimi (Morning, Afternoon, Evening, Overnight), maksimum mesafe (5–100 mil), tarih aralığı. | M | Video `[1:04]`–`[1:28]` |
| FR-SHF-005 | Ülke geneli görünüm ("View nationwide shifts") mesafe filtresini devre dışı bırakır. | S | Video `[1:28]` |
| FR-SHF-006 | Filtre uygulandığında aktif filtre sayısı gösterilir ve filtreler oturum boyunca korunur. | S | Önerilen |
| FR-SHF-007 | Liste yüklenirken iskelet (skeleton) ekranı gösterilir. | M | Video `[0:08]` |
| FR-SHF-008 | "Set yourself up for success" kartı, oryantasyon materyalleri tamamlanmamışsa gösterilir. | S | Video `[0:00]`, `[1:21]` |
| FR-SHF-009 | "Gold ve üzeri" seviyeye ulaşınca daha yüksek ücretli vardiyalar açılır (rozet ve bilgi kartı). | C | Video `[0:00]` |

## FR-DET: Vardiya detayı ve onay kapısı

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-DET-001 | Detay: gereksinimler (kıyafet listesi), grooming kuralları, yetenek gereksinimleri (ör. uzun süre ayakta durma), görev listesi, ön koşullar. | M | Video `[0:16]`–`[0:24]` |
| FR-DET-002 | Ortalama puan ve yorum sayısı gösterilir (ör. "4.87 (100+ ratings)"). | M | Video `[0:24]` |
| FR-DET-003 | Profesyonel tavsiyeleri listeler ("Helpful" beğenisi, "View all" bağlantısı). | S | Video `[0:32]`–`[0:48]` |
| FR-DET-004 | Konum bilgisi (ör. ücretsiz otopark), sağlık ve güvenlik önlemleri listelenir. | M | Video `[0:40]` |
| FR-DET-005 | İptal politikası rezervasyon öncesi gösterilir ("View policy" bağlantısı ile tam metin). | M | Video `[0:48]` |
| FR-DET-006 | Onay gerektiren vardiyada "Needs approval" paneli ve "Continue" düğmesi gösterilir. Düğme, eksik onay adımına yönlendirir. | M | Video `[0:32]`, `[0:56]` |
| FR-DET-007 | Yeterli onay varsa "Book" (rezerve et) düğmesi aktif olur. | M | Önerilen |
| FR-DET-008 | Yardımcı sohbete ("IW Assistant") bu ekrandan geçiş yapılabilir. | C | Önerilen |

## FR-JOB: İşler ve başvurular

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-JOB-001 | "Open jobs" ve "Applied jobs" sekmeleri. | M | Video `[2:00]` |
| FR-JOB-002 | Başvuru yoksa açıklayıcı boş durum mesajı ("Applications take 1-2 days to appear."). | M | Video `[2:00]` |
| FR-JOB-003 | İş filtreleri: "Show only Interviews", "Show only Easy apply jobs", istihdam türü, yayınlanma tarihi, maksimum mesafe. | M | Video `[2:08]` |
| FR-JOB-004 | "Easy apply" ile tek dokunuşla başvuru. | S | Video `[2:08]` |
| FR-JOB-005 | Başvuru durumu filtresi: "Recent applications", "Past applications". | M | Video `[2:24]` |
| FR-JOB-006 | Başvuru durumu değiştiğinde bildirim gönderilir. | S | Önerilen |

## FR-WRK: Vardiyalarım ve kazanç

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-WRK-001 | "My shifts": yaklaşan rezerve vardiyalar. Boş durum: "No upcoming shifts yet". | M | Video `[2:16]` |
| FR-WRK-002 | Vardiya iptali (24 saat kuralı uyarısı ile). | M | Video `[0:48]` |
| FR-WRK-003 | "Earnings": ay bazlı kazanç özeti, Top Pro puanları, referans kartı, W-2 kartı, işletme katkı kartı. | M | Video `[2:32]` |
| FR-WRK-004 | Top Pro puan hedefi: belirli sayıda vardiya tamamlayınca puan kazanılır (ör. 65 gün içinde 5 vardiya). | S | Video `[2:32]` |
| FR-WRK-005 | Kazanç tutarları tam sayı kuruş olarak hesaplanır; gösterimde para birimi ve bölge biçimi kullanılır. | M | Önerilen |

## FR-ACC: Vardiya erişimi ve pozisyon onayı

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-ACC-001 | Dört durum sayacı: Available, Eligible, Need further review, Not eligible. Her sayaç ilgili listeye bağlanır. | M | Video `[2:40]`–`[2:56]` |
| FR-ACC-002 | Pozisyon durumları: `AVAILABLE` → `APPLIED` → `IN_REVIEW` → `ELIGIBLE` veya `NOT_ELIGIBLE`. `NEEDS_MORE_INFO` durumu ek belge isteğiyle döner. | M | Önerilen (bkz. 06) |
| FR-ACC-003 | Her pozisyon için ortalama saat ücreti gösterilir (ör. "$23.41/hr avg."). | M | Video `[2:48]` |
| FR-ACC-004 | "Required tasks" ekranı, pozisyonun eksik adımlarını (quiz, beceri, belge, sertifika) listeler. | M | Video `[2:40]` |
| FR-ACC-005 | Durum değişikliği anlık bildirimle iletilir ve "Eligible" olunca ilgili vardiyalar açılır. | M | Video `[1:40]` |
| FR-ACC-006 | "Need further review" durumunda çalışana açıklama ve beklenen süre gösterilir. | M | Önerilen |
| FR-ACC-007 | "Not eligible" durumunda sebep (ör. eksik sertifika) ve yeniden başvuru koşulu gösterilir. | M | Önerilen |

## FR-SKL: Beceriler ve doğrulama

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-SKL-001 | Beceri kategorileri ve beceri sayıları listelenir (ör. Beverage service – 22 beceri). | M | Video `[3:44]` |
| FR-SKL-002 | Her beceri için iki doğrulama yolu: telefon değerlendirmesi ve video yükleme. | M | Video `[3:20]`–`[3:28]` |
| FR-SKL-003 | Telefon değerlendirmesi, deneyimin ayrıntılı anlatıldığı görüşmeyi planlar. | M | Video `[3:20]` |
| FR-SKL-004 | Video yükleme: süre ve boyut sınırı, tekrar çekme, ilerleme göstergesi. | M | Önerilen |
| FR-SKL-005 | Tamamlanan doğrulama sayısı "Completed assessments" alanında görünür. | M | Video `[3:12]` |
| FR-SKL-006 | Beceri doğrulamaları yönetici incelemesine düşer (bkz. FR-ADM). | M | Önerilen |

## FR-QZ: Quiz motoru

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-QZ-001 | Quizler pozisyon ve beceri kategorilerine göre gruplanır (ör. Barista, Bartender, Busser, Dishwasher). | M | Video `[4:24]` |
| FR-QZ-002 | Quiz bitince puan ve geçme durumu kaydedilir. Geçme eşiği yapılandırılabilir. | M | Önerilen |
| FR-QZ-003 | Quiz sonucu pozisyon uygunluk kararına girdi olur (bkz. BK-05). | M | Önerilen |
| FR-QZ-004 | Yanlış cevap açıklamaları gösterilir. | S | Önerilen |
| FR-QZ-005 | Quiz yeniden çözme kuralı (ör. 7 gün bekleme) yapılandırılabilir. | C | Önerilen |

## FR-ATT: Kıyafet doğrulaması

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-ATT-001 | Kıyafet türleri listelenir: Black bistro, Black clothes, Business casual, Chef Uniform ve diğerleri (yönetici tanımlar). | M | Video `[5:00]`–`[5:08]` |
| FR-ATT-002 | Her tür için örnek görsel ve açıklama (ör. "Khaki or cotton pants, polo or button down long sleeved shirt..."). | M | Video `[5:08]` |
| FR-ATT-003 | Tam boy fotoğraf kamera veya galeriden yüklenir. | M | Video `[5:12]` |
| FR-ATT-004 | Yükleme öncesi kılavuz gösterilir ("To ensure you can meet shift requirements..."). | M | Video `[5:12]` |
| FR-ATT-005 | Fotoğraf yönetici onayı olmadan işverene gösterilmez (BK-06). | M | Önerilen |
| FR-ATT-006 | Red durumunda neden ve yeniden çekim önerisi gösterilir. | M | Önerilen |
| FR-ATT-007 | Fotoğraf EXIF verisi yüklemede temizlenir. | M | Önerilen |

## FR-ONB: W-2 ve yasal işe alım adımları

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-ONB-001 | "Start onboarding" ile belge toplama adımları başlar. W-2 ABD pazar eklentisi; MVP jenerik checklist (`07` / AKIŞ-20). | M | Video `[5:12]` |
| FR-ONB-002 | Her belge adımı ilerleme göstergesi ile izlenir. | S | Önerilen |
| FR-ONB-003 | Tamamlanan belgeler yönetici incelemesine düşer. | M | Önerilen |

## FR-MSG: Mesajlaşma ve yapay zekâ asistanı

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-MSG-001 | Sohbet listesi: tarih ve okunmamış durumu, filtreler (All, Jobs, Unread). | M | Video `[3:52]` |
| FR-MSG-002 | Yapay zekâ yanıtlarında "This chatbot provides AI-generated responses..." uyarısı her zaman görünür. | M | Video `[3:52]` |
| FR-MSG-003 | Yeni mesaj: kişi arama, yeni grup sohbeti, topluluk oluşturma, bağlantı bulma. | S | Video `[4:00]` |
| FR-MSG-004 | Asistan, vardiya, kıyafet, onay durumu gibi konularda bilgi verir. Hukuki veya tıbbi karar vermez; insana yönlendirir. | M | Önerilen |
| FR-MSG-005 | Asistan konuşmaları yalnızca kullanıcı tarafından silinebilir ve saklama süresi politikası uygulanır. | M | Önerilen |

## FR-NTF: Bildirimler

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-NTF-001 | Bildirim listesi: başlık, kısa metin, zaman (ör. 1m, 3d). | M | Video `[1:40]` |
| FR-NTF-002 | Onay bildirimi metni: "Hi {ad}, good news! You've been approved to work {pozisyon} shifts." | M | Video `[1:40]` |
| FR-NTF-003 | Bildirim türleri: onay, red, eksik belge, vardiya hatırlatma, iptal, mesaj. Her tür için kullanıcı tercihi. | S | Önerilen |
| FR-NTF-004 | Bildirime dokunma, ilgili ekrana doğrudan götürür. | M | Önerilen |

## FR-REF: Referans ve paylaşım

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-REF-001 | "Refer a business" ($150 ödül, ilk vardiya tamamlanınca) ve "Refer a friend" seçenekleri. | M | Video `[1:36]` |
| FR-REF-002 | Her kullanıcının benzersiz referans bağlantısı vardır. | M | Önerilen |
| FR-REF-003 | Ödül durumu (beklemede, kazanıldı, ödendi) izlenir. | S | Önerilen |
| FR-REF-004 | "Contribute now": işletme bilgisi önerme formu. Öneriler yönetici incelemesine düşer. | S | Video `[2:32]` |

## FR-SET: Ayarlar ve profil yönetimi

| ID | Gereksinim | Öncelik | Kaynak |
|---|---|---|---|
| FR-SET-001 | Ayarlar: bildirim tercihleri, dil, gizlilik, hesap silme, çıkış. | M | Önerilen |
| FR-SET-002 | Profil fotoğrafı değiştirme (kalem simgesi). | M | Video `[4:08]` |

## FR-EMP: İşveren paneli (önerilen, bkz. 08)

| ID | Gereksinim | Öncelik |
|---|---|---|
| FR-EMP-001 | İşveren, vardiya ilanı oluşturabilir (pozisyon, saat, ücret, konum, gereksinimler, iptal politikası). | M |
| FR-EMP-002 | İlan yalnızca yönetici onayından sonra yayınlanır. | M |
| FR-EMP-003 | İşveren, başvuran adayların profilini görebilir. Yalnızca onaylanmış belge ve bilgiler gösterilir. | M |
| FR-EMP-004 | İşveren adayı kabul/red eder; red sebebi seçilir. | M |
| FR-EMP-005 | İşveren, çalışanı vardiya sonrası değerlendirir. | M |

## FR-ADM: Yönetim ve uygulama sorumlusu (önerilen, bkz. 09)

| ID | Gereksinim | Öncelik |
|---|---|---|
| FR-ADM-001 | Onay kuyrukları: beceri videosu, kıyafet fotoğrafı, sertifika, işveren ilanı, pozisyon başvurusu. | M |
| FR-ADM-002 | Her kayıt: belge görüntüleme, karar (onay/red/eksik bilgi), not, neden kodu, zaman damgası. | M |
| FR-ADM-003 | Kural ve eşik yönetimi: quiz geçme puanı, pozisyon gereksinimleri, kıyafet türleri. | M |
| FR-ADM-004 | Rol ve yetki yönetimi: kim hangi kuyruğu görür, kim hangi kararı verir. | M |
| FR-ADM-005 | Denetim izi: tüm kararlar ve belge erişimleri kaydedilir, dışa aktarılabilir. | M |
| FR-ADM-006 | SLA takibi: süresi aşan kayıtlar uyarı üretir. | S |
| FR-ADM-007 | Toplu işlem: birden çok kaydı aynı sebeple onaylama/reddetme (yetkiye bağlı). | C |

---

## Kapsam dışı (bu sürümde)

- Ödeme, bordro, vergi hesaplama.
- Video görüşme altyapısı (screening call için dış sağlayıcı).
- İşverenler arası sohbet.
