# HRM Mobile — Rol, Akış ve Dil Kontrol Listesi

> Kapsam: `ayanlab-hrm/ayanlab-hrm-mobile` (Flutter). Kaynak akışlar: `ayanlab-hrm/docs/07_detayli_akis_adimlari.md`, `08_isveren_arayuzu.md`, `09_sistem_yoneticisi_uygulama_sorumlusu.md`, `05_ui_ekran_dokumani.md`.
> Durum: ✅ tamam · 🟡 kısmen / mock · ⬜ yok veya placeholder
> Kural: her madde bittiğinde durumu güncelle ve ilgili dosyayı yaz. Dil maddeleri her yeni ekran için de geçerli (aşağıda §4).

---

## 1. Rol × kabuk matrisi

Kabuk seçimi: `lib/core/security/hrm_profile.dart` (`HrmProfileKind`), menü kataloğu: `lib/core/nav/menu_catalog.dart`, yönlendirme: `lib/features/shell/main_shell.dart` (`screenForMenuId`).

| Rol | Dashboard | Alt sekmeler (en fazla 5) | Drawer ek öğeler | Varsayılan açılış | Durum |
|---|---|---|---|---|---|
| Worker / Staff | ✅ `worker_dashboard_page` | Shifts · Jobs · My work · Messages · Profile | Dashboard, Applications, Documents, Notifications, Support, Settings | Shifts (video S-01) | ⬜ |
| Organization (işveren) | ✅ `organization_dashboard_page` | Dashboard · Schedule · Jobs · Hours · Profile | Applications, Tasks, Workers, Locations, Organizations, Inbox, Finance, Documents | Dashboard | ⬜ |
| System Admin | ✅ `system_dashboard_page` | Dashboard · Reviews · Organizations · Audits · Profile | Jobs, Applications, Workers, Catalogs (roles/skills/brands), Inbox | Dashboard | ⬜ |
| User (dar yetki) | ✅ `user_dashboard_page` | Dashboard · Notifications · Support · Profile | Settings | Dashboard | ⬜ |

### 1.1 Placeholder (`MenuPlaceholderPage`) envanteri

Bu ekranlar "yapım aşamasında" gösteriyordu. Hepsi admin liste şablonuna (`AdminListPage`) bağlanır.

| Rol | Menü id | Durum |
|---|---|---|
| Organization | `tasks` | ⬜ |
| Organization | `workers` | ⬜ |
| Organization | `locations` | ⬜ |
| Organization | `organizations` | ⬜ |
| Organization | `inbox` | ⬜ |
| Organization | `finance` | ⬜ |
| Organization | `documents` | ⬜ |
| System Admin | `workers` | ⬜ |
| System Admin | `catalog-roles` | ⬜ |
| System Admin | `catalog-skills` | ⬜ |
| System Admin | `catalog-brands` | ⬜ |
| System Admin | `inbox` | ⬜ |

Doğrulama testi: her rolün `MenuCatalog` öğeleri için `screenForMenuId != null` (placeholder'a düşmemeli).

---

## 2. Akış kontrol listesi (AKIŞ-01 … AKIŞ-30)

| Akış | Konu | Ekran / dosya | Durum | Not |
|---|---|---|---|---|
| 01 | Giriş | `login_page.dart`, `otp_login_page.dart` | 🟡 | Mock oturum |
| 02 | Vardiya arama / filtre | `find_shifts_page.dart`, `shift_filters_sheet.dart` | 🟡 | Mock veri |
| 03 | Vardiya detayı + onay kapısı | `shift_detail_page.dart` | 🟡 | Onay kapısı var, screening akışı mock |
| 04 | Vardiya rezervasyonu | `shift_detail_page.dart`, `worker_store.dart` | 🟡 | |
| 05 | Pozisyon başvurusu | `position_access_page.dart` | 🟡 | |
| 06 | Quiz | `quiz_page.dart` | 🟡 | |
| 07 | Beceri doğrulama (telefon/video) | `skills_page.dart` | 🟡 | |
| 08 | Kıyafet fotoğrafı | `attire_page.dart` | 🟡 | |
| 09 | Sertifika / belge | `required_tasks_page.dart`, `my_photos_page.dart` | 🟡 | Sertifika tipi şeması yok |
| 10 | Yönetici onay kuyruğu | `reviews_page.dart` | 🟡 | Sistem rolü |
| 11 | Vardiya iptali (çalışan) | `my_work_page.dart` | 🟡 | |
| 12 | Bildirimler | `worker_notifications_page.dart`, `notifications_page.dart` | 🟡 | |
| 13 | Referans | `referral_page.dart` | 🟡 | |
| 14 | Asistan sohbeti | `messages_page.dart` | 🟡 | |
| 15 | Profil gücü | `profile_page.dart` | 🟡 | Worker dashboard'a bağlanacak |
| 16 | İş ilanları / Easy apply | `worker_jobs_page.dart` | 🟡 | |
| 17 | Kazanç özeti | `earnings_page.dart` | 🟡 | Ödeme yok (MVP kararı) |
| 18 | Çıkış / hesap silme | `account_pages.dart`, `settings_page.dart` | 🟡 | |
| 19 | Profil güncelleme / fotoğraf | `edit_profile_page.dart`, `my_photos_page.dart` | 🟡 | |
| 20 | Onboarding belge checklist | `onboarding_checklist_page.dart` | 🟡 | W-2 pazar eklentisi |
| 21 | Check-in / no-show | `my_work_page.dart`, `worker_store.dart` | 🟡 | |
| 22 | İşveren ilan oluşturma | `job_wizard.dart`, `create_flow.dart`, `schedule_flow.dart` | 🟡 | |
| 23 | Aday kabul / red | `applicant_page.dart`, `applications_page.dart` | 🟡 | Red nedeni beyaz liste |
| 24 | İlan iptali / değerlendirme | `hours_page.dart`, `job_detail_page.dart` | 🟡 | |
| 25 | Auto-hire / stop-hiring | `job_detail_page.dart`, `staffing_store.dart` | 🟡 | |
| 26 | İşveren kaydı / doğrulama | `register_page.dart` (worker kaydı) | ⬜ | İşveren doğrulama ekranı yok |
| 27 | Yapılandırma (dört göz) | — | ⬜ | Ekran yok |
| 28 | Katkı önerisi | `contribute_page.dart` | 🟡 | |
| 29 | Token yenileme | `hrm_api_client.dart` | ⬜ | Mock oturum |
| 30 | Favori çalışan | `applicant_page.dart`, `staffing_store.dart` | 🟡 | |

---

## 3. Dashboard ve menü doğrulama (rol bazlı)

- [x] Worker dashboard: profil gücü, sonraki vardiya, yapılacaklar (AKIŞ-15/20), hızlı işlemler
- [x] Organization dashboard: açık vardiya, bekleyen aday, onay bekleyen saat, doluluk, bugünkü vardiyalar, işe alım modu dağılımı
- [x] System dashboard: onay kuyrukları (beceri video/telefon, kıyafet, sertifika, işveren doğrulama), katalog sağlığı, son denetim kayıtları
- [x] User dashboard: hesap özeti, okunmamış bildirim, destek, dar yetki açıklaması
- [x] Her rolün alt sekme sayısı ≤ 5 ve her sekme gerçek bir ekrana gider
- [x] Varsayılan açılış ekranı role göre doğru (`MainShell._ensureSelection`)
- [x] Yetkisiz rolde yönetim öğeleri görünmez (`MenuCatalog.visibleFor`)

---

## 4. Çok dilli destek (25 dil)

Dil listesi: `lib/core/i18n/locale_catalog.dart` (en, zh, hi, es, ar, fr, bn, pt, id, ur, ru, de, ja, pcm, mr, vi, te, sw, ha, it, pl, uk, ro, nl, tr). RTL: `ar`, `ur`.

- [x] 25 ARB dosyasında anahtar seti birebir aynı (doğrulandı: 623 anahtar, eksik/fazla 0)
- [x] Yeni eklenen ekran/dashboard/admin/staffing/worker/auth metinleri 25 dilde çevrildi (bu turda 286 + 75 yeni anahtar; toplam çeviri 25 dil × yeni anahtar)
- [x] `flutter gen-l10n` sonrası derleme hatası yok
- [x] RTL (`ar`, `ur`) dashboard ve admin ekranlarında taşma yok (widget testi, 1.0x ve 1.4x yazı)
- [x] Ekran dosyalarında sabit İngilizce UI metni kalmadı: `test/localization_guard_test.dart` bunu her testte doğrular
- [ ] Veri katmanı metinleri yerelleştirilmedi (aşağıda 4.2)

### 4.1 Yerelleştirilen ekranlar

Bağlama: `final loc = AppLocalizations.of(context)!;` ve `loc.ui…` anahtarları. Dosyalar: `staffing/schedule_flow`, `create_flow`, `job_detail_page`, `applicant_page`, `job_wizard`, `jobs_page`, `account_pages`, `hours_page`, `dress_flow`, `schedule_page`, `applications_page`; `auth/register_page`, `login_page`; `worker/my_work_page`, `shift_detail_page`, `attire_page`, `shift_filters_sheet`, `position_access_page`, `worker_jobs_page`, `contribute_page`, `find_shifts_page`, `quiz_page`, `skills_page`, `messages_page`, `referral_page`, `otp_login_page`, `required_tasks_page`, `onboarding_checklist_page`, `worker_notifications_page`, `earnings_page`; `profile/profile_page`, `settings_page`, `terms_page`; `admin/reviews_page`; `shell/info_drawer`, `app_drawer`; `main.dart`.

### 4.2 Bilerek yerelleştirilmeyen veri metinleri

Bu dosyalar ekran iskeleti değil örnek/mock veri üretir. Yerelleştirmek için veriyi anahtar ya da enum ile taşımak gerekir; bu bir sonraki iş kalemi:

| Dosya | Neden |
|---|---|
| `core/mock/mock_data.dart` | Örnek kişi/bildirim içeriği |
| `features/admin/admin_screen_specs.dart` | Örnek kayıt satırları (kişi, şirket, belge adları); etiketler yerelleştirildi |
| `features/worker/worker_store.dart` | Örnek iş ve görev içeriği (ör. "Barista", "Banquet Captain") |
| `features/staffing/staffing_store.dart` | Örnek kıyafet/katalog etiketleri |
| `features/profile/photo_store.dart` | Store içinde üretilen inceleme mesajları; `loc` store'a taşınmalı |
| `features/*/*_api.dart` | Demo API yanıt metinleri |
| `staffing/schedule_flow.dart`'taki "Mark Bark" | Örnek çalışan adı (izinli) |

### 4.3 Sonuç

- Kalan UI-bağlamlı İngilizce literal: 0 (guard testi geçiyor).
- Yeni test: `test/localization_guard_test.dart` — ekran dosyalarına sabit İngilizce `Text`/`label`/`title`/`tooltip`/`hintText`/`subtitle` eklenirse başarısız olur.

---

## 5. Doğrulama komutları

```bash
cd ayanlab-hrm/ayanlab-hrm-mobile
flutter gen-l10n
flutter analyze
flutter test
```

Başlangıç: `flutter analyze` → 3 bilgi uyarısı, `flutter test` → 3/3.
Şu an: `flutter analyze` → aynı 3 önceden var olan bilgi uyarısı (`job_wizard.dart` `value` → `initialValue`), hata yok. `flutter test` → tüm testler geçiyor (navigasyon, ARB anahtar/yer tutucu uyumu, dashboard ve admin render matrisi, sabit metin guard testi).

Bilinen notlar:
- Para birimi: tüm tutarlar USD (`lib/core/format/money.dart`, `$1,234.50`). Adresler, telefon örnekleri ve konum etiketleri ABD formatında.
- Mock içerik (ad, şirket, bildirim metinleri) veri olarak İngilizce; UI etiketleri yerelleştirildi.
- `app_ha.arb` içindeki bozuk `profileUserSubtitle` (`{Roles}` yer tutucusu) düzeltildi.
