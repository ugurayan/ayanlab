# 05 - UI Ekran Dokümanı ve Ekran Görüntüsü Referansları

Bu doküman, videodan çıkarılan çalışan uygulaması ekranlarını listeler. Her ekran için kare dosyası (`ekran_goruntuleri/kare_NNN.jpg`) verilmiştir. **NNN = saniye + 1.** Örnek: 1:36 = 96. saniye = `kare_097.jpg`.

Tasarım ilkeleri (videodan çıkarılmıştır):
- Renk: Ana aksiyon mavisi (düğmeler, aktif sekme, bağlantılar). Başarı yeşili (tamamlanan adımlar). Hata kırmızısı (grooming kuralı başlığı, kritik uyarılar).
- Tipografi: Başlık büyük ve kalın (ör. "Find shifts", "Filter positions"). Gövde metni gri ton ile okunur.
- Düzen: Üst çubukta sayfa başlığı ve simgeler (hediye, yardım, bildirim, ayarlar). Alt sekme çubuğu: Shifts, Jobs, My work, Messages, Profile.
- Boş durum: Her boş ekranda illüstrasyon ve kısa açıklama.
- İskelet yükleme: Veri gelene kadar gri çizgi blokları.
- Alt sayfa (bottom sheet): Onay ve uyarı paneli ekranın altından açılır.

## Alt gezinme çubuğu

| Sekme | Simge | Ekran |
|---|---|---|
| Shifts | Saat | Vardiya listesi |
| Jobs | Çanta | İşler ve başvurular |
| My work | Takvim | Vardiyalarım, başvurular, kazanç, erişim, beceriler |
| Messages | Balon | Sohbet asistanı |
| Profile | Kişi | Profil ve ayarlar |

---

## S-01: Vardiya listesi (Find shifts)

- **Zaman:** 0:00 – 0:07 · **Dosya:** `kare_001.jpg`
- **Öğeler:** Başlık "Find shifts", üç filtre çipi (All shift types, All positions, filtre simgesi), tarih başlığı, vardiya kartları, bilgi balonu ("Access higher paying shifts by reaching Gold and above"), mavi "Set yourself up for success" şeridi.
- **Vardiya kartı:** Sol üstte pozisyon (kalın), altında saat, işletme ve konum (gri). Sağ üstte toplam tutar (kalın) ve saat ücreti (gri). Alt etiket: "NEEDS APPROVAL" (kilit simgeli, küçük gri etiket).

## S-02: Liste yükleme iskeleti

- **Zaman:** 0:08 · **Dosya:** `kare_009.jpg`
- **Öğe:** Gri bloklardan oluşan yükleme iskeleti.

## S-03: Vardiya detayı (üst bölüm)

- **Zaman:** 0:16 – 0:24 · **Dosya:** `kare_017.jpg`, `kare_025.jpg`
- **Öğeler:** Geri ok, hediye simgesi. Kıyafet kutusu (onay işaretli: Black shirt, Black pants, Black non-slip shoes), "View all details" düğmesi. Grooming kutusu (kırmızı ikon, başlık "Grooming restrictions", "Standard" etiketi, çarpı işaretli kurallar), "View all details" düğmesi. "Requirements" ve "Abilities" bölümleri. "Job duties" başlığı.
- **Düzen notu:** Kıyafet ve grooming kutuları 1 px açık gri kenarlıklı kart.

## S-04: Ön koşullar ve puan

- **Zaman:** 0:24 · **Dosya:** `kare_025.jpg`
- **Öğeler:** "Prerequisites" listesi: W-2 onboarding (W2 etiketi), Success guide, Attire upload (optional), Identity verification, Schedule call with Instawork coach. Yıldız ikonu ile "4.87 (100+ ratings)".

## S-05: Profesyonel tavsiyeleri

- **Zaman:** 0:32 – 0:48 · **Dosya:** `kare_033.jpg`, `kare_041.jpg`, `kare_049.jpg`
- **Öğeler:** "Advice from Professionals" başlığı. Her yorum: avatar, ad (ör. "Michelle A."), tarih ("Nov 2026"), "Helpful" beğeni düğmesi, yorum metni. "View all 50 advice" bağlantısı.

## S-06: Konum, sağlık ve politika

- **Zaman:** 0:48 – 0:56 · **Dosya:** `kare_049.jpg`, `kare_057.jpg`
- **Öğeler:** "About the location" (otopark simgesi, "Free parking available"). "Health safety measures": etiket çipleri (Covid-19 vaccination requirements, Protective gear, Regular disinfection, Training for staff), "View details" düğmesi. "Policy and terms": "For you" başlığı, iptal kuralı metni, "View policy" bağlantısı.

## S-07: Onay kapısı (alt sayfa)

- **Zaman:** 0:32, 0:56, 1:04 (ekran altı) · **Dosya:** `kare_033.jpg`, `kare_057.jpg`
- **Öğeler:** Alt sayfa. Kilit simgesi + "Needs approval". Metin: "Take a screening call to unlock advanced positions." Tam genişlik mavi "Continue" düğmesi.
- **Davranış:** Düğmeye basılınca onay adımları açılır (ör. screening call planlama). Bu, UC-02 ve FR-DET-006 ile eşleşir.

## S-08: Pozisyon filtresi (liste 1 ve 2)

- **Zaman:** 1:04 – 1:12 · **Dosya:** `kare_065.jpg`, `kare_073.jpg`
- **Öğeler:** Üst bar: geri/kapat (X), başlık "Filter positions", "Save" düğmesi (mavi, köşe yuvarlak). Her satırda ad ve sağda onay kutusu. Liste kaydırılabilir.
- **Örnek öğeler:** Assistant Delivery Driver, Banquet Captain, Barback, Barista, Bartender, Bike Courier, Brand Ambassador, Busser, Car Detailer, Chef, Cook, Custodial, Housekeeper - General, Kitchen Worker, Line Cook, Maintenance Technician, Merchandiser, Onboarding Captain, Order Selector vb.

## S-09: Vardiya türü filtresi

- **Zaman:** 1:20 · **Dosya:** `kare_081.jpg`
- **Öğeler:** "Filter shift types" başlığı, "Clear" bağlantısı, onay kutuları: All shift types, Single, Long-term, Interviews, Anywhere, Paid-backup.

## S-10: Saat, mesafe ve tarih filtresi

- **Zaman:** 1:28 – 1:36 · **Dosya:** `kare_089.jpg`
- **Öğeler:** Saat dilimi çipleri (Morning, Afternoon, Evening, Overnight). Açıklama: "Morning 5 AM–12 PM, afternoon 12–5 PM, evening 5–10 PM, overnight 10 PM–5 AM. Times are local to the shift." Maksimum mesafe radyo düğmeleri (5, 10, 15, 25, 50, 100 mil). "View nationwide shifts" düğmesi. Tarih aralığı (Date range) iki açılır seçici.

## S-11: Ana sayfa (işveren tanıtım kartları)

- **Zaman:** 1:36 · **Dosya:** `kare_097.jpg`
- **Öğeler:** "Instawork" logosu. İki kart: "Refer a business" ($150 ödül) ve "Refer a friend".

## S-12: Bildirimler

- **Zaman:** 1:40 – 1:48 · **Dosya:** `kare_105.jpg`, `kare_113.jpg`
- **Öğeler:** Başlık "Notifications". Her satır: başlık (pozisyon adı), gövde metni, zaman (1m, 3d). Örnek satırlar: Data Collector, Field Auditor, Photographer, Maintenance, Car Detailer, Check-in Clerk, Jumper, Lumper, Event Support Staff.

## S-13: Jobs - Applied jobs (boş)

- **Zaman:** 2:00 · **Dosya:** `kare_121.jpg`
- **Öğeler:** Sekmeler: Open jobs / Applied jobs (aktif altı çizili). "No applications yet", illüstrasyon (dünya ve konum işaretçisi), açıklama.

## S-14: İş filtresi

- **Zaman:** 2:08 · **Dosya:** `kare_129.jpg`
- **Öğeler:** "Filter jobs". Anahtarlar (toggle): "Show only Interviews", "Show only Easy apply jobs". Bölümler: Employment type (checkbox: Full-Time, Part-Time, Contract). Date posted (radyo: Any time, Last 24 hours, Last 3 days, Last 7 days, Last 14 days). Max distance (radyo: < 20 miles, < 30 miles).

## S-15: My work - My shifts (boş)

- **Zaman:** 2:16 · **Dosya:** `kare_137.jpg`
- **Öğeler:** Sekmeler: My shifts, Applications, Earnings, Shift access. Kart "Make the most of your shifts" (illüstrasyon, "See how" düğmesi). Boş durum: takvim simgesi, "No upcoming shifts yet", "Once you book a shift, you'll see it here."

## S-16: Filtre - başvurular

- **Zaman:** 2:24 · **Dosya:** `kare_145.jpg`
- **Öğeler:** "Filter applications". "Application status" bölümü: Recent applications (seçili), Past applications.

## S-17: My work - Earnings

- **Zaman:** 2:32 – 2:40 · **Dosya:** `kare_153.jpg`
- **Öğeler:** Üst kısım (kısmen görünen kazanç grafiği). Kartlar: "Earn Top Pro points" (mavi düğme "Earn 50 Top Pro points"), "Refer businesses" (ikon, "Refer a business" düğmesi), "Unlock W-2 shifts" (belge ikonu), "Help us bring you more shifts" ("Contribute now" düğmesi).

## S-18: My work - Shift access (üst bölüm)

- **Zaman:** 2:40 · **Dosya:** `kare_161.jpg`
- **Öğeler:** Sayaç satırları: Available (31 >), Eligible (22 >), Need further review (0 >), Not eligible (0 >). "Required tasks" düğmesi.

## S-19: Erişilebilir pozisyon listesi

- **Zaman:** 2:48 · **Dosya:** `kare_169.jpg`
- **Öğeler:** Sekmeler: Available (31), Eligible (22), Need further review, Not eligible. Satırlar: pozisyon adı, ortalama saat ücreti (ör. "Prep Cook $23.41/hr avg.", "Runner $26.01/hr avg.", "Security $21.54/hr avg.", "Warehouse Associate - Intermediate $22.98/hr avg."). Solda simge.

## S-20: Need further review (boş)

- **Zaman:** 2:56 · **Dosya:** `kare_177.jpg`
- **Öğeler:** "TO DO" panosu illüstrasyonu, "No applications need action right now."

## S-21: Eligible listesi ve My positions

- **Zaman:** 3:04 · **Dosya:** `kare_185.jpg`
- **Öğeler:** "My positions" bölümü. "Explore, manage and get approved for positions that match your skills." Satırlar: Available 31 >, Eligible 22 >, Need further review 0 >, Not eligible 0 >. "Manage positions" düğmesi. "My interests" ve "General Labor" etiketi, "Edit" bağlantısı.

## S-22: Beceri listesi (Skills) ve beceri ekleme

- **Zaman:** 3:12 – 3:20 · **Dosya:** `kare_193.jpg`, `kare_201.jpg`
- **Öğeler:** "My skills" bölümü (boş durumda: kart simgesi, "Showcase your skills to connect with the right opportunities.", "Completed assessments 0", "Add skills" düğmesi).
- **Beceri detayı (Ability to tap a keg):** Başlık, açıklama, "Demonstrate your skills" bölümü, iki seçenek: "Complete a phone assessment" ve "Upload a video" (her ikisi için ok ikonu).

## S-23: Beceri detayı (Beverage garnish knowledge)

- **Zaman:** 3:28 · **Dosya:** `kare_209.jpg`
- **Öğeler:** Aynı şablon (S-22). Farklı başlık ve açıklama.

## S-24: Beceri listesi (Beverage service)

- **Zaman:** 3:36 · **Dosya:** `kare_217.jpg`
- **Öğeler:** Başlık "Beverage service". Satırlar: beceri adı, görev sayısı (ör. "2 tasks"), sağda ok. Örnek: Advanced Cocktail Mastery and Mixology Presentation (1 task), Advanced cocktail mixing and mixology (2), Beverage garnish knowledge (2), Beverage preparation (2), Classic cocktail mixing (2), Cocktail presentation skills (2), Communication skills (1), Efficient glass washing and polishing techniques (2), Espresso recipe knowledge (2).

## S-25: Beceri kategorileri

- **Zaman:** 3:44 · **Dosya:** `kare_225.jpg`
- **Öğeler:** "Skills" başlığı, açıklama. Kategoriler (simge + ad + beceri sayısı): Beverage service (22), Cleaning and maintenance (47), Dining and customer service (15), Entry-level operations (49), Event management and customer engagement (17), Food preparation, cooking, and kitchen support (soluk, kilitli görünüm), Retail and merchandising (8), Warehouse and logistics (16).
- **Düzen notu:** Soluk satır kilitli/boş kategoridir; dokununca "Complete required tasks to unlock" + Required tasks ekranına yönlendir (`FR-ACC-004`).

## S-26: Messages - sohbet listesi

- **Zaman:** 3:52 · **Dosya:** `kare_233.jpg`
- **Öğeler:** Başlık "Messages", simgeler (hediye, bildirim, yeni mesaj). Sekmeler: Chats, Discover. Filtre çipleri: All, Jobs, Unread. Sohbet satırları: "IW Assistant" (yıldız simgeli), tarih (Feb 01, Jan 31, Jan 27), önizleme "This chatbot provides AI-generated responses...".

## S-27: Yeni mesaj

- **Zaman:** 4:00 · **Dosya:** `kare_241.jpg`
- **Öğeler:** Kapat (X), başlık "New message", arama alanı "Search for name", seçenekler: "New group chat", "Start new community", "Connections > Find new connections".

## S-28: Profil (üst bölüm)

- **Zaman:** 4:08 · **Dosya:** `kare_249.jpg`
- **Öğeler:** Profil fotoğrafı (dairesel gri alan, kalem düzenleme düğmesi). Ad: "Ugur Ayan", konum: "Cupertino". "Make your profile stand out" kartı (kaydırmalı, "Start call"). "Profile strength: Weak" çubuğu (yeşil ilerleme). "Enter birthday" (tamamlanmış, yeşil onay).

## S-29: Profil gücü adımları

- **Zaman:** 4:16 – 4:24 · **Dosya:** `kare_257.jpg`, `kare_265.jpg`
- **Öğeler:** Adım listesi (kutu kartlar): Enter birthday (yeşil onay), Add work experience, Verify employment, Complete quiz, Add profile photo (yeşil onay), Voluntary self-identification, Complete skill assessment. "My positions" bölümü.

## S-30: Quiz listesi

- **Zaman:** 4:24 · **Dosya:** `kare_265.jpg`
- **Öğeler:** Geri ok. Bölümler: Barista, Bartender, Busser, Dishwasher (her biri altında "Take ... quiz" satırları, artı simgeli). Örnek: "Take Barback Overview quiz", "Take Coffee-based Drinks quiz", "Take Glassware Knowledge quiz", "Take Cocktail Tools quiz", "Take Automatic Dishwasher quiz".

## S-31: Profil - yükleme (iskelet)

- **Zaman:** 4:32 · **Dosya:** `kare_273.jpg`
- **Öğe:** İskelet yükleme.

## S-32: Profil - pozisyonlar ve sekmeler

- **Zaman:** 4:40 · **Dosya:** `kare_281.jpg`
- **Öğeler:** Profil gücü, "Complete quiz", "Add profile photo" (yeşil), "Voluntary self-identification", "Complete skill assessment". My positions: Available 31, Eligible 22, Need further review 0, Not eligible 0. "Manage positions" düğmesi.

## S-33: Profil - training ve network

- **Zaman:** 4:48 · **Dosya:** `kare_289.jpg`
- **Öğeler:** "My network" kartı ("Build a network. Get more opportunities.", "Learn more"). "Training": "25 more available", açıklama "Learn new skills and showcase your expertise.", "View training" düğmesi.

## S-34: Profil - sertifikalar, kıyafet, eğitim

- **Zaman:** 4:56 · **Dosya:** `kare_297.jpg`
- **Öğeler:** Sertifika kartı: "Alcohol certificate (TIPS, ServSafe Alcohol)" ("Required for anyone who deals with alcohol"), artı simgesi. "Attire" bölümü: "Verify attire" düğmesi. "Education" bölümü: "Adding education helps make your profile more complete." "Add education".

## S-35: Profil - attire ve W-2

- **Zaman:** 5:04 – 5:12 · **Dosya:** `kare_305.jpg`, `kare_313.jpg`
- **Öğeler:** "Verify attire" (düğme), "Education", "Add education", "W-2 onboarding": açıklama "Unlock more shifts by completing your paperwork for W-2 shifts." ve "Start onboarding" düğmesi.

## S-36: Kıyafet doğrulama listesi (Verify attire)

- **Zaman:** 5:04 – 5:08 · **Dosya:** `kare_305.jpg`
- **Öğeler:** Başlık "Verify attire". Açıklama: "Wearing the required attire is critical to work shifts. Upload a full body photo of yourself wearing the attire." Kıyafet satırları (siyah figür görseli, başlık, açıklama, ok): Black bistro ("Pressed black dress shirt, black slacks, black dress shoes, black belt, black tie"), Black clothes, Business casual ("Khaki or cotton pants, polo or button down long sleeved shirt..."), Chef Uniform ("Chef coat, black chef pants, black non-slip shoes").

## S-37: Tam boy fotoğraf yükleme

- **Zaman:** 5:12 · **Dosya:** `kare_313.jpg`, `kare_321.jpg`
- **Öğeler:** Kapat (X), "Save" düğmesi (pasif, gri, fotoğraf yüklenene kadar). Başlık "Upload a full body photo". Açıklama: "To ensure you can meet shift requirements, upload a photo of yourself in the exact attire listed below." Örnek kart: Business casual (kıyafet listesi ve örnek figür). Kesikli çerçeveli yükleme alanı: "Take photo" (kamera), "Choose from gallery" (galeri).

---

## Ekran görüntüsü referans tablosu (özet)

| Ekran | Zaman (sn) | Dosya |
|---|---|---|
| S-01 Vardiya listesi | 0 | kare_001.jpg |
| S-03 Detay | 16 | kare_017.jpg |
| S-05 Tavsiyeler | 32 | kare_033.jpg |
| S-07 Onay kapısı | 56 | kare_057.jpg |
| S-08 Pozisyon filtresi | 64 | kare_065.jpg |
| S-10 Mesafe/tarih | 88 | kare_089.jpg |
| S-12 Bildirimler | 104 | kare_105.jpg |
| S-13 Başvurular | 120 | kare_121.jpg |
| S-14 İş filtresi | 128 | kare_129.jpg |
| S-15 Vardiyalarım | 136 | kare_137.jpg |
| S-17 Kazanç | 152 | kare_153.jpg |
| S-18 Erişim | 160 | kare_161.jpg |
| S-19 Pozisyon listesi | 168 | kare_169.jpg |
| S-22 Beceri | 192 | kare_193.jpg |
| S-24 Beceri listesi | 216 | kare_217.jpg |
| S-25 Kategoriler | 224 | kare_225.jpg |
| S-26 Mesajlar | 232 | kare_233.jpg |
| S-27 Yeni mesaj | 240 | kare_241.jpg |
| S-28 Profil | 248 | kare_249.jpg |
| S-29 Profil gücü | 256 | kare_257.jpg |
| S-30 Quiz | 264 | kare_265.jpg |
| S-33 Eğitim/ağ | 288 | kare_289.jpg |
| S-34 Sertifika | 296 | kare_297.jpg |
| S-36 Kıyafet listesi | 304 | kare_305.jpg |
| S-37 Fotoğraf yükleme | 312 | kare_313.jpg |

## Eksik ekranlar (videoda görünmeyen)

Aşağıdakiler için ayrı tasarım gerekir:
- Giriş, OTP ve kayıt ekranları.
- Vardiya rezervasyon onay ekranı ve başarı mesajı.
- Vardiya iptal ekranı.
- Pozisyon başvuru formu (quiz/beceri akışı sonrası).
- Belge ve sertifika ekleme/düzenleme formları.
- Hata ekranları (ağ yok, sunucu hatası, yetkisiz erişim).
- Ayarlar ekranı.
- Hesap silme akışı.
- Profil fotoğrafı düzenleme (kırpma).
- Yardımcı sohbet detay ekranı (mesaj içi).
