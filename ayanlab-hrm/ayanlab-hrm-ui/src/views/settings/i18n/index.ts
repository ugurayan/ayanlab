export const SETTINGS_TEXTS = {
  en: {
    hero: {
      title: "Settings",
      subtitle: "Configure your account and workspace."
    },
    sections: {
      account: { label: "Account", description: "Manage your public profile and private information." },
      security: { label: "Security", description: "Manage your password and 2-step verification preferences." },
      plan: { label: "Plan & Billing", description: "Manage your subscription plan, payment methods, and invoices." },
      notifications: { label: "Notifications", description: "Manage when you'll be notified on which channels." },
      team: { label: "Team", description: "Manage your existing team and change roles/permissions." },
      app: { label: "Application Settings", description: "Global workspace and application settings." },
      bank: { label: "Bank accounts", description: "Add and manage US ACH payout bank accounts." },
      cards: { label: "Credit cards", description: "Add and manage payment cards (tokenized; CVV not stored)." },
      org: { label: "Organization", description: "Organization profile and verification details." }
    }
  },
  de: {
    hero: {
      title: "Einstellungen",
      subtitle: "Account und Workspace konfigurieren."
    },
    sections: {
      account: { label: "Account", description: "Öffentliches Profil und private Daten verwalten." },
      security: { label: "Sicherheit", description: "Passwort und 2-Faktor-Präferenzen verwalten." },
      plan: { label: "Plan & Abrechnung", description: "Abonnement, Zahlungsmittel und Rechnungen verwalten." },
      notifications: { label: "Benachrichtigungen", description: "Wann und auf welchen Kanälen informiert wird." },
      team: { label: "Team", description: "Team verwalten und Rollen/Rechte ändern." },
      app: { label: "Applikations-Einstellungen", description: "Globale Workspace-Optionen." },
      bank: { label: "Bankkonten", description: "US ACH Auszahlungskonten verwalten." },
      cards: { label: "Kreditkarten", description: "Zahlungskarten verwalten (tokenisiert; kein CVV)." },
      org: { label: "Organisation", description: "Organisationsprofil und Verifizierungsdetails." }
    }
  },
  tr: {
    hero: {
      title: "Ayarlar",
      subtitle: "Hesabınızı ve çalışma alanınızı yapılandırın."
    },
    sections: {
      account: { label: "Hesap", description: "Genel profilinizi ve özel bilgileri yönetin." },
      security: { label: "Güvenlik", description: "Şifre ve 2 adımlı doğrulama tercihlerini yönetin." },
      plan: { label: "Plan & Faturalama", description: "Abonelik, ödeme yöntemleri ve faturalar." },
      notifications: { label: "Bildirimler", description: "Hangi kanalda ne zaman bilgilendirileceğinizi yönetin." },
      team: { label: "Ekip", description: "Mevcut ekibi yönetin ve roller/izinleri değiştirin." },
      app: { label: "Uygulama ayarları", description: "Global çalışma alanı ayarları." },
      bank: { label: "Banka hesapları", description: "US ACH ödeme hesaplarını yönetin." },
      cards: { label: "Kredi kartları", description: "Ödeme kartlarını yönetin (tokenize; CVV saklanmaz)." },
      org: { label: "Organizasyon", description: "Organizasyon profili ve doğrulama detayları." }
    }
  },
  uk: {
    hero: {
      title: "Налаштування",
      subtitle: "Налаштуйте обліковий запис і робочий простір."
    },
    sections: {
      account: { label: "Обліковий запис", description: "Керуйте публічним профілем і приватною інформацією." },
      security: { label: "Безпека", description: "Керуйте паролем і двофакторною автентифікацією." },
      plan: { label: "План і оплата", description: "Керуйте підпискою, способами оплати та рахунками." },
      notifications: { label: "Сповіщення", description: "Керуйте каналами та часом сповіщень." },
      team: { label: "Команда", description: "Керуйте командою та змінюйте ролі/дозволи." },
      app: { label: "Налаштування застосунку", description: "Глобальні налаштування робочого простору." },
      bank: { label: "Банківські рахунки", description: "Керуйте US ACH рахунками для виплат." },
      cards: { label: "Кредитні картки", description: "Керуйте картками (токенізація; CVV не зберігається)." },
      org: { label: "Організація", description: "Профіль організації та дані верифікації." }
    }
  }
} as const;

export const FOOTER_TEXTS = {
  en: { cancel: "Cancel", save: "Save" },
  de: { cancel: "Abbrechen", save: "Speichern" },
  tr: { cancel: "Vazgeç", save: "Kaydet" },
  uk: { cancel: "Скасувати", save: "Зберегти" }
} as const;

export const APP_SETTINGS_TEXTS = {
  en: {
    title: "Application Settings",
    description: "Configure global options for this staffing portal workspace.",
    language: "Default language",
    timeZone: "Time zone",
  },
  de: {
    title: "Applikations-Einstellungen",
    description: "Globale Optionen für diesen Staffing-Portal-Workspace konfigurieren.",
    language: "Standardsprache",
    timeZone: "Zeitzone",
  },
  tr: {
    title: "Uygulama ayarları",
    description: "Bu staffing portal çalışma alanı için genel seçenekleri yapılandırın.",
    language: "Varsayılan dil",
    timeZone: "Saat dilimi",
  },
  uk: {
    title: "Налаштування застосунку",
    description: "Налаштуйте глобальні параметри цього робочого простору кадрового порталу.",
    language: "Мова за замовчуванням",
    timeZone: "Часовий пояс",
  },
} as const;

export const ACCOUNT_TEXTS = {
  en: {
    title: "Account",
    pending: "Your changes are pending admin approval",
    chip: "Pending",
    profile: {
      title: "Profile Information",
      name: "Full Name",
      namePlaceholder: "Enter your full name",
      company: "Company",
      companyPlaceholder: "Enter your company name",
      titleLabel: "Job Title",
      titlePlaceholder: "Enter your job title",
      notes: "Bio",
      notesHint: "Tell us about yourself",
      notesPlaceholder: "Enter your bio"
    },
    personal: {
      title: "Personal Information",
      email: "Email",
      emailPlaceholder: "Enter your email",
      phone: "Phone",
      phonePlaceholder: "Enter your phone number",
      country: "Country",
      countryPlaceholder: "Enter your country",
      language: "Language",
      languagePlaceholder: "Select language",
      verify: "Verify",
      verified: "Verified"
    },
    languages: {
      title: "Languages & Levels",
      codePlaceholder: "Language (e.g. English)",
      levelBasic: "Basic",
      levelIntermediate: "Intermediate",
      levelAdvanced: "Advanced",
      levelNative: "Native",
      add: "+ Add language"
    },
    workLegal: {
      title: "Work & Legal",
      workPermit: "Work permit",
      workPermitPlaceholder: "e.g. B-permit, EU citizen",
      drivingLicence: "Driving licence",
      drivingLicencePlaceholder: "e.g. Category B",
      itin: "ITIN",
      itinPlaceholder: "Mock ITIN",
      employerId: "Employer ID",
      employerIdPlaceholder: "Mock Employer ID",
      ssn: "SSN",
      ssnPlaceholder: "Mock SSN",
      show: "Show",
      hide: "Hide"
    },
    actions: {
      edit: "Edit",
      cancel: "Cancel",
      save: "Save"
    },
    modal: {
      title: "Confirm Changes",
      body: "Your changes will be submitted for admin approval. Are you sure you want to continue?",
      submit: "Submit for Approval"
    }
  },
  de: {
    title: "Account",
    pending: "Ihre Änderungen warten auf Admin-Genehmigung",
    chip: "Ausstehend",
    profile: {
      title: "Profilinformationen",
      name: "Vollständiger Name",
      namePlaceholder: "Vollständigen Namen eingeben",
      company: "Unternehmen",
      companyPlaceholder: "Unternehmensname eingeben",
      titleLabel: "Jobtitel",
      titlePlaceholder: "Jobtitel eingeben",
      notes: "Bio",
      notesHint: "Erzählen Sie uns über sich",
      notesPlaceholder: "Bio eingeben"
    },
    personal: {
      title: "Persönliche Informationen",
      email: "E-Mail",
      emailPlaceholder: "E-Mail eingeben",
      phone: "Telefon",
      phonePlaceholder: "Telefonnummer eingeben",
      country: "Land",
      countryPlaceholder: "Land eingeben",
      language: "Sprache",
      languagePlaceholder: "Sprache auswählen",
      verify: "Verifizieren",
      verified: "Verifiziert"
    },
    languages: {
      title: "Sprachen & Niveaus",
      codePlaceholder: "Sprache (z. B. Englisch)",
      levelBasic: "Grundkenntnisse",
      levelIntermediate: "Mittel",
      levelAdvanced: "Fortgeschritten",
      levelNative: "Muttersprache",
      add: "+ Sprache hinzufügen"
    },
    workLegal: {
      title: "Arbeit & Rechtliches",
      workPermit: "Arbeitserlaubnis",
      workPermitPlaceholder: "z. B. B-Bewilligung, EU-Bürger",
      drivingLicence: "Führerschein",
      drivingLicencePlaceholder: "z. B. Kategorie B",
      itin: "ITIN",
      itinPlaceholder: "Mock ITIN",
      employerId: "Arbeitgeber-ID",
      employerIdPlaceholder: "Mock Arbeitgeber-ID",
      ssn: "SSN",
      ssnPlaceholder: "Mock SSN",
      show: "Anzeigen",
      hide: "Verbergen"
    },
    actions: {
      edit: "Bearbeiten",
      cancel: "Abbrechen",
      save: "Speichern"
    },
    modal: {
      title: "Änderungen bestätigen",
      body: "Ihre Änderungen werden zur Admin-Genehmigung eingereicht. Sind Sie sicher, dass Sie fortfahren möchten?",
      submit: "Zur Genehmigung einreichen"
    }
  },
  tr: {
    title: "Hesap",
    pending: "Değişiklikleriniz admin onayı bekliyor",
    chip: "Beklemede",
    profile: {
      title: "Profil Bilgileri",
      name: "Tam Ad",
      namePlaceholder: "Tam adınızı girin",
      company: "Şirket",
      companyPlaceholder: "Şirket adınızı girin",
      titleLabel: "İş Unvanı",
      titlePlaceholder: "İş unvanınızı girin",
      notes: "Biyografi",
      notesHint: "Kendinizden bahsedin",
      notesPlaceholder: "Biyografinizi girin"
    },
    personal: {
      title: "Kişisel Bilgiler",
      email: "E-posta",
      emailPlaceholder: "E-postanızı girin",
      phone: "Telefon",
      phonePlaceholder: "Telefon numaranızı girin",
      country: "Ülke",
      countryPlaceholder: "Ülkenizi girin",
      language: "Dil",
      languagePlaceholder: "Dil seçin",
      verify: "Doğrula",
      verified: "Doğrulandı"
    },
    languages: {
      title: "Diller ve Seviyeler",
      codePlaceholder: "Dil (örn. İngilizce)",
      levelBasic: "Temel",
      levelIntermediate: "Orta",
      levelAdvanced: "İleri",
      levelNative: "Ana dil",
      add: "+ Dil ekle"
    },
    workLegal: {
      title: "İş ve Yasal",
      workPermit: "Çalışma izni",
      workPermitPlaceholder: "örn. B izni, AB vatandaşı",
      drivingLicence: "Ehliyet",
      drivingLicencePlaceholder: "örn. B sınıfı",
      itin: "ITIN",
      itinPlaceholder: "Mock ITIN",
      employerId: "İşveren ID",
      employerIdPlaceholder: "Mock İşveren ID",
      ssn: "SSN",
      ssnPlaceholder: "Mock SSN",
      show: "Göster",
      hide: "Gizle"
    },
    actions: {
      edit: "Düzenle",
      cancel: "İptal",
      save: "Kaydet"
    },
    modal: {
      title: "Değişiklikleri Onayla",
      body: "Değişiklikleriniz admin onayı için gönderilecektir. Devam etmek istediğinizden emin misiniz?",
      submit: "Onay İçin Gönder"
    }
  },
  uk: {
    title: "Обліковий запис",
    pending: "Ваші зміни очікують схвалення адміністратора",
    chip: "Очікує",
    profile: {
      title: "Інформація профілю",
      name: "Повне ім’я",
      namePlaceholder: "Введіть повне ім’я",
      company: "Компанія",
      companyPlaceholder: "Введіть назву компанії",
      titleLabel: "Посада",
      titlePlaceholder: "Введіть посаду",
      notes: "Біографія",
      notesHint: "Розкажіть про себе",
      notesPlaceholder: "Введіть біографію"
    },
    personal: {
      title: "Особиста інформація",
      email: "Електронна пошта",
      emailPlaceholder: "Введіть електронну пошту",
      phone: "Телефон",
      phonePlaceholder: "Введіть номер телефону",
      country: "Країна",
      countryPlaceholder: "Введіть країну",
      language: "Мова",
      languagePlaceholder: "Оберіть мову",
      verify: "Підтвердити",
      verified: "Підтверджено"
    },
    languages: {
      title: "Мови та рівні",
      codePlaceholder: "Мова (напр. англійська)",
      levelBasic: "Базовий",
      levelIntermediate: "Середній",
      levelAdvanced: "Просунутий",
      levelNative: "Рідна",
      add: "+ Додати мову"
    },
    workLegal: {
      title: "Робота та правові дані",
      workPermit: "Дозвіл на роботу",
      workPermitPlaceholder: "напр. дозвіл B, громадянин ЄС",
      drivingLicence: "Посвідчення водія",
      drivingLicencePlaceholder: "напр. категорія B",
      itin: "ITIN",
      itinPlaceholder: "Mock ITIN",
      employerId: "ID роботодавця",
      employerIdPlaceholder: "Mock ID роботодавця",
      ssn: "SSN",
      ssnPlaceholder: "Mock SSN",
      show: "Показати",
      hide: "Сховати"
    },
    actions: {
      edit: "Редагувати",
      cancel: "Скасувати",
      save: "Зберегти"
    },
    modal: {
      title: "Підтвердити зміни",
      body: "Ваші зміни буде надіслано на схвалення адміністратора. Продовжити?",
      submit: "Надіслати на схвалення"
    }
  }
} as const;

export const SECURITY_TEXTS = {
  en: {
    title: "Security",
    password: {
      title: "Password",
      hint: "Use at least 8 characters with a number or symbol.",
      current: "Current Password",
      new: "New Password",
      repeat: "Repeat new password",
      forgot: "Forgot password?",
      apply: "Apply",
      mismatch: "Passwords do not match.",
      strengthWeak: "Weak",
      strengthFair: "Fair",
      strengthGood: "Good",
      strengthStrong: "Strong"
    },
    preferences: {
      title: "Security Preferences",
      twoStep: {
        label: "Two-Factor Authentication",
        description: "Add an extra layer of security to your account"
      },
      rotate: {
        label: "Rotate Password",
        description: "Automatically rotate password every 90 days"
      }
    },
    notices: {
      forgotDemo: "Forgot password needs the account service in this demo.",
      passwordUpdated: "Password updated for this demo session.",
      accountKept: "Account kept.",
      accountDeleteRequested: "Account delete requested for this demo session."
    },
    delete: {
      title: "Delete account",
      heading: "Permanently delete account?",
      body: "All of your data will be lost, and you will not be able to restore this AyanLab account.",
      confirmLabel: "Type DELETE to confirm",
      keep: "Keep account",
      delete: "Delete account",
      hint: "Demo only — no live account service is called."
    }
  },
  de: {
    title: "Sicherheit",
    password: {
      title: "Passwort",
      hint: "Mindestens 8 Zeichen mit Zahl oder Symbol.",
      current: "Aktuelles Passwort",
      new: "Neues Passwort",
      repeat: "Neues Passwort wiederholen",
      forgot: "Passwort vergessen?",
      apply: "Übernehmen",
      mismatch: "Passwörter stimmen nicht überein.",
      strengthWeak: "Schwach",
      strengthFair: "Mittel",
      strengthGood: "Gut",
      strengthStrong: "Stark"
    },
    preferences: {
      title: "Sicherheitseinstellungen",
      twoStep: {
        label: "Zwei-Faktor-Authentifizierung",
        description: "Extra Sicherheitsebene für Ihr Konto"
      },
      rotate: {
        label: "Passwort rotieren",
        description: "Passwort automatisch alle 90 Tage rotieren"
      }
    },
    notices: {
      forgotDemo: "Passwort vergessen erfordert den Account-Service in dieser Demo.",
      passwordUpdated: "Passwort für diese Demo-Sitzung aktualisiert.",
      accountKept: "Konto behalten.",
      accountDeleteRequested: "Kontolöschung für diese Demo-Sitzung angefordert."
    },
    delete: {
      title: "Konto löschen",
      heading: "Konto dauerhaft löschen?",
      body: "Alle Daten gehen verloren und dieses AyanLab-Konto kann nicht wiederhergestellt werden.",
      confirmLabel: "DELETE eingeben zur Bestätigung",
      keep: "Konto behalten",
      delete: "Konto löschen",
      hint: "Nur Demo — kein Live-Konto-Service."
    }
  },
  tr: {
    title: "Güvenlik",
    password: {
      title: "Şifre",
      hint: "En az 8 karakter; sayı veya sembol kullanın.",
      current: "Mevcut Şifre",
      new: "Yeni Şifre",
      repeat: "Yeni şifreyi tekrarlayın",
      forgot: "Şifremi unuttum?",
      apply: "Uygula",
      mismatch: "Şifreler eşleşmiyor.",
      strengthWeak: "Zayıf",
      strengthFair: "Orta",
      strengthGood: "İyi",
      strengthStrong: "Güçlü"
    },
    preferences: {
      title: "Güvenlik Tercihleri",
      twoStep: {
        label: "İki Faktörlü Kimlik Doğrulama",
        description: "Hesabınıza ek güvenlik katmanı ekleyin"
      },
      rotate: {
        label: "Şifre Döndür",
        description: "Şifreyi otomatik olarak her 90 günde bir değiştir"
      }
    },
    notices: {
      forgotDemo: "Şifremi unuttum bu demoda hesap servisine ihtiyaç duyar.",
      passwordUpdated: "Şifre bu demo oturumu için güncellendi.",
      accountKept: "Hesap korundu.",
      accountDeleteRequested: "Hesap silme bu demo oturumu için istendi."
    },
    delete: {
      title: "Hesabı sil",
      heading: "Hesabı kalıcı olarak silmek istiyor musunuz?",
      body: "Tüm verileriniz silinir ve bu AyanLab hesabı geri getirilemez.",
      confirmLabel: "Onaylamak için DELETE yazın",
      keep: "Hesabı koru",
      delete: "Hesabı sil",
      hint: "Yalnızca demo — canlı hesap servisi çağrılmaz."
    }
  },
  uk: {
    title: "Безпека",
    password: {
      title: "Пароль",
      hint: "Використовуйте щонайменше 8 символів із цифрою або спеціальним знаком.",
      current: "Поточний пароль",
      new: "Новий пароль",
      repeat: "Повторіть новий пароль",
      forgot: "Забули пароль?",
      apply: "Застосувати",
      mismatch: "Паролі не збігаються.",
      strengthWeak: "Слабкий",
      strengthFair: "Середній",
      strengthGood: "Добрий",
      strengthStrong: "Надійний"
    },
    preferences: {
      title: "Параметри безпеки",
      twoStep: {
        label: "Двофакторна автентифікація",
        description: "Додайте додатковий рівень захисту облікового запису"
      },
      rotate: {
        label: "Ротація пароля",
        description: "Автоматично змінювати пароль кожні 90 днів"
      }
    },
    notices: {
      forgotDemo: "Відновлення пароля в цій демо потребує сервісу облікових записів.",
      passwordUpdated: "Пароль оновлено для цієї демо-сесії.",
      accountKept: "Обліковий запис збережено.",
      accountDeleteRequested: "Запит на видалення облікового запису надіслано (демо)."
    },
    delete: {
      title: "Видалити обліковий запис",
      heading: "Видалити обліковий запис назавжди?",
      body: "Усі ваші дані буде втрачено, і цей обліковий запис AyanLab не можна відновити.",
      confirmLabel: "Введіть DELETE для підтвердження",
      keep: "Залишити обліковий запис",
      delete: "Видалити обліковий запис",
      hint: "Лише демо — живий сервіс облікових записів не викликається."
    }
  }
} as const;

export const PLAN_TEXTS = {
  en: {
    title: "Plan & Billing",
    description: "Manage your subscription, payment methods, and invoices.",
    planName: "Pro plan",
    planDetail: "Up to 50 active workers and locations.",
    price: "CHF 89 / month",
    changePlan: "Change plan"
  },
  de: {
    title: "Plan & Abrechnung",
    description: "Abonnement, Zahlungsmittel und Rechnungen verwalten.",
    planName: "Pro-Plan",
    planDetail: "Bis zu 50 aktive Mitarbeitende und Standorte.",
    price: "CHF 89 / Monat",
    changePlan: "Plan ändern"
  },
  tr: {
    title: "Plan & Faturalama",
    description: "Aboneliğinizi, ödeme yöntemlerinizi ve faturalarınızı yönetin.",
    planName: "Pro plan",
    planDetail: "50 aktif çalışana ve lokasyona kadar.",
    price: "CHF 89 / ay",
    changePlan: "Planı değiştir"
  },
  uk: {
    title: "План і оплата",
    description: "Керуйте підпискою, способами оплати та рахунками.",
    planName: "План Pro",
    planDetail: "До 50 активних працівників і локацій.",
    price: "CHF 89 / місяць",
    changePlan: "Змінити план"
  }
} as const;

export const NOTIFICATION_TEXTS = {
  en: {
    title: "Notifications",
    alerts: {
      title: "Alerts",
      communication: { label: "Communication", description: "Get news, announcements, and product updates." },
      security: { label: "Security", description: "Get important notifications about your account security." },
      meetups: { label: "Meetups", description: "Get an email when a meetup is posted close to my location." }
    },
    activity: {
      title: "Account activity",
      comments: { label: "Someone comments on one of my items", description: "Emails about comments" },
      mentions: { label: "Someone mentions me", description: "Mentions in comments or notes" },
      follows: { label: "Someone follows me", description: "New followers" },
      replies: { label: "Someone replies to my job posting", description: "Applications and replies" }
    }
  },
  de: {
    title: "Benachrichtigungen",
    alerts: {
      title: "Hinweise",
      communication: { label: "Kommunikation", description: "News, Ankündigungen und Produkt-Updates erhalten." },
      security: { label: "Sicherheit", description: "Wichtige Hinweise zur Kontosicherheit erhalten." },
      meetups: { label: "Meetups", description: "E-Mail, wenn ein Meetup in meiner Nähe veröffentlicht wird." }
    },
    activity: {
      title: "Kontoaktivität",
      comments: { label: "Jemand kommentiert eines meiner Elemente", description: "E-Mails zu Kommentaren" },
      mentions: { label: "Jemand erwähnt mich", description: "Erwähnungen in Kommentaren oder Notizen" },
      follows: { label: "Jemand folgt mir", description: "Neue Follower" },
      replies: { label: "Jemand antwortet auf meine Stellenanzeige", description: "Bewerbungen und Antworten" }
    }
  },
  tr: {
    title: "Bildirimler",
    alerts: {
      title: "Uyarılar",
      communication: { label: "İletişim", description: "Haberler, duyurular ve ürün güncellemeleri alın." },
      security: { label: "Güvenlik", description: "Hesap güvenliğiniz hakkında önemli bildirimler alın." },
      meetups: { label: "Buluşmalar", description: "Yakınımda bir buluşma yayınlandığında e-posta alın." }
    },
    activity: {
      title: "Hesap etkinliği",
      comments: { label: "Bir öğeme yorum yapıldığında", description: "Yorum e-postaları" },
      mentions: { label: "Benden bahsedildiğinde", description: "Yorum veya notlarda bahsetmeler" },
      follows: { label: "Biri beni takip ettiğinde", description: "Yeni takipçiler" },
      replies: { label: "İş ilanıma yanıt geldiğinde", description: "Başvurular ve yanıtlar" }
    }
  },
  uk: {
    title: "Сповіщення",
    alerts: {
      title: "Сповіщення",
      communication: { label: "Комунікація", description: "Отримуйте новини, оголошення та оновлення продукту." },
      security: { label: "Безпека", description: "Отримуйте важливі сповіщення про безпеку облікового запису." },
      meetups: { label: "Зустрічі", description: "Отримуйте лист, коли поруч з’являється зустріч." }
    },
    activity: {
      title: "Активність облікового запису",
      comments: { label: "Хтось коментує мій елемент", description: "Листи про коментарі" },
      mentions: { label: "Хтось згадує мене", description: "Згадки в коментарях або нотатках" },
      follows: { label: "Хтось підписується на мене", description: "Нові підписники" },
      replies: { label: "Хтось відповідає на мою вакансію", description: "Заявки та відповіді" }
    }
  }
} as const;

export const TEAM_TEXTS = {
  en: {
    title: "Team",
    addLabel: "Add team member",
    emailPlaceholder: "Enter email",
    invite: "Invite",
    remove: "Remove",
    roles: { admin: "Admin", write: "Write", read: "Read" }
  },
  de: {
    title: "Team",
    addLabel: "Teammitglied hinzufügen",
    emailPlaceholder: "E-Mail eingeben",
    invite: "Einladen",
    remove: "Entfernen",
    roles: { admin: "Admin", write: "Schreiben", read: "Lesen" }
  },
  tr: {
    title: "Ekip",
    addLabel: "Ekip üyesi ekle",
    emailPlaceholder: "E-posta girin",
    invite: "Davet et",
    remove: "Kaldır",
    roles: { admin: "Yönetici", write: "Yazma", read: "Okuma" }
  },
  uk: {
    title: "Команда",
    addLabel: "Додати учасника команди",
    emailPlaceholder: "Введіть електронну пошту",
    invite: "Запросити",
    remove: "Видалити",
    roles: { admin: "Адмін", write: "Запис", read: "Читання" }
  }
} as const;

export const BANK_TEXTS = {
  en: {
    title: "Bank accounts",
    addTitle: "Add bank account",
    bankName: "Bank name",
    accountName: "Account holder",
    routingNumber: "Routing number",
    accountNumber: "Account number",
    accountType: "Account type",
    checking: "Checking",
    savings: "Savings",
    currency: "Currency",
    nickname: "Nickname (optional)",
    add: "Add",
    delete: "Delete",
    footerLegal:
      "In the US, the Electronic Fund Transfer Act (EFTA) and Regulation E govern consumer protections and unauthorized-transfer liability for debit cards, while PCI-DSS industry standards and state privacy laws (such as CCPA/CPRA) apply to securing and storing card data."
  },
  de: {
    title: "Bankkonten",
    addTitle: "Bankkonto hinzufügen",
    bankName: "Bankname",
    accountName: "Kontoinhaber",
    routingNumber: "Routing-Nummer",
    accountNumber: "Kontonummer",
    accountType: "Kontotyp",
    checking: "Girokonto",
    savings: "Sparkonto",
    currency: "Währung",
    nickname: "Spitzname (optional)",
    add: "Hinzufügen",
    delete: "Löschen",
    footerLegal:
      "In the US, the Electronic Fund Transfer Act (EFTA) and Regulation E govern consumer protections and unauthorized-transfer liability for debit cards, while PCI-DSS industry standards and state privacy laws (such as CCPA/CPRA) apply to securing and storing card data."
  },
  tr: {
    title: "Banka hesapları",
    addTitle: "Banka hesabı ekle",
    bankName: "Banka adı",
    accountName: "Hesap sahibi",
    routingNumber: "Routing numarası",
    accountNumber: "Hesap numarası",
    accountType: "Hesap tipi",
    checking: "Checking",
    savings: "Savings",
    currency: "Para birimi",
    nickname: "Takma ad (opsiyonel)",
    add: "Ekle",
    delete: "Sil",
    footerLegal:
      "In the US, the Electronic Fund Transfer Act (EFTA) and Regulation E govern consumer protections and unauthorized-transfer liability for debit cards, while PCI-DSS industry standards and state privacy laws (such as CCPA/CPRA) apply to securing and storing card data."
  },
  uk: {
    title: "Банківські рахунки",
    addTitle: "Додати банківський рахунок",
    bankName: "Назва банку",
    accountName: "Власник рахунку",
    routingNumber: "Routing number",
    accountNumber: "Номер рахунку",
    accountType: "Тип рахунку",
    checking: "Checking",
    savings: "Savings",
    currency: "Валюта",
    nickname: "Нікнейм (необов’язково)",
    add: "Додати",
    delete: "Видалити",
    footerLegal:
      "In the US, the Electronic Fund Transfer Act (EFTA) and Regulation E govern consumer protections and unauthorized-transfer liability for debit cards, while PCI-DSS industry standards and state privacy laws (such as CCPA/CPRA) apply to securing and storing card data."
  }
} as const;

export const CARDS_TEXTS = {
  en: {
    title: "Credit cards",
    addTitle: "Add credit card",
    holder: "Card holder",
    number: "Card number",
    expiry: "Expiry (MM/YY)",
    cvv: "CVV",
    add: "Add",
    delete: "Delete",
    expires: "Expires",
    footerLegal:
      "In the US, the Truth in Lending Act (TILA) and Regulation Z set transparent disclosure and consumer-protection rules for credit cards, while PCI-DSS standards and state data-privacy laws (such as CCPA/CPRA) govern secure card-data storage."
  },
  de: {
    title: "Kreditkarten",
    addTitle: "Kreditkarte hinzufügen",
    holder: "Karteninhaber",
    number: "Kartennummer",
    expiry: "Ablauf (MM/JJ)",
    cvv: "CVV",
    add: "Hinzufügen",
    delete: "Löschen",
    expires: "Läuft ab",
    footerLegal:
      "In the US, the Truth in Lending Act (TILA) and Regulation Z set transparent disclosure and consumer-protection rules for credit cards, while PCI-DSS standards and state data-privacy laws (such as CCPA/CPRA) govern secure card-data storage."
  },
  tr: {
    title: "Kredi kartları",
    addTitle: "Kredi kartı ekle",
    holder: "Kart sahibi",
    number: "Kart numarası",
    expiry: "Son kullanma (AA/YY)",
    cvv: "CVV",
    add: "Ekle",
    delete: "Sil",
    expires: "Son kullanma",
    footerLegal:
      "In the US, the Truth in Lending Act (TILA) and Regulation Z set transparent disclosure and consumer-protection rules for credit cards, while PCI-DSS standards and state data-privacy laws (such as CCPA/CPRA) govern secure card-data storage."
  },
  uk: {
    title: "Кредитні картки",
    addTitle: "Додати кредитну картку",
    holder: "Власник картки",
    number: "Номер картки",
    expiry: "Термін дії (ММ/РР)",
    cvv: "CVV",
    add: "Додати",
    delete: "Видалити",
    expires: "Діє до",
    footerLegal:
      "In the US, the Truth in Lending Act (TILA) and Regulation Z set transparent disclosure and consumer-protection rules for credit cards, while PCI-DSS standards and state data-privacy laws (such as CCPA/CPRA) govern secure card-data storage."
  }
} as const;

export const ORG_TEXTS = {
  en: {
    title: "Organization profile",
    verifiedBanner: "All organization details are verified. Editing any field will mark them as unverified.",
    pendingBanner: "Changes pending verification by platform admin.",
    verified: "(verified)",
    unverified: "(unverified)",
    name: "Organization name",
    legalType: "Legal entity type",
    vat: "VAT number",
    address: "Registered address"
  },
  de: {
    title: "Organisationsprofil",
    verifiedBanner: "Alle Organisationsdaten sind verifiziert. Änderungen setzen den Status auf nicht verifiziert.",
    pendingBanner: "Änderungen warten auf Verifizierung durch den Plattform-Admin.",
    verified: "(verifiziert)",
    unverified: "(nicht verifiziert)",
    name: "Organisationsname",
    legalType: "Rechtsform",
    vat: "USt-IdNr.",
    address: "Registrierte Adresse"
  },
  tr: {
    title: "Organizasyon profili",
    verifiedBanner: "Tüm organizasyon bilgileri doğrulanmış. Herhangi bir alanı düzenlemek doğrulamayı kaldırır.",
    pendingBanner: "Değişiklikler platform admin doğrulaması bekliyor.",
    verified: "(doğrulandı)",
    unverified: "(doğrulanmadı)",
    name: "Organizasyon adı",
    legalType: "Tüzel kişilik türü",
    vat: "KDV numarası",
    address: "Kayıtlı adres"
  },
  uk: {
    title: "Профіль організації",
    verifiedBanner: "Усі дані організації підтверджені. Редагування будь-якого поля зніме підтвердження.",
    pendingBanner: "Зміни очікують підтвердження адміністратора платформи.",
    verified: "(підтверджено)",
    unverified: "(не підтверджено)",
    name: "Назва організації",
    legalType: "Тип юридичної особи",
    vat: "Номер ПДВ",
    address: "Зареєстрована адреса"
  }
} as const;
