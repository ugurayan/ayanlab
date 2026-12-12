# 03 - Ürün Gereksinimleri Dokümanı (PRD)

Sürüm: 0.1 (taslak) · Kaynak: ekran kaydı analizi · Durum: Öneri

> **MVP kararları:** Açık ürün kararları `07_detayli_akis_adimlari.md` → *Sabit kararlar* tablosunda kilitlidir (D-03).

## 1. Ürün özeti

Ürün, kısa süreli ve esnek işlerde (hizmet, mutfak, etkinlik, depo, perakende) **işverenler ile çalışanları eşleştiren bir pazar yeridir.** Çalışan, ilanları görür, uygunluğunu doğrular, vardiya rezerve eder ve kazancını takip eder. İşveren vardiya ilanı açar ve adayları seçer. Yönetim ekibi, güvenlik ve kalite için onayları yönetir.

Bu doküman üç ürün yüzeyini kapsar:
1. **Çalışan uygulaması** (mobil): Videodan doğrudan türetilmiştir.
2. **İşveren paneli** (web): Önerilir. Bkz. 08.
3. **Yönetim / uygulama sorumlusu paneli** (web): Önerilir. Bkz. 09.

## 2. Problem tanımı

| Kullanıcı | Problem |
|---|---|
| Çalışan | Uygun vardiyayı bulmak zor. Pozisyon için gerekli belgeler, sertifikalar ve kıyafet kuralları dağınık. Onay süreci belirsiz. |
| İşveren | Kısa sürede nitelikli, uygun kıyafetli ve güvenilir personel bulmak zor. Aday kalitesini ölçmek zor. |
| Yönetim | Belge, kimlik ve sertifika doğrulamaları manuel ve yavaş. Hata riski yüksek. Yasal uyumluluk takibi zor. |

## 3. Hedefler ve başarı ölçütleri

| Hedef | Metrik | Hedef değer (ilk 6 ay) |
|---|---|---|
| Çalışanın ilk vardiyayı rezerve etme süresi | Kayıt → ilk rezervasyon (medyan) | < 3 gün |
| Onay süresi | Başvuru → karar (medyan) | < 24 saat (standart), < 4 saat (öncelikli pozisyonlar) |
| Vardiya doldurma oranı | Doldurulan / açılan vardiya | > %85 |
| Vardiya iptali | 24 saat içinde iptal oranı | < %5 |
| Güvenlik | Onaysız personelin vardiyaya atanması | 0 |

## 4. Kullanıcı hikâyeleri (özet)

Ayrıntılı senaryolar için bkz. 01 (çalışan), 08 (işveren), 09 (yönetim).

- Bir çalışan olarak, uygun vardiyaları pozisyon, saat ve mesafeye göre filtreleyebilmek istiyorum.
- Bir çalışan olarak, bir vardiyanın gereksinimlerini (kıyafet, ön koşullar, iptal kuralı) rezervasyondan önce görmek istiyorum.
- Bir çalışan olarak, hangi pozisyonlara onaylandığımı ve neyin eksik olduğunu bilmek istiyorum.
- Bir işveren olarak, kriterlere uygun adayları görmek ve onaylamak istiyorum.
- Bir yönetici olarak, onay bekleyen belgeleri (kimlik, kıyafet fotoğrafı, sertifika) sırayla incelemek ve karar vermek istiyorum.
- Bir uygulama sorumlusu olarak, kuralları, şablonları ve kullanıcı yetkilerini yönetmek istiyorum.

## 5. Kapsam

### Kapsam içi (MVP)
- Çalışan kaydı, kimlik doğrulama, profil tamamlama.
- Vardiya listeleme, detay, filtre, rezervasyon.
- Pozisyon başvurusu ve durum takibi (Available / Eligible / Need further review / Not eligible).
- Beceri bildirimi ve doğrulama (telefon veya video).
- Quiz motoru.
- Kıyafet doğrulaması (fotoğraf yükleme ve inceleme).
- Sertifika ve eğitim kaydı.
- Bildirimler (onay, red, vardiya hatırlatma).
- Yapay zekâ destekli yardım sohbeti (bilgilendirme, uyarılı).
- İşveren paneli: vardiya ilanı, aday görüntüleme, onay/red.
- Yönetim paneli: onay kuyrukları, kural ve şablon yönetimi, denetim izi.

### Kapsam dışı (MVP'de yok)
- Ödeme işleme (sadece tutar gösterimi). → **Kilit:** ödeme yok; görüntü only (`07` Sabit kararlar / B1-10).
- W-2 belge toplama (ABD pazarı). → **Kilit:** pazar eklentisi; MVP jenerik onboarding (`07` / AKIŞ-20).
- İşletmeler arası doğrudan mesajlaşma (sadece çalışan-yardımcı sohbeti).
- Canlı video görüşme. → **Kilit:** dış Calendly yok; iç reviewer telefon kuyruğu (`07` / AKIŞ-07).

## 6. Gizlilik ve güven ilkeleri

1. **Onay kapısı:** Hiçbir belge, fotoğraf veya sertifika yönetici onayı olmadan işverene gösterilmez. Hiçbir çalışan onaysız pozisyona vardiya rezerve edemez.
2. **Asgari veri:** Yalnızca iş için gerekli veri toplanır.
3. **Şeffaflık:** Her onay ve red kararının bir sebebi ve kaydı vardır. Çalışan, reddin nedenini görebilir.
4. **Yapay zekâ uyarısı:** AI çıktıları açıkça etiketlenir.
5. **Ayrımcılık karşıtlığı:** Kıyafet ve görünüm kuralları iş gereksinimine dayanır ve yalnızca gereken ölçüde uygulanır.

## 7. Temel iş kuralları

| No | Kural |
|---|---|
| BK-01 | Onay gerektiren vardiya, çalışanın ilgili pozisyonda "Eligible" durumu yoksa rezerve edilemez. |
| BK-02 | Bir çalışan "Not eligible" pozisyonda vardiya alamaz. "Need further review" durumunda ise bekleyebilir. |
| BK-03 | Vardiya başlangıcından 24 saat içinde iptal, çalışanın öncelikli erişimini düşürebilir. Politika metni rezervasyon öncesinde gösterilir. |
| BK-04 | Ön koşul (W-2, kimlik doğrulama, sertifika, kıyafet fotoğrafı) eksikse rezervasyon engellenir ve eksik adım gösterilir. |
| BK-05 | Pozisyon onayı, ilgili quiz ve beceri doğrulamaları tamamlandıktan sonra yönetici onayıyla verilir. |
| BK-06 | Kıyafet fotoğrafı, işveren ilgili vardiyayı açana kadar yalnızca yönetici tarafından görülür. |
| BK-07 | Onay bekleyen kayıt, yönetici tarafından reddedilirse neden ve düzeltme önerisiyle çalışana döner. |
| BK-08 | Çalışan puanı (ortalama puan) yalnızca tamamlanmış vardiyalardaki işveren değerlendirmelerinden hesaplanır. |
| BK-09 | Referans ödülü, referans alınan işletmenin ilk vardiyası tamamlandığında verilir. |

## 8. Açık sorular → MVP kilitleri (`07` Sabit kararlar)

1. Ödeme/bordro: **MVP yok** (görüntü + `earned` stub).
2. Screening call: **iç reviewer kuyruğu**.
3. Kimlik: **telefon OTP** (platform); resmi kimlik belgesi MVP dışı.
4. Mesafe: UI mil gösterir; pazar config ile km dönüşümü sonraki.
5. Pozisyon listesi: **merkezi katalog** (işveren ekleyemez).
6. Quiz: uygulama sorumlusu yazar; dört göz yayın (`AKIŞ-27`).

## 9. Sürüm planı

| Faz | Kapsam | Süre (tahmini) |
|---|---|---|
| Faz 0 | Tasarım, veri modeli, yetkilendirme, kimlik doğrulama | 3 hafta |
| Faz 1 (MVP) | Çalışan: vardiya, filtre, rezervasyon, profil, onay durumları. İşveren: ilan ve aday onayı. Yönetim: temel onay kuyrukları | 10 hafta |
| Faz 2 | Beceri doğrulama (video), quiz motoru, kıyafet doğrulaması tam akış, referans programı | 6 hafta |
| Faz 3 | Ödeme, bordro, W-2 (karar sonrası), gelişmiş analitik | Kapsam kararına göre |

## 10. Riskler

| Risk | Etki | Azaltma |
|---|---|---|
| Onay kuyruğunun birikmesi | Vardiyalar dolmaz, çalışan memnuniyeti düşer | SLA uyarıları, kuyruk kapasitesi ölçümü, öncelik kuralları |
| Kıyafet fotoğrafı gizliliği | Yasal ihlal, güven kaybı | Erişim kısıtı, kısa saklama, denetim izi, KVKK aydınlatması |
| Ayrımcılık şikayeti | Yasal risk | Kural gerekçelendirme, insan incelemesi, düzenli denetim |
| Yanlış AI yanıtları | Yanıltıcı bilgi | Uyarı metni, kaynak gösterme, şikâyet bildirimi |
| Pazara özgü yasal farklılıklar | Gecikme | Pazar bazlı yapılandırma (feature flag) |
