# ayanlab CRM — sistem raporu

Bu rapor CRM'in mevcut durumunu, tasarımını, varlıklarını, akışlarını, kullanım senaryolarını ve demo hesaplarını özetler. Ayrıntılı tasarım için `CRM-SYSTEM-DESIGN.md`, tamamlananlar için `CRM-DONE.md`, kalanlar için `CRM-TODO.md`, Teamgram karşılaştırması için `TEAMGRAM-SCREEN-MAP.md`.

## Tasarım

- **Platform (`/core`)**: kimlik doğrulama, oturum, uygulama kaydı (`appKey=crm`) ve yetki kataloğu. Giriş `POST /core/api/login` ile yapılır; CRM istekleri `Authorization`, `X-Client-Token`, `X-Client-Refresh-Token`, `X-App-Id`, `X-Profile-Id`, `X-Org-Id`, `X-Client-Type`, `X-Client-Language`, `X-Correlation-Id` başlıklarını taşır.
- **Backend**: Spring Boot 3.3.5, Java 21, PostgreSQL, şema `crm`, JPA `ddl-auto=update`. Her kayıt `CrmBaseEntity` (id, orgId, ownerProfileId, zaman damgaları, @Version) taşır.
- **Yetki katmanı**: roller ve izinler `authz/crm.json` ile tanımlıdır (kaynak × eylem). Her uç nokta `@RequirePermission` ile korunur. Bunun üzerine **erişim profilleri** (modül kümeleri) gelir ve `CrmController.exec` içinde modül bazında zorlanır.
- **Web UI**: React 19, Vite 6, TypeScript. Vite `/core` → 8102, `/crm` → 8106 yönlendirir.
- **Mobil**: Flutter (iOS hedefli). Oturum ve yetki bağlamı `AppSession` ile tutulur; çekmece ve ekranlar profilin açabildiği modüllere göre oluşur.
- **Demo verisi**: her backend başlangıcında yeniden yüklenir (`crm.demo.reset-on-startup`); yetki profilleri `AccessProfileDemoSeeder` ile kurulur.

## Varlıklar (başlıca)

Şirket, kişi, fırsat (aşamalar: Lead 10%, Qualified 25%, Proposal 50%, Negotiation 75%…), teklif (kalemler, indirim, vergi), sipariş (müşteri / tedarikçi yönü), ürün, etiket, departman, üye, erişim profili, aktivite, lead, destek talebi, sözleşme, form, hedef, gönderi/yorum/beğeni, not, ek, geri bildirim. Kayıt bazlı erişim: `records/{type}/{id}/access` (editör / okuyucu; tür: kullanıcı, departman, herkes).

## Akışlar

1. **Giriş**: platform login → CRM bağlamı (`/crm/api/authorization/context`) → izin ve modül listesi istemciye yazılır.
2. **Modül erişimi**: istek gelir → yol modüle çevrilir → profil modüle izin vermiyorsa 403 (`ModuleAccessDeniedException`).
3. **Teklif → sipariş**: teklif fırsata bağlanır, kalemler ürünlerden gelir, toplamlar sunucuda hesaplanır.
4. **Kayıt paylaşımı**: kayda editör/okuyucu olarak kullanıcı, departman veya herkes eklenir.
5. **Profil atama**: yönetici kullanıcıya erişim profili atar; kullanıcının bağlamı bir sonraki istekte güncellenir.

## Kullanım senaryoları

- Yönetici şirketin tüm modüllerine erişir, kullanıcı ve profil yönetir.
- Satış müdürü ekibin tüm satış kayıtlarını görür, yetki profili değiştirmez.
- Satış temsilcisi lead, fırsat, aktivite ve kişi yönetir; finans modülünü görmez.
- Finans kullanıcısı teklif, sipariş, sözleşme ve raporları görür; ürün ve lead ekranları yoktur.
- Katalog kullanıcısı yalnızca ürün, etiket ve ekleri görür.
- Kayıt sahibi, bir teklifi belirli bir kullanıcıyla paylaşır (editör) ve başka birine yalnızca okuma verir.

## Demo hesapları

Şifre: `Demo123!` (hepsi). Her backend başlangıcında yeniden yüklenir.

| E-posta | Ad | Rol | Erişim |
|---|---|---|---|
| admin@crm.test | Jordan Lee | Organization Administrator | Kısıtsız |
| manager@crm.test | Maya Chen | Satış müdürü | Kısıtsız |
| rep@crm.test | Ryan Brooks | Satış temsilcisi | Field Sales profili |
| rep2@crm.test | Sofia Martinez | Satış temsilcisi | Finance profili |
| viewer@crm.test | Sam Patel | İzleyici | Product Catalogue profili |

## Bu oturumda doğrulananlar

- Erişim profili uçtan uca çalışıyor: backend'de her kullanıcı profiline göre 200/403 alıyor (ayrıntı: `TEAMGRAM-SCREEN-MAP.md`).
- Mobil uygulama iOS simülatöründe derleniyor, çalışıyor ve giriş ekranı açılıyor (ekran görüntüsü alındı). `flutter analyze` hata vermeden geçti.

## Bilinen eksikler

- Mobil: giriş yapıp Finance / Catalogue kullanıcısının çekmecesini simülatörde dokunarak doğrulamadım; yetki kontrolü API seviyesinde doğrulandı. Tedarikçi siparişleri ekranı yok.
- Teamgram'da olup CRM'de olmayan alanlar: WhatsApp (şirket), kimlik no, vergi dairesi, teslimat adresi, fırsatta hatırlatıcı ve ilişkili kişi/ürünler, teklifte "toplamları gösterme".
- Teamgram'daki haber akışı paneli, pano grafikleri, takvim görünümü, otomasyon, AI asistanı, içe/dışa aktarma sihirbazı, e-posta gönderimi ve webhook teslimi henüz yok (`TEAMGRAM-SCREEN-MAP.md` sonundaki liste).
- Platform'da çalışma zamanında rol atama API'si yok; kullanıcı yetkisi CRM tarafındaki erişim profilleriyle yönetiliyor.
- Yönetici ilk denemede bir kez `access-profiles` için 403 aldı; tekrarlanmadı, kök neden bulunamadı.

## Durum

CRM'in çekirdeği (şirket, kişi, fırsat, teklif, sipariş, ürün, etiket, erişim hakları, erişim profilleri) backend, web ve mobil tarafta çalışıyor. Teamgram'ın tüm ekranlarının birebir karşılığı ve yukarıdaki eksikler tamamlanmadı; bu yüzden işi tam olarak "bitti" olarak kapatmıyorum.
