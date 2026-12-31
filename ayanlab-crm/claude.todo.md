# Claude TODO — CRM demo, roller, doğrulama, yardım paneli

> Kaynak: kullanıcı isteği (2026-12-31). Sırayla uygulanır. Bitince `- [x]` + kısa not.
> Branch: `main_dec30`

## 1. Kayıt sonrası 3 gün demo
- [x] Kayıtta CRM için kişisel organizasyon oluştur (trial burada başlar). Kayıt sonrası 3 gün demo aktif. _(2026-12-31: `ayanlab.subscription.personal-org-apps`, AuthService.register. Mevcut kullanıcılar için backfill yok.)_
- [x] İlk kullanıcı `ORG ADMIN` rolünü alır ve bu role bağlı tüm permission'lar verilir. _(crm.json: ORG_ADMIN → CRM_ALL. Rolün DB'de olması için CRM katalog publish gerekir.)_
- [x] Demo süresince tüm sayfalara erişim açık. _(ORG_ADMIN tüm permission'lara sahip.)_

## 2. 3 gün sonunda yönlendirme
- [x] Süre dolunca `ORG ADMIN` veya `ORG BILLING ADMIN` rolü olan kullanıcı subscription sayfasına yönlendirilir. _(402 gövdesinde canManageSubscription.)_
- [x] Diğer kullanıcılara "yöneticinizle iletişime geçin" bilgisi gösterilir (yönlendirme yok). _(Kırmızı izin/abonelik satırı; yönlendirme yapılmaz.)_

## 3. Uygulama seviyesi varsayılan roller
- [x] `ORG ADMIN` (org seviyesinde en büyük rol, tüm permission'lar), `ORG FINANCE ADMIN`, `ORG USER ADMIN`, `ORG DOCUMENT ADMIN` CRM için platform "application roles" altında yüklensin. _(crm.json; ORG_BILLING_ADMIN de eklendi.)_
- [x] Gerekli ek rol/permission'lar tanımlansın. _(CRM_FINANCE, CRM_USER_ADMIN, CRM_DOCUMENT_ADMIN policy grupları.)_

## 4. E-posta ve telefon doğrulaması
- [x] Doğrulanmamışsa üstte kırmızı bir satır: "You have critical notifications" benzeri. _(AccountNotice; token ev/mv claim'leri.)_
- [x] Tıklanınca sağda panel: e-posta ve SMS doğrulama sayfalarına bağlantılar. _(Platform `/verify?channel=email|mobile` sayfası eklendi.)_
- [x] Doğrulanana kadar kalsın. Panelde demo'nun kaç gün kaldığı her zaman görünsün. _(Trial sırasında gün satırı her zaman görünür.)_

## 5. Üst bar yardım (guidance) paneli
- [x] Guidance ikonu her zaman üst barda olsun.
- [x] Modal yerine sağda panel açılsın: bulunulan sayfayla ilgili bilgi ve gerekli bağlantılar. _(SidePanel; açık sayfanın bölümündeki sayfalara linkler.)_
- [x] Tüm metinler çoklu dil desteği ile (şimdilik en ve tr tam, diğer diller İngilizce'ye düşer). _(Yeni metinler en/tr; diğer diller fallback.)_

## 6. Demo kısıtları
- [x] Demo süresince her sayfaya erişim.
- [x] Demo süresince kullanıcı ekleme kapalı; yalnızca aktif subscription ile açılır. _(OrganizationOnboardingService.decideJoin: ACTIVE değilse 409. CRM'de ayrı kullanıcı ekleme endpoint'i yok.)_
