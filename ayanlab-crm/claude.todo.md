# Claude TODO — CRM demo, roller, doğrulama, yardım paneli

> Kaynak: kullanıcı isteği (2026-12-31). Sırayla uygulanır. Bitince `- [x]` + kısa not.
> Branch: `main_dec30`

## 1. Kayıt sonrası 3 gün demo
- [ ] Kayıtta CRM için kişisel organizasyon oluştur (trial burada başlar). Kayıt sonrası 3 gün demo aktif.
- [ ] İlk kullanıcı `ORG ADMIN` rolünü alır ve bu role bağlı tüm permission'lar verilir.
- [ ] Demo süresince tüm sayfalara erişim açık.

## 2. 3 gün sonunda yönlendirme
- [ ] Süre dolunca `ORG ADMIN` veya `ORG BILLING ADMIN` rolü olan kullanıcı subscription sayfasına yönlendirilir.
- [ ] Diğer kullanıcılara "yöneticinizle iletişime geçin" bilgisi gösterilir (yönlendirme yok).

## 3. Uygulama seviyesi varsayılan roller
- [ ] `ORG ADMIN` (org seviyesinde en büyük rol, tüm permission'lar), `ORG FINANCE ADMIN`, `ORG USER ADMIN`, `ORG DOCUMENT ADMIN` CRM için platform "application roles" altında yüklensin.
- [ ] Gerekli ek rol/permission'lar tanımlansın.

## 4. E-posta ve telefon doğrulaması
- [ ] Doğrulanmamışsa üstte kırmızı bir satır: "You have critical notifications" benzeri.
- [ ] Tıklanınca sağda panel: e-posta ve SMS doğrulama sayfalarına bağlantılar.
- [ ] Doğrulanana kadar kalsın. Panelde demo'nun kaç gün kaldığı her zaman görünsün.

## 5. Üst bar yardım (guidance) paneli
- [ ] Guidance ikonu her zaman üst barda olsun.
- [ ] Modal yerine sağda panel açılsın: bulunulan sayfayla ilgili bilgi ve gerekli bağlantılar.
- [ ] Tüm metinler çoklu dil desteği ile (şimdilik en ve tr tam, diğer diller İngilizce'ye düşer).

## 6. Demo kısıtları
- [ ] Demo süresince her sayfaya erişim.
- [ ] Demo süresince kullanıcı ekleme kapalı; yalnızca aktif subscription ile açılır.
