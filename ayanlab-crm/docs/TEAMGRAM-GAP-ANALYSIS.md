# Teamgram sayfa taraması ve eksik entity'ler

Kaynak: `https://www.teamgram.com` web arayüzü (hesap: family.ayans@gmail.com), 17 Aralık 2026 taraması. Sol menü: Haber akışı, Satış (Müşteri adayları, Fırsatlar, Teklifler, Siparişler, Sözleşmeler, Performans, Hedefler), Aktiviteler, Destek masası, Formlar, Veritabanı (Kişiler, Şirketler, Ürünler, Dosyalar, Kullanıcılar), Asistan, Otomasyon, Ayarlar.

Not: Teklif (`/proposals/otfproposal`) sihirbazını açtım ama kaydetmedim. Önizleme sırasında taslak bir kayıt (`id=236377`) oluşmuş olabilir; hesapta kontrol edilmeli.

## 1. Taranan sayfalar ve bulgular

| Sayfa | Yol | Bulgu |
|---|---|---|
| Haber akışı | `/timeline` | Gönderiler; kayda bağlı (kişi, şirket, fırsat) notlar; beğeni / yorum / aktivite ekleme |
| Müşteri adayları | `/leads` | Durumlar: Yeni, Nitelendiriliyor, Nitelendi, Diskalifiye, Bilinmiyor, Yinelenen. Alanlar: puan, derecelendirme, kaynak (E-posta, Telefonla, Soğuk arama, Web formu, Diğer), adres, sosyal profiller, vergi no/dairesi, KVKK rızası, cinsiyet |
| Fırsatlar | `/opportunities` | Müşteri (şirket), birincil kişi, diğer ilgili kişi/şirketler (çoklu), ilgili ürünler (çoklu), tutar + para birimi, olasılık, başlangıç ve kapanış tarihi, durum (Açık-aktif, Beklemede, Kazanıldı, Kaybedildi, Terk edildi, İptal), aşama (Tanışma, İhtiyaç belirleme, Teklif hazırlama, Pazarlık), ürün kalemleri, sonraki adım |
| Teklifler | `/proposals` | Listeler: Taslak, Son teklif, Revizyon bekleniyor, Kabul, Siparişe dönüştü, Vadesi geçmiş. Sihirbaz: müşteri (şirket + muhatap), şablon, teklif bilgisi, kalemler, fatura/sevk adresi, vergi no, imza bloğu |
| Siparişler | `/orders` | Liste: açık, kapalı, açık bölünmüş, tamamlanmış bölünmüş. Alanlar: müşteri, birincil kişi, ilgili fırsat, sipariş tarihi, konu, açılış/kapanış metni, planlanan teslimat, durum (Açık, Tamamlandı, İptal), aşama (Beklemede, İşleniyor, Sevk edildi), kalemler |
| Sözleşmeler | `/contracts` | Listeler: Hazırlanıyor, İmza bekleniyor, İmzalandı, Feshedildi, Yürürlükte, Bitmek üzere. Alanlar: ad, müşteri, birincil kişi, ilgili fırsat, tutar, yürürlük tarihi, bitiş (1/3/6 ay, 1 yıl), ayrıntı, diğer ilişkiler (çoklu), dosyalar |
| Aktiviteler | `/tasks` | Görev, Arama, Toplantı, Ziyaret, Etkinlik, Diğer. Atanan (kullanıcı/departman), başlangıç, vade, tekrar kuralı, ilişkili kayıt (birincil + çoklu), kontrol listesi, renk. Listeler: açık, atadıklarım, tamamlananlar, arama listesi |
| Destek masası | `/ticketing` | Yeni talep: talep eden adı, şirket, e-posta, telefon, müşteri, konu, atanan, öncelik (Düşük, Normal, Yüksek, Kritik), ayrıntı. Panel: kaynak, tür, kategori, etiket ayarları; açık-gelen kutusu / devam eden / beklemede sayaçları; ortalama çözüm süresi |
| Formlar | `/customapplications` | Hazır şablonlar: Gelen aramalar, Müşteri ziyaretleri, İzin talebi, Satış raporları, Zaman çizelgesi, Vardiya raporu. Form ayarları: alan başına göster/zorunlu, yayın kuralları (akışa / bildirim olarak), hedef kullanıcılar, onay (yok / gerekli / önce onay), web formu, posta kutusu ile gelen kayıt, yazdırma ayarları |
| Kişiler | `/individuals` | İlişki türü (çoklu: Şirket çalışanı, Potansiyel müşteri, Müşteri, Tedarikçi, Diğer), iş unvanı, şirket, telefon (tipli, çoklu), e-posta (tipli, çoklu), web, sosyal profiller, konum, kaynak, cinsiyet, TCKN, vergi dairesi, ödeme vadesi, KVKK rıza tarihi/kaynağı, özel tarihler (doğum günü). Sekmeler: Notlar, E-posta, Aktiviteler, Fırsatlar, Teklifler, Siparişler, Sözleşmeler, Destek, Satılan ürünler, Formlar, Dosyalar |
| Şirketler | `/parties` | Ad, ticari ad, ilişki türü (çoklu), telefon (tipli: ana, faks, cep, WhatsApp, diğer), adres (tipli: iş, teslimat, diğer), web, e-posta (tipli), konum, kaynak, sosyal profiller, vergi no/dairesi, ödeme vadesi. Aynı sekme seti |
| Ürünler | `/products` | Kategori, ad, marka, model, SKU, ölçü birimi, birim fiyat (para birimi), **birim maliyet** (vergi hariç), KDV %, ayrıntı, görsel |
| Hedefler | `/goals` | Kapsam (şirket / departman / kullanıcı), dönem (aylık / üç aylık / yıllık, başlangıç ay-yıl), hedef türü (fırsat tutarı, fırsat kârı, ürün adedi, fırsat adedi; ayrıca müşteri adayı ve aktivite hedefleri), etiket filtresi (herhangi / hepsi), hedef tutar + para birimi |
| Dosyalar | `/note/noteattachmentlist` | Bağımsız dosya kütüphanesi; kayıt sahibi, boyut, tarih |
| Kullanıcılar | `/ownindividual` | Kullanıcı yönetimi, departmanlar, IP kısıtlamaları, erişim kontrolü |
| Otomasyon | `/automation` | Boş liste; yeni otomasyon kuralı |
| Ayarlar | `/controlpanel` | Listeler (sektör, bölge, ilişki türü, kişi bilgisi tipleri), e-posta şablonları, dil paketleri, yinelenen kayıtlar, bildirimler, bölüm ve liste görünümü, CRM ayarları (lead, kişi, şirket, ürün, aktivite, fırsat, teklif, sipariş, sözleşme, destek), yapay zekâ, özel widget, gamification, webhook, entegrasyonlar, muhasebe (fatura taslağı), Akıllı E-posta giriş/çıkış, İçe/dışa aktarma |
| Akıllı e-posta giriş | `/controlpanel/smartemailinbound` | Kullanıcıya özel adrese gönderilen e-posta → not, fırsat veya görev (plana bağlı) |
| Muhasebe | `/accountingintegrations/invoicesettings` | Logo, Mikro, Paraşüt, Bizim Hesap, NES, QuickBooks vb. ile taslak fatura / sipariş gönderimi |

Kayıt detayında e-posta sekmesi: "There are no emails." (kayıtlara bağlı e-postalar).

## 2. Mevcut backend ile karşılaştırma

Mevcut entity'ler (`ayanlab-crm-backend/.../domain`): Company, Contact, Opportunity, Quote, SalesOrder, Contract, Product, ProductCategory, Ticket, Lead, Activity, Note, Attachment, RecordTag, TagCatalog, MailMessage, MailAccount, Post, PostComment, PostLike, FormTemplate, FormSubmission, DocumentLine, Goal, LookupValue, EmailTemplate, Webhook, Department, Member, AccessProfile, AccessGrant, Reminder, AppNotification, Presence, Preference, Feedback, InternalMessage, PersonalNote, NotificationSetting.

## 3. Uygulanan değişiklikler

### 3.1 Yeni entity'ler (tablolar Hibernate `ddl-auto: update` ile oluşur)

| Entity | Tablo | Amaç |
|---|---|---|
| `Address` | `crm_address` | Şirket ve kişi için tipli, çoklu adres (iş, ev, teslimat, fatura, diğer) |
| `ContactPoint` | `crm_contact_point` | Tipli telefon, e-posta, web, WhatsApp, faks kayıtları (çoklu) |
| `SpecialDate` | `crm_special_date` | Kişi / şirket özel tarihleri (doğum günü vb.) |
| `RecordLink` | `crm_record_link` | Çoktan-çoğa kayıt bağlantısı (fırsat ↔ kişi/şirket/ürün, sözleşme ↔ ilişkiler) |
| `OrderFulfillment` | `crm_order_fulfillment` | Siparişin bölünmüş sevkiyatları |
| `Automation` | `crm_automation` | Otomasyon kuralı: tetikleyici, koşullar (JSON), eylemler (JSON) |
| `InvoiceDraft` | `crm_invoice_draft` | Muhasebe sistemine giden taslak fatura |
| `FormApproval` | `crm_form_approval` | Form gönderimi onay kararları |

### 3.2 Mevcut entity'lere eklenen alanlar

| Entity | Alanlar |
|---|---|
| `Ticket` | `requesterName`, `requesterCompany`, `requesterEmail`, `requesterPhone` |
| `Product` | `unitCost`, `costCurrency` |
| `Contact` | `identityNumber`, `taxOffice`, `consentSource`, `consentDate`, `facebookUrl`, `xUsername`, `linkedinUrl`, `instagramUrl`, `gender`, `geoLat`, `geoLng`, `leadSource` |
| `Company` | `taxOffice`, `facebookUrl`, `xUsername`, `linkedinUrl`, `instagramUrl`, `geoLat`, `geoLng`, `leadSource` |
| `Opportunity` | `startDate` |
| `SalesOrder` | `contactId`, `opportunityId`, `openingText`, `closingText`, `scheduledFulfillmentDate`, `fulfillmentStage` (PENDING / PROCESSING / SHIPPED) |
| `Goal` | `scopeType` (COMPANY / DEPARTMENT / USER), `scopeId`, `startDate`, `tagFilter`, `tagMode` (ANY / ALL) |
| `FormTemplate` | `approvalMode` (NONE / REQUIRED / MUST_BE_APPROVED_FIRST) |
| `FormSubmission` | `approvalStatus` (PENDING / APPROVED / REJECTED) |

### 3.3 Enum ve doğrulama değişiklikleri

- `RecordType`: CONTRACT, TICKET, LEAD eklendi.
- `OpportunityStatus`: ON_HOLD, ABANDONED, CANCELLED eklendi.
- Teamgram değerleri mevcut değerlerin yanına eklendi (mevcut değerler kaldırılmadı):
  - Müşteri adayı: QUALIFYING, UNKNOWN, DUPLICATE
  - Sözleşme: PREPARING, WAITING_FOR_SIGNATURE, SIGNED, EXECUTED
  - Destek talebi önceliği: CRITICAL
- Sipariş aşaması (PENDING / PROCESSING / SHIPPED), sevkiyat durumu (OPEN / FULFILLED / CANCELLED) ve otomasyon tetikleyicileri doğrulanır.

### 3.4 API uçları

Kayıt alt kaynakları (`{type}` = company, contact, opportunity, quote, order, product, contract, ticket, lead):

| Yöntem | Yol | Açıklama |
|---|---|---|
| GET/POST | `/crm/api/records/{type}/{id}/addresses` | Adres listesi / ekleme |
| PUT/DELETE | `/crm/api/records/{type}/{id}/addresses/{addressId}` | Adres güncelle / sil (birincil adres tekilleştirilir) |
| GET/POST | `/crm/api/records/{type}/{id}/contact-points` | Tipli iletişim noktaları |
| PUT/DELETE | `/crm/api/records/{type}/{id}/contact-points/{pointId}` | Güncelle / sil |
| GET/POST | `/crm/api/records/{type}/{id}/special-dates` | Özel tarihler |
| PUT/DELETE | `/crm/api/records/{type}/{id}/special-dates/{dateId}` | Güncelle / sil |
| GET/POST | `/crm/api/records/{type}/{id}/relations` | İlgili kayıtlar (hedef tipi id'den bulunur) |
| DELETE | `/crm/api/records/{type}/{id}/relations/{linkId}` | İlişkiyi kaldır |

Diğer uçlar:

| Yöntem | Yol | Açıklama |
|---|---|---|
| PATCH | `/crm/api/opportunities/{id}/status` | OPEN, ON_HOLD, WON, LOST, ABANDONED, CANCELLED |
| GET/POST | `/crm/api/orders/{id}/fulfillments` | Bölünmüş sevkiyatlar |
| PUT | `/crm/api/orders/{id}/fulfillments/{fid}` | Sevkiyat durumu / tarihi |
| GET/POST | `/crm/api/quotes/{id}/invoice-drafts`, `/crm/api/orders/{id}/invoice-drafts` | Muhasebe taslağı oluştur / listele |
| GET/POST/PUT/DELETE | `/crm/api/automations[/{id}]` | Otomasyon kuralları (okuma: settings:read, yazma: settings:update) |
| GET/POST | `/crm/api/forms/submissions/{id}/approvals` | Onay kararı (forms:update) |

Güncellenen uçlar: contact / company / product / ticket / order / goal / form isteklerine yeni alanlar eklendi. Hedef kapsamı (`scopeId`) departman veya üye olarak id'den çıkarılır.

### 3.5 Ekranlar (UI)

- Sol menü: **Otomasyon** (Ayarlar yetkisiyle).
- Şirket ve Kişi listesinde **Detaylar**: adresler, telefon/e-posta/web, özel tarihler, ilgili kayıtlar.
- Şirket ve Kişi formlarında Teamgram alanları (vergi dairesi, sosyal profiller, KVKK, konum, kaynak).
- Fırsat kanban kartında durum seçimi (Beklemede, Terk edildi, İptal dahil) ve başlangıç tarihi.
- Teklif ve Sipariş listelerinde **Muhasebe** / **Detaylar**: sevkiyatlar ve muhasebe taslakları.
- Formlarda onay modu ve **Gönderimler** penceresi (onayla / reddet).
- Hedeflerde kapsam, başlangıç tarihi, etiket filtresi.
- Destek talebinde talep eden bilgileri ve Kritik öncelik.
- Ürün formunda birim maliyet.

## 4. Düzeltme

Önceki sürümde aktivite türleri için "EMAIL var, Etkinlik ve Diğer eksik" yazılmıştı. Bu yanlıştı: backend zaten `TASK, CALL, MEETING, VISIT, EVENT, OTHER` kullanıyor.

## 5. Bilinen sınırlar (bilerek yapılmadı)

- **Otomasyon motoru:** kurallar kaydedilir ve doğrulanır, ancak tetikleyiciler henüz çalıştırmaz. Olaylara bağlanmak için servis katmanına hook gerekir.
- **ERP entegrasyonu:** fatura taslağı yalnızca `DRAFT` olarak kaydedilir. Muhasebe sistemine gerçek gönderim (API anahtarı ve sağlayıcı bağlantısı) yok.
- **Hedef metrikleri:** Teamgram'daki "kâr" ve "ürün adedi" metrikleri hesaplanmıyor; mevcut metrikler (WON_VALUE, WON_COUNT, ACTIVITIES_DONE, LEADS_CONVERTED) korunuyor.
- **Aşama adları:** Fırsat aşamaları (Lead, Qualified, Proposal, Negotiation) Teamgram'daki (Tanışma, İhtiyaç belirleme, Teklif hazırlama, Pazarlık) adlarla eşleşmiyor. Değer kaybı olmasın diye saklanan değerler değiştirilmedi.
- **Sipariş başlığı düzenleme:** UI'da sipariş başlık formu yok (siparişler tekliften oluşuyor). Açılış/kapanış metni ve birincil kişi alanları API'de var, ekranda yok.
- **Eski adres alanları:** Şirket ve kişi kayıtlarındaki tekil adres alanları korunuyor. Yeni adres listesi bunlara ek olarak çalışır; ikisini birleştirme kararı verilmedi.
- **"Messages":** Teamgram'da ayrı bir mesajlaşma modülü bulunamadı; haber akışı ve notlar bu işi görüyor. Teyit edilmedi.
- **Canlı doğrulama:** Yeni uçlar çalıştırılmadı. Remote veritabanına şema değişikliği uygulanmadı (`update` ile ilk açılışta tablolar oluşur). Doğrulama: backend derleme, backend testleri, TypeScript kontrolü ve UI build'i geçti.
