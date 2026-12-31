# Deneme süresi ve abonelik erişimi (taslak tasarım)

Durum: taslak, onay bekliyor. Fiyatlandırma ayrı bir adımda ele alınacak.

## 1. Hedef

- Kayıt olan her organizasyon, her uygulama için sınırlı bir deneme süresiyle başlar (varsayılan 3 gün).
- Deneme ya da abonelik bittiğinde ve aktif abonelik yoksa uygulamaya erişim kapanır. Veriler silinmez.
- Aynı mantık tüm uygulamalarda çalışır: crm, hrm, pms, comm, booking, accounting, vault.
- Her uygulama kendi fiyat modelini kullanabilir (CRM: kullanıcı sayısı + depolama; HRM: çalışan ücreti yok).

## 2. Karar: süre nerede tutulur

Süre **kullanıcı profilinde değil, abonelik kaydında** tutulur. Gerekçe: CRM, HRM ve PMS org bazında satılıyor; bir organizasyonun denemesi, içindeki tek tek kullanıcılara bağlı olmamalı.

- Organizasyon bazlı uygulamalar (`AppSubscriptionModeEnum.ORGANIZATION` ya da `ORGANIZATION_AND_USER`): `core."OrganizationSubscription"` içindeki `trialEndsAt`.
- Kullanıcı bazlı uygulamalar (`USER`): `core."ProfileSubscription"` içindeki `trialEndsAt`.

Platformda bu tablolar, `SubscriptionStatusEnum` (TRIALING, ACTIVE, PAST_DUE, CANCELLED, EXPIRED) ve `trialDays` alanı zaten var. Yeni tablo gerekmez.

## 3. Deneme nasıl başlar

- Kayıt sırasında (organizasyon oluşturulurken ya da ilk kullanıcı kaydında) platform, o uygulamanın ücretsiz/deneme planını bulur ve bir `TRIALING` abonelik açar. `trialEndsAt = now + trialDays`.
- Bir organizasyon için uygulama başına deneme yalnızca bir kez açılır. Aynı kaydı tekrar yaratarak yeni deneme almak engellenir.
- `trialDays` plan bazında ayarlanır. Varsayılan 3 gün. Mevcut katalogda vault ve pms 14 gün kullanıyor; bunların 3 güne çekilip çekilmeyeceği onay bekliyor.

## 4. Etkin durum (effective status)

Durum okunurken hesaplanır, bir zamanlayıcıya gerek yok:

- `TRIALING` ve `trialEndsAt < now` → **EXPIRED** (etkin durum)
- `ACTIVE` ya da `TRIALING` (süre dolmamış) → erişim var
- `PAST_DUE` → erişim var, uyarı gösterilir (ödeme sağlayıcısı eklenince)
- `CANCELLED`, `EXPIRED` → erişim yok

## 5. Entitlement API (platform)

Yeni uç nokta: `GET /core/api/entitlements?appId=...`

Yanıt:
```json
{
  "appId": "...",
  "status": "TRIALING | ACTIVE | EXPIRED | NONE",
  "canAccess": true,
  "trialEndsAt": "2027-01-02T10:00:00Z",
  "daysLeft": 2,
  "plan": { "code": "CRM_PRO", "name": "CRM Pro" },
  "usage": { "seats": 4, "storageGb": 1.2 }
}
```

`usage` alanı CRM için (kullanıcı sayısı, depolama) ve ileride ücretlendirme için kullanılır. Diğer uygulamalarda boş kalabilir.

## 6. Erişim kontrolü

İki katman:

1. **UI:** Giriş sonrası entitlement alınır. Deneme sırasında üstte "X gün kaldı" şeridi çıkar. Süre dolduğunda uygulama içeriği yerine fiyat planları ekranı gösterilir (ekran görüntüsündeki kart düzeni: plan kartları, aylık/yıllık geçişi, "Satın Al" butonu).
2. **Backend:** Platform core'daki paylaşılan `JwtAuthenticationFilter` içinde, ilgili uygulamanın isteklerinde etkin durum kontrol edilir. Erişim yoksa `402` ve `SUBSCRIPTION_REQUIRED` kodu döner. Sonuç kısa süreli (ör. 60 sn) önbelleğe alınır.

Engellenen istekler: uygulamanın iş verisi uç noktaları. Engellenmeyenler: kimlik doğrulama, profil, faturalama/abonelik uç noktaları (kullanıcı ödeme yapabilsin diye).

## 7. Uygulama bazında notlar

| Uygulama | Mod | Fiyat modeli (taslak) | Mevcut katalog |
|---|---|---|---|
| CRM | ORGANIZATION | Kullanıcı başına aylık + depolama ek ücreti | Yok, eklenecek |
| HRM | ORGANIZATION | Org düzeyinde paket; çalışan başına ücret yok | Yok, eklenecek |
| PMS (ipms) | ORGANIZATION_AND_USER | Modül bazlı paketler | Var (14 gün) |
| Vault | USER / ORGANIZATION | Bireysel/aile/ekip planları | Var (14 gün) |
| Comm, Booking, Accounting | Belirlenecek | Belirlenecek | Yok |

Not: Pms'te zaten `SubscriptionAccount` ve `ModuleUpsellPage` var. Bunlar platformdaki abonelikle çakışmaması için entitlement kaynağı olarak platform kabul edilecek ve PMS'in kendi modeli buna bağlanacak.

## 8. Uygulama sırası

1. Platform core: deneme başlatma (kayıt hook'u), etkin durum hesabı, entitlement API, filtre.
2. Platform UI: abonelik/faturalama sayfası iskeleti.
3. CRM (pilot), sonra HRM.
4. PMS, Comm, Booking, Accounting, Vault.

Her adım kendi branch'inde commit edilecek.

## 9. Açık sorular

1. **Mevcut hesaplar:** Kayıtlı ama aboneliği olmayan organizasyonlar ne olsun? (a) Aktif sayılsın, (b) bugünden itibaren 3 günlük deneme alsın.
2. **Süre dolunca:** Tam kapatma (fiyat ekranı) mı, yoksa salt okunur mu?
3. **Vault ve PMS:** Mevcut 14 günlük deneme 3 güne çekilsin mi?
4. **Paylaşılan core değişikliği:** `JwtAuthenticationFilter` tüm uygulamaları etkiler. Bu değişikliğe onay veriyor musun, yoksa her uygulama kendi filtresinde mi kontrol etsin?
5. **Deneme kapsamı:** Organizasyon başına mı (önerilen), yoksa kullanıcı başına mı?
