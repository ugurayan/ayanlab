# Teamgram web ekranları ↔ CRM eşlemesi

Kaynak: `reference-screenshots/teamgram/web/` (14 ekran görüntüsü). Tüm ekranlar CRM UI (`ayanlab-crm-ui`, port 3106) ve backend (`/crm/api`, port 8106) ile eşlenmiştir. Kimlik/yetki platform `/core` üzerinden gelir; yetki kataloğu `authz/crm.json` içindedir.

## Ekran envanteri

| # | Teamgram ekranı | CRM karşılığı | Entity / tablo | Endpoint | Durum |
|---|---|---|---|---|---|
| 1–4 | Kayıt sihirbazı (hesap, ihtiyaç, şirket, şirket alanı) | Kapsam dışı (demo hesaplarla giriş) | — | — | Kapsam dışı |
| 5 | Satış › Fırsatlar pano (huni, kazanılan, kayıp nedenleri) | Dashboard + Opportunities (kanban) | `crm_opportunity` | `/crm/api/dashboard`, `/opportunities` | Var (kısmi grafik) |
| 6 | Haber akışı | Haber akışı (gönderi, yorum, beğeni) | `crm_post`, `crm_post_comment`, `crm_post_like` | `/crm/api/feed*` | Var |
| 7 | Satış › Müşteri adayları (pano, liste, sekanslar) | Leads (nitelendir, dönüştür, ele) | `crm_lead` | `/crm/api/leads*` | Var (sekans/otomasyon yok) |
| 7 | Satış › Teklifler / Siparişler / Sözleşmeler | Quotes, Orders, Contracts | `crm_quote`, `crm_sales_order`, `crm_contract` | `/quotes*`, `/orders*`, `/contracts*` | Var |
| 8 | Aktiviteler (liste: açık, tamamlanmış, çağrı listesi) | Activities (çağrı/görev/ziyaret/toplantı/e-posta) | `crm_activity` | `/crm/api/activities*` | Var (takvim görünümü yok) |
| 9 | Destek masası (pano, durum sayaçları) | Helpdesk (Inbox → In progress → Waiting → Resolved → Closed) | `crm_ticket` | `/crm/api/tickets*` | Var |
| 10 | Formlar (galeri: boş form, arama çağrıları, müşteri ziyaretleri, izin talebi, satış raporları, zaman çizelgesi, vardiya raporu) | Forms + galeri + doldurma + gönderimler | `crm_form_template`, `crm_form_submission` | `/crm/api/forms*` | Var (form tasarımcısı basit JSON alanı) |
| 11 | Veritabanı › Kişiler (liste, favoriler, etiketler) | Contacts | `crm_contact` | `/crm/api/contacts*` | Var |
| 11 | Veritabanı › Şirketler | Companies | `crm_company` | `/crm/api/companies*` | Var |
| 12 | Asistan (AI sohbet) | Kapsam dışı (yapay zekâ servisi gerektirir) | — | — | Kapsam dışı |
| 13 | Kontrol paneli: kullanıcılar, departman, erişim | Team (üyeler, departmanlar), erişim hakları (kayıt bazlı) | `crm_member`, `crm_department`, `crm_access_grant` | `/crm/api/members*`, `/departments*`, `/records/{type}/{id}/access` | Var |
| 13 | Kontrol paneli: sektör, bölge, ilişki türü, lead kaynağı, kayıp nedeni | Control panel › Listeler | `crm_lookup` | `/crm/api/settings/lookups*` | Var |
| 13 | Kontrol paneli: e-posta şablonları | Control panel › E-posta şablonları | `crm_email_template` | `/crm/api/settings/email-templates*` | Var (gönderim yok) |
| 13 | Kontrol paneli: webhook | Control panel › Webhooks | `crm_webhook` | `/crm/api/settings/webhooks*` | Var (teslimat yok) |
| 13 | Hedefler (Teamgram: Satış › Hedefler) | Goals | `crm_goal` | `/crm/api/goals*` | Var (ilerleme hesabı yok) |
| 13 | Ayarlar: profil, bildirim, tercih | My settings (tercihler, geri bildirim) | `crm_preference`, `crm_feedback` | `/crm/api/settings/*` | Var |

## Entity listesi (yeni eklenenler)

- `crm_lead`: ad, şirket/kişi adı, e-posta, telefon, kaynak, durum (NEW, CONTACTED, QUALIFIED, CONVERTED, DISQUALIFIED), puan (HOT/WARM/COLD), sektör, bölge, tahmini değer, kayıp nedeni, dönüştürülen fırsat.
- `crm_activity`: konu, tür (CALL, TODO, VISIT, MEETING, EMAIL), durum (OPEN/DONE), vade, atanan profil, ilişkili kayıt, süre, not.
- `crm_ticket`: konu, açıklama, durum, öncelik (LOW/NORMAL/HIGH/URGENT), kaynak, tür, kategori, şirket/kişi, atanan, çözüm zamanı.
- `crm_post`, `crm_post_comment`, `crm_post_like`: akış gönderisi, yorum, beğeni (profil başına tekil).
- `crm_contract`: başlık, durum (DRAFT, ACTIVE, EXPIRED, TERMINATED), şirket/kişi, başlangıç/bitiş, değer.
- `crm_form_template`, `crm_form_submission`: form tanımı (JSON alanlar), yayın durumu, gönderimler.
- `crm_lookup`: tür (INDUSTRY, REGION, RELATIONSHIP_TYPE, LEAD_SOURCE, LOSS_REASON, TICKET_SOURCE, TICKET_TYPE, TICKET_CATEGORY), kod, etiket, sıra.
- `crm_email_template`, `crm_webhook`, `crm_goal`.

Tüm tablolar `CrmBaseEntity` kolonlarını taşır: `org_id` (kiracı), `owner_profile_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `version`.

## Yetki (authz/crm.json)

Yeni kaynaklar: `leads`, `activities`, `tickets`, `feed`, `contracts`, `forms`, `goals` (+ mevcut `settings`).
- CRM_ALL (Yönetici): `crm:*:*`.
- CRM_SALES_FULL (Satış yöneticisi): yeni kaynakların tümü; hedefler yalnız okuma.
- CRM_SALES_CORE (Satış temsilcisi): lead/aktivite/destek/akış oluşturma ve güncelleme, sözleşme/form okuma.
- CRM_VIEWER (İzleyici): yeni kaynakların tümü okuma.

Doğrulandı: temsilci lead oluşturabiliyor; izleyici oluşturamıyor (403).

## Demo verisi

`TeamgramDemoSeeder` (Order 110) her başlangıçta yeni tabloları temizleyip yükler: 28 lookup, 5 lead, 6 aktivite, 4 destek talebi, 3 gönderi + yorum + beğeni, 3 sözleşme, 4 form (+4 gönderim), 2 e-posta şablonu, 2 webhook, 3 hedef.

## Bilinen eksikler (sonraki faz)

1. Haber akışı sağ paneli (bekleyenler, aktif fırsatlar/şirketler/kişiler listesi).
2. Pano grafikleri (zaman serisi, kazanma oranı, kayıp nedenleri) — API hazır, UI sadeleştirildi.
3. Aktiviteler takvim görünümü ve çağrı listesi özel görünümleri.
4. Lead sekansları ve otomasyon; Otomasyon modülü.
5. Form tasarımcısı (sürükle-bırak) — şimdilik JSON alanları.
6. E-posta gönderimi ve webhook teslimi (şablon/yapılandırma var, gönderim yok).
7. Asistan (AI) ve entegrasyonlar, içe/dışa aktarma sihirbazı, oyunlaştırma.
8. Kayıt sihirbazı (onboarding) — demo hesaplar kullanılıyor.

## Mobil (Flutter, iOS) — Teamgram anlık görüntüleriyle eşleme

Mobil uygulama `ayanlab-crm-mobile/lib/` altında, ekranlar snapshot'lara göre yazıldı:
- Giriş ve oturum: `features/auth/login_page.dart` (demo hesap çipleri), `app/session/session.dart` (profil yetkileri, kalıcı oturum).
- Açılış ekranı ve çekmece: `features/home/home_page.dart`, `app/nav/app_drawer.dart` (yalnızca profilin açabildiği modüller).
- Kişiler, şirketler: A–Z indeks, yıldız filtresi, yeni kayıt formu, erişim hakları satırı.
- Fırsatlar, teklifler (ALL/Draft/Sent… filtre çubuğu, toplam, kalem ekleyici, indirim % / Tutar), müşteri siparişleri, ürünler, etiket yönetimi.
- Erişim hakları (`features/access/access_rights_page.dart`): Sahip, Editörler / Okuyucular sekmeleri, Tüm kullanıcılar, Departmanlar, Kullanıcılar.
- Yönetim: Kullanıcılar (erişim profili atama), Departmanlar, Erişim profilleri (modül anahtarları).
- Ayarlar: hesap, "Add location to notes", Geri bildirim, Bildirim ayarları, Çıkış.
- Liste modülleri (salt okunur): leads, activities, tickets, contracts, goals, forms, feed.

Bilinen mobil eksikler: tedarikçi siparişleri ekranı yok (API hazır); Teamgram'daki WhatsApp (şirket), kimlik no, vergi dairesi, teslimat adresi alanları backend'de yok; fırsatta hatırlatıcı, ilişkili kişi/ürün alanları yok; teklifte "Do not show totals" yok; kişi/şirket için bağlantılı modüllerde düzenleme yok (yalnızca liste ve detay).

## Profil tabanlı erişim (erişim profilleri)

Platform'da çalışma zamanında rol atama API'si yok; bu yüzden kullanıcı bazlı yetki, CRM tarafında **erişim profili** (modül kümesi) olarak tanımlanır.

- Tablo: `crm_access_profile` (ad, açıklama, `modules` CSV). `crm_member.access_profile_id` NULL ise kullanıcı kısıtsızdır.
- Modül eşlemesi: `service/AccessModules.java` (21 modül, grup ve etiket) ve `forPath(uri)` ile `/crm/api/...` yolu → modül.
- Zorlama: `CrmController.exec` içinde her istekte `accessProfiles.assertAllowed(scope, module)`; yetki yoksa `ModuleAccessDeniedException` → 403.
- Kısıtsız kullanıcılar: `crm:*:*` (yönetici), `crm:access:manage` yetkisi olan kullanıcılar ve profili olmayan üyeler.
- API: `GET/POST /crm/api/access-profiles`, `PUT/DELETE /{id}`, `GET /access-profiles/modules`, `PUT /crm/api/members/{id}/access-profile`. Bağlam: `GET /crm/api/authorization/context` → `modules`, `restricted`, `moduleCatalog`.

Demo profiller (her başlangıçta yeniden yüklenir, `AccessProfileDemoSeeder`):

| Profil | Modüller | Kullanıcı |
|---|---|---|
| Finance | dashboard, reports, quotes, orders, contracts, companies, contacts, attachments, tags | Sofia Martinez (rep2) |
| Field Sales | dashboard, leads, contacts, companies, opportunities, activities, feed, attachments, tags | Ryan Brooks (rep) |
| Product Catalogue | dashboard, products, tags, attachments | Sam Patel (viewer) |

Doğrulama (bu oturumda, backend 8106 üzerinde, gerçek isteklerle):
- admin ve manager: kısıtsız; `products`, `quotes`, `contacts` 200.
- rep2 (Finance): `products` 403, `quotes` 200, `leads` 403.
- rep (Field Sales): `quotes` 403, `leads` 200.
- viewer (Catalogue): `contacts` 403, `quotes` 403, `products` 200.
- Backend logunda her reddetme `ModuleAccessDeniedException` olarak kayıtlı.
- Manager, `access-profiles` uç noktasında 403 alır: CRM_SALES_FULL politika grubunda `crm:access:read` yok (beklenen).

Not: Oturum açmış yönetici ilk denemede `access-profiles` için bir kez 403 aldı; sonraki denemelerde 200 döndü. Kök nedeni tespit edilemedi; izlenmeye devam edilmeli.
