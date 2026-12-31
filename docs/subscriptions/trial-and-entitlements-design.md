# Deneme süresi ve abonelik erişimi (tasarım)

Durum: kararlar alındı, adım adım uygulanacak. Fiyatlandırma ve app bazlı ayrıntılar sonraya bırakıldı.

## 1. Hedef

- Yeni kayıt olan her organizasyon, her uygulama için deneme süresiyle başlar. Şimdilik süre 3 gün.
- Deneme ya da abonelik bittiğinde kullanıcı uygulama yerine **abonelik sayfasına** yönlendirilir. Veriler silinmez, tam kapatma yok.
- Kayıtlı mevcut organizasyonlar **sınırsız abonelik** alır ve bu kayıt abonelik tablosunda tutulur.
- Erişim kontrolü platformda yapılır; uygulamalar bu kararı platformdan alır.

## 2. Veri yapısı

Mevcut platform tabloları (`core` şeması) kullanılır. Yeni tablo gerekmez.

```
SubscriptionPlan (app başına plan)
  id, appId, code, name, isFree, trialDays, maxSeats, pricingUnit, sortOrder
  └─ SubscriptionPlanPrice (plan başına fiyat satırı)
       id, subscriptionPlanId, billingPeriod (MONTHLY|YEARLY|LIFETIME), amountCents, currency
  └─ SubscriptionPlanFeature (plan özellik maddeleri)

OrganizationSubscription (org bazlı abonelik — CRM, HRM, PMS)
  id, organizationId, appId, subscriptionPlanId, subscriptionPlanPriceId
  status (TRIALING|ACTIVE|PAST_DUE|CANCELLED|EXPIRED)
  startedAt, currentPeriodStart, currentPeriodEnd, trialEndsAt, cancelledAt
  autoRenew, externalSubscriptionId

ProfileSubscription (kullanıcı bazlı abonelik — USER modu uygulamalar)
  id, profileId, subscriptionPlanId, subscriptionPlanPriceId
  status, startedAt, currentPeriodStart, currentPeriodEnd, trialEndsAt, cancelledAt
  autoRenew, externalSubscriptionId
```

Sınırsız abonelik (mevcut kayıtlar için) şöyle temsil edilir:
- `status = ACTIVE`
- `currentPeriodEnd = NULL` (bitiş yok, süresiz)
- `subscriptionPlanId` = her uygulamanın `LEGACY` kodlu planı (`isFree = false`, `trialDays = 0`)
- `subscriptionPlanPriceId` = o plana bağlı `LIFETIME` fiyat satırı

Bu sayede hem kayıt tablolarda durur, hem de süresiz olduğu açıkça görünür. Fiyat satırının tutarı 0 ya da boş olabilir; ücretlendirme sonra eklenir.

## 3. Deneme süresi

- Süre her uygulama için `application.yml` dosyasında tanımlanır (örn. `subscription.trial-days: 3`). Plan kaydındaki `trialDays` bu değerden doldurulur.
- Şimdilik tüm uygulamalar 3 gün.
- Kayıt anında organizasyon için uygulama başına bir `TRIALING` kayıt açılır: `trialEndsAt = now + trialDays`.
- Aynı organizasyon, aynı uygulama için ikinci deneme alamaz. Kontrol: önceki kayıt varsa yeni deneme açılmaz.

## 4. Etkin durum

Durum okunurken hesaplanır, zamanlayıcı yok:

- `TRIALING` ve `trialEndsAt < now` → etkin durum **EXPIRED**
- `ACTIVE` (currentPeriodEnd boş ya da gelecekte) veya süresi dolmamış `TRIALING` → erişim var
- `PAST_DUE` → erişim var, uyarı gösterilir
- `CANCELLED`, `EXPIRED` → erişim yok

## 5. Erişim kontrolü (platform)

Kontrol platformda yapılır. Uygulamalar kendi mantığını yazmaz.

**Entitlement API:** `GET /core/api/entitlements?appId=...`

```json
{
  "appId": "...",
  "status": "TRIALING | ACTIVE | EXPIRED | NONE",
  "canAccess": true,
  "trialEndsAt": "2027-01-02T10:00:00Z",
  "daysLeft": 2,
  "plan": { "code": "LEGACY", "name": "Legacy" }
}
```

**Backend:** paylaşılan `JwtAuthenticationFilter` (platform-core) içinde, uygulamanın iş uç noktalarına gelen isteklerde etkin durum kontrol edilir. Erişim yoksa `402 SUBSCRIPTION_REQUIRED` döner. Sonuç kısa süre (ör. 60 sn) önbelleğe alınır.

Muaf tutulanlar: kimlik doğrulama, profil, abonelik/faturalama uç noktaları. Kullanıcının abonelik sayfasına ulaşabilmesi için bunlar açık kalır.

**UI:** Giriş sonrası entitlement alınır.
- Deneme sırasında üstte "X gün kaldı" şeridi gösterilir.
- Süre dolunca veya erişim yoksa kullanıcı **abonelik sayfasına** yönlendirilir. Uygulama içeriği gösterilmez.
- Abonelik sayfası platform tarafında tek bir yer olur. Plan kartları (ekran görüntüsündeki düzen), aylık/yıllık geçişi ve "Satın Al" butonu burada bulunur. Uygulamaya özel fiyatlandırma sonra eklenecek.

## 6. Kapsam

- Abonelik org bazlıdır. Kullanıcı bazlı abonelik yalnızca `USER` modu uygulamalarda kullanılır (`ProfileSubscription`).
- CRM için kullanıcı sayısı ve depolama kullanımı `usage` olarak ileride eklenebilir. Şimdilik kapsam dışı.
- HRM'de çalışan başına ücret yok.

## 7. Uygulama sırası

1. **Platform core:** `application.yml` ile deneme süresi okuma, kayıtta deneme açma, `LEGACY` plan ve sınırsız abonelik kaydı (mevcut organizasyonlar için), etkin durum hesabı, entitlement API, filtre.
2. **Platform UI:** abonelik sayfası iskeleti, yönlendirme.
3. **CRM** (pilot), sonra **HRM**.
4. **PMS, Comm, Booking, Accounting, Vault.**

Her adım kendi commit'inde. Veritabanı değişikliği (mevcut kayıtların sınırsız aboneliğe alınması) remote DB'ye uygulanmadan önce ayrıca onay istenecek.

## 8. Açık noktalar (sonra)

- Fiyatlar ve plan kartları içerikleri.
- Ödeme sağlayıcısı entegrasyonu (`PAST_DUE` davranışı dahil).
- Vault ve PMS'te mevcut 14 günlük denemenin 3 güne çekilmesi: şimdilik `application.yml` ile app bazlı ayarlanacak, değer 3 gün.
