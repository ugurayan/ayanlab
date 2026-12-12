# CRM — Tamamlananlar

Son doğrulama: 2026-12-10 (yerel CRM backend 8106, platform 8102, VPS Postgres via `.env.remote`).

## Backend (ayanlab-crm-backend)

- Spring Boot CRM servisi ayağa kalkıyor; platform auth (`/core/api/login`) ve katalog yayını ile entegre.
- Domain ve tablolar (`crm.*`): departman, üye, şirket, kişi, fırsat (aşamalı), ürün, teklif, sipariş, belge satırları, not, hatırlatma, ek dosya, erişim hakkı, etiket, geri bildirim, tercih.
- Teklif (`Q-<yıl>-####`) ve sipariş (`SO-`/`PO-`) numaralandırma; satır bazlı toplam hesabı (vergi dahil/hariç, yüzde/tutar indirimi).
- Teklif kabul edilince siparişe dönüştürme (yalnızca ACCEPTED teklif).
- Kayıt bazlı erişim hakkı (görüntüleme/düzenleme, grant) ve yönetici baypası.
- Raporlar: dashboard, pipeline, gelir (yalnızca görülebilir kayıtlar).
- Not, hatırlatma (yalnızca sahibi düzenler), ek dosya (5 MB sınırı, indirme).
- Etiket kataloğu ve kayıt etiketleri; tercih ve geri bildirim.
- Hata yönetimi: 404/403/409/400/413 eşlemeleri (`CrmExceptionHandler`).
- Katalog: `src/main/resources/authz/crm.json` tek kaynak; roller, politika grupları, izinler ve 5 demo kullanıcı; açılışta platforma yayınlanıyor.
- Demo veri: `DemoDataSeeder` her başlangıçta org verisini silip yeniden yüklüyor (`crm.demo.reset-on-startup`, varsayılan true).
  - Sayılar: 3 departman, 5 üye, 7 şirket, 10 kişi, 7 fırsat, 4 teklif, 3 sipariş, 8 ürün, 8 not, 5 hatırlatma.

## Demo hesapları (şifre: `Demo123!`)

| E-posta | Rol | Ad |
|---|---|---|
| admin@crm.test | Organization Administrator | Jordan Lee |
| manager@crm.test | Sales Manager | Maya Chen |
| rep@crm.test | Sales Rep | Ryan Brooks |
| rep2@crm.test | Sales Rep | Sofia Martinez |
| viewer@crm.test | Viewer | Sam Patel |

Beşi de platform girişinde başarılı (`appKey=crm`).

## Doğrulanan uç noktalar (admin token, tüm başlıklarla)

`/crm/api/health`, `/dashboard`, `/companies`, `/contacts`, `/opportunities`, `/quotes`, `/orders`, `/products`, `/reports/pipeline` → 200.

## Çözülen sorunlar

- **CRM 403 hatası:** Kimlik doğrulama değil, eksik `X-Client-Refresh-Token` başlığı. `ClientHeadersArgumentResolver` iki başlığı da zorunlu tutuyor; eksikte NPE → 403. İki başlık gönderilince 200.
- **Demo kullanıcıların kaybolması:** `.env.remote` içinde `PLATFORM_DDL_AUTO=create-drop` ayarlıydı; platform yeniden başlayınca core tabloları düşürüldü. Ayar `update` yapıldı, CRM demo hesapları yeniden yayınlandı. Kayıt: `memory/feedback-never-restart-platform-with-create-drop.md`.
- **Katalog yayını:** CRM açılışta kataloğunu platforma yayınlıyor (`published catalog 'crm'`).

## Platform ile ilgili not

- Platform veritabanındaki `User` tablosu şu an 44 kayıt; düşen diğer uygulamaların kullanıcıları geri yüklenmedi.

## CRM UI (ayanlab-crm-ui) — tamamlandı (sunucu tarafı doğrulama)

- Stack: React 19 + Vite 6 + TypeScript (strict). `tsc -b` ve `vite build` hatasız. Dev port 3106; vite proxy `/core`→8102, `/crm`→8106.
- Giriş: demo hesapları ile platform girişi, yetki listesi `/crm/api/authorization/context` üzerinden alınır; butonlar izne göre gösterilir.
- Ekranlar: Dashboard, Reports (pipeline, 6 aylık gelir), Reminders, Companies, Contacts, Opportunities (sürükle-bırak kanban), Quotes (satırlı oluşturma, durum, siparişe dönüştürme), Orders (durum), Products, Team (üyeler, departmanlar), Settings (tercihler, geri bildirim).
- Vite proxy üzerinden doğrulanan: tüm okuma uç noktaları 200; yazma akışları 200 (teklif+satır oluşturma, SENT/ACCEPTED, teklif→sipariş, fırsat aşaması, sipariş durumu, şirket, departman, hatırlatma, tercih, geri bildirim).
- Tarayıcı ile görsel doğrulama YAPILAMADI: Playwright aracı başka bir oturumun tarayıcısında kilitli. Ekran görüntüsü kontrolü beklemede.
