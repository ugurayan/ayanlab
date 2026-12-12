# 01 - Kullanım Senaryoları (Çalışan / İşçi Uygulaması)

Zaman damgaları `[dakika:saniye]` biçimindedir ve ekran görüntüsü dosyasına karşılık gelir (`kare_NNN.jpg`, NNN = toplam saniye + 1).

Aktörler:
- **Çalışan (İşçi):** Vardiya arayan, başvuran, vardiya çalışan kişi.
- **Sistem:** Onay, eşleştirme ve bildirim üreten arka plan.
- **Yönetici / Onaylayıcı:** Başvuruyu ve belgeyi inceleyen iç ekip (bkz. 09).
- **İşveren:** Vardiya ilanı açan işletme (bkz. 08).

---

## UC-01: Vardiyaları listeleme ve tarihe göre görme `[0:00]`

- **Ekran:** Vardiyalar (Shifts) sekmesi, "Find shifts".
- **Ön koşul:** Çalışan giriş yapmış.
- **Ana akış:**
  1. Çalışan Shifts sekmesini açar.
  2. Sistem bugünden itibaren vardiyaları tarihe göre gruplar (ör. "Thursday, Dec 3").
  3. Her vardiya kartında: pozisyon adı, saat aralığı, işletme adı, konum (şehir/ilçe), saat ücreti ve toplam tutar, ayrıca "NEEDS APPROVAL" rozeti gösterilir.
- **Alternatif akış:** Veri yüklenirken iskelet (skeleton) yükleme ekranı gösterilir `[0:08]`.
- **Kabul kriterleri:** Kartlarda saat ücreti ve toplam kazanç ayrı görünür. Onay gerektiren vardiyalar kilit ikonu ve rozetle işaretlenir.

## UC-02: Onay gerektiren vardiyayı görüntüleme ve onay kapısıyla karşılaşma `[0:16]`–`[0:56]`

- **Ekran:** Vardiya detayı, "Needs approval" alt paneli.
- **Ana akış:**
  1. Çalışan bir vardiyaya dokunur.
  2. Detayda sırasıyla şunları görür: gereksinimler (ör. siyah gömlek, siyah pantolon, siyah ayakkabı), "Grooming restrictions" (tırnak, takı, saç, hijyen kuralları), "Abilities" (ör. uzun süre ayakta durabilme), "Job duties" (görev listesi), "Prerequisites" (ön koşullar: W-2 onboarding, başarı rehberi, kıyafet yükleme, kimlik doğrulama, koçla çağrı).
  3. Alt kısımda **"Needs approval - Take a screening call to unlock advanced positions" / "Continue"** düğmesi bulunur.
- **Kabul kriterleri:**
  - Onay gerektiren vardiyada rezervasyon düğmesi pasif veya "Continue" ile onay akışına yönlendirir.
  - Kurallar ve ön koşullar, işverenin tanımladığı şablondan gelir (bkz. 06 ve 08).
- **Puan ve tavsiye:** Ortalama puan (ör. 4.87, 100+ oy) ve profesyonellerin tavsiyeleri (ör. "Michelle A." yorumu) gösterilir. Her yorumda "Helpful" beğenisi vardır. "View all 50 advice" ile tüm yorumlar açılır.

## UC-03: İşletme bilgisi, sağlık ve güvenlik önlemlerini inceleme `[0:32]`–`[0:48]`

- **Ekran:** Vardiya detayının alt bölümleri.
- **Bilgiler:** Konum ve ücretsiz otopark bilgisi, "Health safety measures" (Covid-19 aşı gereksinimi, koruyucu ekipman, düzenli dezenfeksiyon, personel eğitimi), ön koşullar ve puan.
- **Politika:** "Policy and terms" bölümünde iptal kuralı yer alır: **vardiya başlangıcından 24 saat içinde iptal edilirse öncelikli erişim kaybedilebilir.** Ayrıca "View policy" bağlantısı vardır.
- **Kabul kriterleri:** İptal kuralı, rezervasyon onayından önce görünür olmalıdır.

## UC-04: Vardiya arama filtreleri `[1:04]`–`[1:28]`

- **Ekran:** Pozisyon filtresi, vardiya türü filtresi, gelişmiş filtre (saat aralığı, mesafe, tarih aralığı).
- **Ana akış:**
  1. Çalışan üst çubuktaki "All positions" ile pozisyon seçer (çok seçimli liste, ör. Banquet Captain, Barista, Bartender, Line Cook, Warehouse Lead vb.). **Save** ile uygulanır.
  2. "All shift types" ile tür seçer: Single (tek gün), Long-term (uzun dönem), Interviews (mülakat), Anywhere (her yer), Paid-backup (ücretli yedek).
  3. Gelişmiş filtre ile: saat dilimi (Morning 5–12, Afternoon 12–5, Evening 5–10, Overnight 10 PM–5 AM), maksimum mesafe (5, 10, 15, 25, 50, 100 mil), tarih aralığı. "View nationwide shifts" ile ülke geneli görünüm açılır.
- **Kabul kriterleri:** Filtre sayısı (ör. "Filter" simgesinin yanındaki sayı) görünür. Filtreler oturum boyunca korunur.

## UC-05: Bildirimleri görüntüleme (onay bildirimleri) `[1:40]`

- **Ekran:** Bildirimler.
- **Örnek içerik:** "Hi Ugur, good news! You've been approved to work Data Collector shifts." gibi, pozisyon bazlı onay bildirimleri, zaman damgası (1m, 3d).
- **Ana akış:** Çalışan bildirime dokunduğunda ilgili pozisyonun "Shift access" durumuna yönlendirilir (bkz. UC-10).

## UC-06: İş ilanlarını ve başvuruları takip etme `[1:52]`–`[2:08]`

- **Ekran:** Jobs (İşler) sekmesi: "Open jobs" ve "Applied jobs".
- **Ana akış:**
  1. Çalışan Jobs sekmesine girer.
  2. "Open jobs" açık ilanları, "Applied jobs" yaptığı başvuruları gösterir.
  3. Başvuru yoksa: "No applications yet. Applications take 1-2 days to appear." mesajı gösterilir.
- **Filtre (Filter jobs):** "Show only Interviews", "Show only Easy apply jobs" anahtarları; istihdam türü (Full-Time, Part-Time, Contract); yayınlanma tarihi (Any time, Last 24 hours, 3, 7, 14 gün); maksimum mesafe (<20 mil, <30 mil).

## UC-07: Başvuru durumunu filtreleme `[2:24]`

- **Ekran:** Filter applications.
- **Seçenekler:** "Recent applications" (son başvurular) veya "Past applications" (geçmiş başvurular).

## UC-08: Vardiyalarım (My work / My shifts) `[2:16]`

- **Ekran:** My work > My shifts.
- **Boş durum:** "No upcoming shifts yet. Once you book a shift, you'll see it here."
- **İçerik:** Rezerve edilmiş yaklaşan vardiyalar. "Make the most of your shifts" bilgilendirme kartı ve "See how" bağlantısı.

## UC-09: Kazançları görüntüleme ve kazanç teşvikleri `[2:32]`

- **Ekran:** My work > Earnings.
- **Ana bileşenler:**
  - Ay sonu kazanç özeti (görünür kısım; videoda sadece kart kısmı var).
  - **Top Pro puanları:** "Work 5 shifts ... within 65 days" hedefi ve "Earn 50 Top Pro points" düğmesi.
  - **Refer businesses:** İşletme yönlendirme ödülü ($150, ilk vardiya tamamlanınca).
  - **Unlock W-2 shifts:** Kağıt işlemleri tamamlanınca W-2 vardiyalarına erişim.
  - **Help us bring you more shifts:** Çalışanın işletme bilgisi paylaşması ("Contribute now").
- **Kabul kriterleri:** Teşvik kartları kişiye özeldir ve tamamlanma durumuna göre güncellenir.

## UC-10: Vardiya erişimini (Shift access) ve pozisyonları yönetme `[2:40]`–`[3:04]`

- **Ekran:** My work > Shift access.
- **Durum sayaçları:**
  - **Available** (erişilebilir pozisyon, ör. 31)
  - **Eligible** (uygun, ör. 22)
  - **Need further review** (ek inceleme gerekli, ör. 0)
  - **Not eligible** (uygun değil, ör. 0)
- **Ana akış:**
  1. Çalışan sayıya dokunur (ör. "Eligible 22").
  2. Pozisyon listesi açılır (ör. Prep Cook $23.41/saat ortalama, Runner $26.01, Security $21.54, Sous Chef / Kitchen Manager, VIP Event Server, Warehouse Associate - Intermediate $22.98, Warehouse Lead).
  3. "Required tasks" düğmesi, bir pozisyonu açmak için gerekli adımları listeler.
- **Kabul kriterleri:**
  - Durum sayıları sunucudan gerçek zamanlı gelir.
  - "Need further review" içinde bekleyen kayıtlar "No applications need action right now." (aksiyon gerektiren yok) gibi boş durum mesajı gösterebilir.
  - Bir pozisyon sadece "Eligible" durumdaysa vardiya rezerve edilebilir.

## UC-11: Pozisyon yönetimi (Manage positions) `[2:56]` ve `[4:40]`

- **Ekran:** "Manage positions" ve "My positions".
- **Açıklama:** "Explore, manage and get approved for positions that match your skills." (Becerilerinize uyan pozisyonları keşfedin, yönetin ve onay alın.)
- **Ana akış:** Çalışan yeni pozisyon ekler, mevcut pozisyonu kaldırır veya onay için başvurur. Yeni başvuru, ilgili yeterlilik adımlarını tetikler (UC-13, UC-14).

## UC-12: İlgi alanlarını yönetme `[3:04]`

- **Ekran:** "My interests" bölümü. Örnek: "General Labor" etiketi. "Edit" ile düzenlenir.
- **Kural:** İlgi alanları, pozisyon önerilerinde ve filtre sıralamasında kullanılır.

## UC-13: Becerileri (skills) gösterme ve beceri ekleme `[3:12]`–`[3:36]`, `[3:44]`

- **Ekran:** My skills, Skills listesi, Beverage service detayı.
- **Kategoriler (örnek):** Beverage service (22 beceri), Cleaning and maintenance (47), Dining and customer service (15), Entry-level operations (49), Event management and customer engagement (17), Retail and merchandising (8), Warehouse and logistics (16).
- **Beceri detayı:** Her beceri (ör. "Ability to tap a keg", "Beverage garnish knowledge") için iki doğrulama yolu:
  1. **Complete a phone assessment:** Telefon görüşmesiyle deneyim anlatma.
  2. **Upload a video:** Becerinin videosunu yükleme.
- **Kabul kriterleri:** Tamamlanan doğrulama sayısı "Completed assessments" alanında görünür.

## UC-14: Quiz çözme ve pozisyon bilgi testleri `[4:16]`–`[4:24]`

- **Ekran:** Profile > Profile strength, quiz listesi (Barista, Bartender, Busser, Dishwasher bölümleri).
- **Quiz örnekleri:** "Take Barback Overview quiz", "Take Coffee-based Drinks quiz", "Take Bartender Overview quiz", "Take Glassware Knowledge quiz", "Take Automatic Dishwasher quiz".
- **Kural:** Quiz sonucu pozisyon uygunluğunu etkiler. Bu yüzden onay sistemi (09) quiz sonuçlarını kullanır.

## UC-15: Mesajlaşma ve yapay zekâ asistanı `[3:52]`–`[4:00]`

- **Ekran:** Messages sekmesi. Sohbetler: "IW Assistant" (AI destekli yardımcı, tarih: Feb 01, Jan 31, Jan 27).
- **Uyarı metni:** "This chatbot provides AI-generated responses..." (AI yanıtı uyarısı, zorunlu olmalı).
- **Yeni mesaj:** "Search for name", "New group chat", "Start new community", "Find new connections".
- **Kabul kriterleri:** AI yanıtlarında uyarı metni her zaman görünür. Kişisel veri içeren mesajlar yasal saklama kurallarına uyar (bkz. 02).

## UC-16: Profil bilgilerini tamamlama ve profil gücü `[4:08]`–`[4:16]`

- **Ekran:** Profile.
- **Profil gücü (Profile strength):** "Weak" ile başlar, adımlar tamamlandıkça artar. Adımlar:
  - Enter birthday (doğum tarihi)
  - Add work experience (iş deneyimi ekle)
  - Verify employment (işveren doğrulaması)
  - Complete quiz (quiz tamamla)
  - Add profile photo (profil fotoğrafı)
  - Voluntary self-identification (gönüllü kimlik beyanı)
  - Complete skill assessment (beceri değerlendirmesi)
- **Kabul kriterleri:** Tamamlanan adım yeşil onay işaretiyle gösterilir. Profil gücü yüzdesi/seviyesi (Weak, Medium, Strong gibi) adım sayısına göre hesaplanır.

## UC-17: Ek ve sertifika bilgileri `[4:48]`–`[5:04]`

- **Ekran:** Profile > Certificates ve Education.
- **Sertifikalar:** Örnek: "Alcohol certificate (TIPS, ServSafe Alcohol) - Required for anyone who deals with alcohol." Sertifika eklenebilir (+).
- **Eğitim:** "Adding education helps make your profile more complete." + "Add education".

## UC-18: Eğitim (Training) ve ağ oluşturma `[4:48]`

- **Ekran:** Profile > Training ("25 more available") ve My network.
- **Ana akış:** "View training" ile eğitim listesi açılır. "Build a network. Get more opportunities." kartı ile "Learn more".

## UC-19: Kıyafet doğrulaması (Attire verification) `[5:00]`–`[5:12]`

- **Ekran:** Profile > Attire > "Verify attire".
- **Ana akış:**
  1. Çalışan "Verify attire" düğmesine dokunur.
  2. Kıyafet türü seçer: **Black bistro** (siyah bistro), **Black clothes** (siyah kıyafet), **Business casual** (iş dışı şık), **Chef Uniform** (şef üniforması).
  3. "Upload a full body photo" ekranında seçilen kıyafeti giymiş tam boy fotoğraf yüklenir (**Take photo** veya **Choose from gallery**).
  4. Fotoğraf kaydedilir ve inceleme kuyruğuna girer (bkz. 09).
- **Kabul kriterleri:**
  - Fotoğraf yalnızca doğrulama için kullanılır. Saklama süresi ve erişim kuralları ayrıca tanımlanır (KVKK/GDPR, bkz. 02).
  - Kullanıcı, kıyafet gereksinimine uymayan fotoğrafla ilgili neden bilgisi görür.

## UC-20: W-2 işe alım (onboarding) `[5:12]`

- **Ekran:** Profile > W-2 onboarding.
- **Açıklama:** "Unlock more shifts by completing your paperwork for W-2 shifts." W-2 ABD pazar eklentisi; MVP jenerik onboarding checklist (`07` / AKIŞ-20).

## UC-21: Ayarlar ve profil fotoğrafı `[4:24]`–`[4:40]`

- **Ekran:** Profil üst çubuğu: hediye (gift), yardım (?), bildirim, ayarlar (dişli) simgeleri.
- **Ana akış:** Profil fotoğrafı düzenleme kalemi ile değiştirilir.

## UC-22: Yeni işletme veya arkadaş yönlendirme `[1:36]`

- **Ekran:** Instawork (uygulama başlığı) > "Refer a business" ve "Refer a friend".
- **Ödül:** "Get a $150 reward when the business you refer completes their first shift."
- **Kabul kriterleri:** Yönlendirme linki benzersiz olmalı. Ödül, referans alınan işletmenin ilk vardiyası tamamlanınca verilir.

---

## Ekran haritası (özet)

| Sekme | Ekranlar | UC |
|---|---|---|
| Shifts | Liste, detay, onay kapısı, filtreler | UC-01 – UC-04 |
| Jobs | Açık / başvurulanlar, filtre | UC-06, UC-07 |
| My work | Vardiyalarım, Earnings, Shift access, Pozisyonlar, Beceriler, İlgi alanları | UC-08 – UC-13 |
| Messages | IW Assistant, yeni mesaj | UC-15 |
| Profile | Güç, quiz, kıyafet, sertifika, eğitim, W-2, ağ | UC-14, UC-16 – UC-21 |
| Üst çubuk | Bildirimler, referans | UC-05, UC-22 |
