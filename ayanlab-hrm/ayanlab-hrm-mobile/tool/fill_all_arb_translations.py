#!/usr/bin/env python3
"""Fill every HRM mobile ARB with complete translations for all catalog locales."""
from __future__ import annotations

import json
from pathlib import Path

ARB_DIR = Path(__file__).resolve().parents[1] / "lib" / "core" / "i18n"

# Complete string packs per locale. Keep {name} / {roles} placeholders.
# appName stays brand-stable.

TRANSLATIONS: dict[str, dict[str, str]] = {
    "de": {
        "appName": "AyanLab HRM",
        "tabHome": "Start",
        "tabSearch": "Entdecken",
        "tabNotifications": "Benachrichtigungen",
        "tabProfile": "Profil",
        "loginTitle": "Anmelden",
        "loginSubtitle": "Melden Sie sich an, um fortzufahren",
        "emailHint": "E-Mail",
        "passwordHint": "Passwort",
        "confirmPasswordHint": "Passwort bestätigen",
        "phoneHint": "Telefon",
        "nameHint": "Vollständiger Name",
        "signIn": "Anmelden",
        "signUp": "Registrieren",
        "forgotPassword": "Passwort vergessen?",
        "noAccountPrompt": "Noch kein Konto?",
        "createOne": "Konto erstellen",
        "haveAccountPrompt": "Bereits ein Konto?",
        "forgotTitle": "Passwort vergessen",
        "forgotSubtitle": "Geben Sie Ihre E-Mail ein, wir senden einen Reset-Link",
        "sendResetLink": "Reset-Link senden",
        "resetSent": "Reset-Link gesendet (Mock)",
        "skip": "Überspringen",
        "next": "Weiter",
        "getStarted": "Loslegen",
        "ob1Title": "Willkommen",
        "ob1Body": "Was diese App Ihnen bietet — Beispieltext.",
        "ob2Title": "Alles griffbereit",
        "ob2Body": "Erreichen Sie alles mit einem Tippen — Beispieltext.",
        "ob3Title": "Keine Updates verpassen",
        "ob3Body": "Sofort über wichtige Änderungen benachrichtigt werden — Beispieltext.",
        "ob4Title": "Jetzt starten",
        "ob4Body": "Konto erstellen und entdecken — Beispieltext.",
        "homeGreeting": "Willkommen zurück, {name}",
        "homeQuickActions": "Schnellaktionen",
        "homeRecent": "Aktuelle Updates",
        "fabLabel": "Neu",
        "searchHint": "Suchen...",
        "searchEmpty": "Keine Ergebnisse",
        "searchFilters": "Filter",
        "notificationsEmpty": "Keine Benachrichtigungen",
        "markAllRead": "Alle als gelesen markieren",
        "profileEdit": "Profil bearbeiten",
        "profileMemberSince": "Mitglied seit",
        "editProfileTitle": "Profil bearbeiten",
        "save": "Speichern",
        "changePhoto": "Foto ändern",
        "settingsTitle": "Einstellungen",
        "language": "Sprache",
        "systemDefault": "Systemstandard",
        "theme": "Design",
        "themeLight": "Hell",
        "themeDark": "Dunkel",
        "notificationsPrefs": "Benachrichtigungseinstellungen",
        "securityTitle": "Sicherheit & Datenschutz",
        "changePassword": "Passwort ändern",
        "twoFactor": "Zwei-Faktor-Authentifizierung",
        "activeSessions": "Aktive Sitzungen",
        "helpTitle": "Hilfe & Support",
        "faq": "Häufige Fragen",
        "contactSupport": "Support kontaktieren",
        "aboutTitle": "Über uns",
        "aboutBody": "Diese App wird von AyanLab entwickelt — Beispieltext.",
        "version": "Version",
        "termsTitle": "Nutzungsbedingungen",
        "termsBody": "Dies ist ein Beispieltext der Nutzungsbedingungen. Echte Inhalte folgen später.",
        "privacyTitle": "Datenschutzrichtlinie",
        "logout": "Abmelden",
        "mockNotice": "Beispieldaten — keine API-Verbindung",
        "menu": "Menü",
        "information": "Information",
        "signOut": "Abmelden",
        "switchWorkProfile": "Arbeitsprofil wechseln",
        "findJobs": "Jobs finden",
        "myApplications": "Meine Bewerbungen",
        "mySchedule": "Mein Plan",
        "apply": "Bewerben",
        "createJob": "Job erstellen",
        "jobs": "Jobs",
        "applications": "Bewerbungen",
        "schedule": "Plan",
        "dashboard": "Übersicht",
        "profileWorker": "Mitarbeiter",
        "profileOrganization": "Organisation",
        "profileSystem": "System-Admin",
        "comingSoon": "Demnächst — gesteuert über Rollen & Berechtigungen.",
        "aboutThisScreen": "Über diesen Bildschirm",
        "searchJobsHint": "Jobs in Ihrer Nähe suchen",
        "noOpenJobs": "Derzeit keine offenen Jobs.",
        "understaffed": "Unterbesetzt",
        "fullyStaffed": "Voll besetzt",
        "menuSectionMain": "Haupt",
        "menuSectionWorkspace": "Arbeitsbereich",
        "menuSectionCatalogs": "Kataloge",
        "menuSectionAccount": "Konto",
        "allJobs": "Alle Jobs",
        "documents": "Dokumente",
        "inbox": "Posteingang",
        "support": "Support",
        "tasks": "Aufgaben",
        "workers": "Mitarbeiter",
        "locations": "Standorte",
        "organization": "Organisation",
        "organizations": "Organisationen",
        "finance": "Finanzen",
        "jobRoles": "Jobrollen",
        "skills": "Fähigkeiten",
        "brands": "Marken",
        "audits": "Prüfungen",
        "profileWorkerSubtitle": "Schichten finden und bewerben",
        "profileOrganizationSubtitle": "Jobs veröffentlichen und Personal steuern",
        "profileSystemSubtitle": "Plattformkataloge und Audits",
        "rolesLabel": "Rollen: {roles}",
    },
    "tr": {
        "appName": "AyanLab HRM",
        "tabHome": "Ana Sayfa",
        "tabSearch": "Keşfet",
        "tabNotifications": "Bildirimler",
        "tabProfile": "Profil",
        "loginTitle": "Giriş Yap",
        "loginSubtitle": "Devam etmek için giriş yapın",
        "emailHint": "E-posta",
        "passwordHint": "Şifre",
        "confirmPasswordHint": "Şifre (tekrar)",
        "phoneHint": "Telefon",
        "nameHint": "Ad Soyad",
        "signIn": "Giriş Yap",
        "signUp": "Kayıt Ol",
        "forgotPassword": "Şifremi unuttum?",
        "noAccountPrompt": "Hesabınız yok mu?",
        "createOne": "Kayıt olun",
        "haveAccountPrompt": "Zaten hesabınız var mı?",
        "forgotTitle": "Şifremi Unuttum",
        "forgotSubtitle": "E-postanızı girin, sıfırlama bağlantısı gönderelim",
        "sendResetLink": "Sıfırlama bağlantısı gönder",
        "resetSent": "Sıfırlama bağlantısı gönderildi (mock)",
        "skip": "Atla",
        "next": "İleri",
        "getStarted": "Başla",
        "ob1Title": "Hoş Geldiniz",
        "ob1Body": "Uygulamanın size sundukları — örnek metin.",
        "ob2Title": "Her Şey Yanınızda",
        "ob2Body": "İhtiyacınız olana tek dokunuşla ulaşın — örnek metin.",
        "ob3Title": "Güncellemeleri Kaçırmayın",
        "ob3Body": "Önemli değişikliklerden anında haberdar olun — örnek metin.",
        "ob4Title": "Hemen Başlayın",
        "ob4Body": "Hesabınızı oluşturun ve keşfetmeye başlayın — örnek metin.",
        "homeGreeting": "Tekrar hoş geldin, {name}",
        "homeQuickActions": "Hızlı işlemler",
        "homeRecent": "Son güncellemeler",
        "fabLabel": "Yeni",
        "searchHint": "Ara...",
        "searchEmpty": "Sonuç yok",
        "searchFilters": "Filtreler",
        "notificationsEmpty": "Bildirim yok",
        "markAllRead": "Tümünü okundu işaretle",
        "profileEdit": "Profili düzenle",
        "profileMemberSince": "Üyelik tarihi",
        "editProfileTitle": "Profili düzenle",
        "save": "Kaydet",
        "changePhoto": "Fotoğrafı değiştir",
        "settingsTitle": "Ayarlar",
        "language": "Dil",
        "systemDefault": "Sistem varsayılanı",
        "theme": "Tema",
        "themeLight": "Açık",
        "themeDark": "Koyu",
        "notificationsPrefs": "Bildirim tercihleri",
        "securityTitle": "Güvenlik ve gizlilik",
        "changePassword": "Şifre değiştir",
        "twoFactor": "İki adımlı doğrulama",
        "activeSessions": "Aktif oturumlar",
        "helpTitle": "Yardım ve destek",
        "faq": "Sık sorulan sorular",
        "contactSupport": "Destek ile iletişim",
        "aboutTitle": "Hakkımızda",
        "aboutBody": "Bu uygulama AyanLab tarafından geliştirilmiştir — örnek metin.",
        "version": "Sürüm",
        "termsTitle": "Kullanım koşulları",
        "termsBody": "Bu örnek kullanım koşulları metnidir. Gerçek içerik sonra eklenecek.",
        "privacyTitle": "Gizlilik politikası",
        "logout": "Çıkış yap",
        "mockNotice": "Örnek veri — API bağlantısı yok",
        "menu": "Menü",
        "information": "Bilgi",
        "signOut": "Çıkış yap",
        "switchWorkProfile": "İş profilini değiştir",
        "findJobs": "İş bul",
        "myApplications": "Başvurularım",
        "mySchedule": "Programım",
        "apply": "Başvur",
        "createJob": "İş oluştur",
        "jobs": "İşler",
        "applications": "Başvurular",
        "schedule": "Program",
        "dashboard": "Panel",
        "profileWorker": "Çalışan / Personel",
        "profileOrganization": "Organizasyon",
        "profileSystem": "Sistem Yöneticisi",
        "comingSoon": "Yakında — roller ve izinlerle kontrol edilir.",
        "aboutThisScreen": "Bu ekran hakkında",
        "searchJobsHint": "Yakındaki işleri ara",
        "noOpenJobs": "Şu an açık iş yok.",
        "understaffed": "Eksik kadro",
        "fullyStaffed": "Tam kadro",
        "menuSectionMain": "Ana",
        "menuSectionWorkspace": "Çalışma alanı",
        "menuSectionCatalogs": "Kataloglar",
        "menuSectionAccount": "Hesap",
        "allJobs": "Tüm işler",
        "documents": "Belgeler",
        "inbox": "Gelen kutusu",
        "support": "Destek",
        "tasks": "Görevler",
        "workers": "Çalışanlar",
        "locations": "Lokasyonlar",
        "organization": "Organizasyon",
        "organizations": "Organizasyonlar",
        "finance": "Finans",
        "jobRoles": "İş rolleri",
        "skills": "Beceriler",
        "brands": "Markalar",
        "audits": "Denetimler",
        "profileWorkerSubtitle": "Vardiya bul ve başvur",
        "profileOrganizationSubtitle": "İş ilanı ver ve kadroyu yönet",
        "profileSystemSubtitle": "Platform katalogları ve denetimler",
        "rolesLabel": "Roller: {roles}",
    },
}


def load_more() -> None:
    """Import remaining language packs from sibling module if present."""
    more = Path(__file__).with_name("fill_all_arb_translations_more.py")
    if more.exists():
        ns: dict = {}
        exec(more.read_text(encoding="utf-8"), ns)
        TRANSLATIONS.update(ns["TRANSLATIONS"])


def apply() -> None:
    load_more()
    en = json.loads((ARB_DIR / "app_en.arb").read_text(encoding="utf-8"))
    keys = [k for k in en if not k.startswith("@")]
    missing_langs = []
    for code, pack in TRANSLATIONS.items():
        miss = [k for k in keys if k not in pack]
        if miss:
            missing_langs.append((code, miss[:5], len(miss)))
    if missing_langs:
        raise SystemExit(f"Incomplete packs: {missing_langs}")

    for code, pack in sorted(TRANSLATIONS.items()):
        ordered: dict = {"@@locale": code}
        for k in en:
            if k == "@@locale":
                continue
            if k.startswith("@"):
                ordered[k] = en[k]
                continue
            ordered[k] = pack[k]
            meta = f"@{k}"
            if meta in en:
                ordered[meta] = en[meta]
        path = ARB_DIR / f"app_{code}.arb"
        path.write_text(json.dumps(ordered, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"wrote {path.name} ({len(pack)} keys)")

    # Ensure EN untouched order but present
    print(f"packs: {len(TRANSLATIONS)} locales")


if __name__ == "__main__":
    apply()
