/// Mirrors `locales/ayanlab-locales.json` / HRM UI `localeCatalog.ts` (25 languages).
class LocaleEntry {
  const LocaleEntry({
    required this.code,
    required this.sortOrder,
    required this.displayName,
    required this.nativeName,
    required this.bcp47,
    required this.rtl,
    required this.trLabel,
  });

  final String code;
  final int sortOrder;
  final String displayName;
  final String nativeName;
  final String bcp47;
  final bool rtl;
  final String trLabel;
}

const ayanlabLocales = <LocaleEntry>[
  LocaleEntry(code: 'en', sortOrder: 1, displayName: 'English', nativeName: 'English', bcp47: 'en', rtl: false, trLabel: 'İngilizce'),
  LocaleEntry(code: 'zh', sortOrder: 2, displayName: 'Mandarin Chinese', nativeName: '中文', bcp47: 'zh-CN', rtl: false, trLabel: 'Mandarin Çincesi'),
  LocaleEntry(code: 'hi', sortOrder: 3, displayName: 'Hindi', nativeName: 'हिन्दी', bcp47: 'hi', rtl: false, trLabel: 'Hintçe'),
  LocaleEntry(code: 'es', sortOrder: 4, displayName: 'Spanish', nativeName: 'Español', bcp47: 'es', rtl: false, trLabel: 'İspanyolca'),
  LocaleEntry(code: 'ar', sortOrder: 5, displayName: 'Standard Arabic', nativeName: 'العربية', bcp47: 'ar', rtl: true, trLabel: 'Standart Arapça'),
  LocaleEntry(code: 'fr', sortOrder: 6, displayName: 'French', nativeName: 'Français', bcp47: 'fr', rtl: false, trLabel: 'Fransızca'),
  LocaleEntry(code: 'bn', sortOrder: 7, displayName: 'Bengali', nativeName: 'বাংলা', bcp47: 'bn', rtl: false, trLabel: 'Bengalce'),
  LocaleEntry(code: 'pt', sortOrder: 8, displayName: 'Portuguese', nativeName: 'Português', bcp47: 'pt', rtl: false, trLabel: 'Portekizce'),
  LocaleEntry(code: 'id', sortOrder: 9, displayName: 'Indonesian', nativeName: 'Bahasa Indonesia', bcp47: 'id', rtl: false, trLabel: 'Endonezce'),
  LocaleEntry(code: 'ur', sortOrder: 10, displayName: 'Urdu', nativeName: 'اردو', bcp47: 'ur', rtl: true, trLabel: 'Urduca'),
  LocaleEntry(code: 'ru', sortOrder: 11, displayName: 'Russian', nativeName: 'Русский', bcp47: 'ru', rtl: false, trLabel: 'Rusça'),
  LocaleEntry(code: 'de', sortOrder: 12, displayName: 'German', nativeName: 'Deutsch', bcp47: 'de', rtl: false, trLabel: 'Almanca'),
  LocaleEntry(code: 'ja', sortOrder: 13, displayName: 'Japanese', nativeName: '日本語', bcp47: 'ja', rtl: false, trLabel: 'Japonca'),
  LocaleEntry(code: 'pcm', sortOrder: 14, displayName: 'Nigerian Pidgin', nativeName: 'Nigerian Pidgin', bcp47: 'pcm', rtl: false, trLabel: 'Nijerya Pidgini'),
  LocaleEntry(code: 'mr', sortOrder: 15, displayName: 'Marathi', nativeName: 'मराठी', bcp47: 'mr', rtl: false, trLabel: 'Marathi'),
  LocaleEntry(code: 'vi', sortOrder: 16, displayName: 'Vietnamese', nativeName: 'Tiếng Việt', bcp47: 'vi', rtl: false, trLabel: 'Vietnamca'),
  LocaleEntry(code: 'te', sortOrder: 17, displayName: 'Telugu', nativeName: 'తెలుగు', bcp47: 'te', rtl: false, trLabel: 'Telugu'),
  LocaleEntry(code: 'sw', sortOrder: 18, displayName: 'Swahili', nativeName: 'Kiswahili', bcp47: 'sw', rtl: false, trLabel: 'Svahili'),
  LocaleEntry(code: 'ha', sortOrder: 19, displayName: 'Hausa', nativeName: 'Hausa', bcp47: 'ha', rtl: false, trLabel: 'Hausa'),
  LocaleEntry(code: 'it', sortOrder: 20, displayName: 'Italian', nativeName: 'Italiano', bcp47: 'it', rtl: false, trLabel: 'İtalyanca'),
  LocaleEntry(code: 'pl', sortOrder: 21, displayName: 'Polish', nativeName: 'Polski', bcp47: 'pl', rtl: false, trLabel: 'Lehçe'),
  LocaleEntry(code: 'uk', sortOrder: 22, displayName: 'Ukrainian', nativeName: 'Українська', bcp47: 'uk', rtl: false, trLabel: 'Ukraynaca'),
  LocaleEntry(code: 'ro', sortOrder: 23, displayName: 'Romanian', nativeName: 'Română', bcp47: 'ro', rtl: false, trLabel: 'Rumence'),
  LocaleEntry(code: 'nl', sortOrder: 24, displayName: 'Dutch', nativeName: 'Nederlands', bcp47: 'nl', rtl: false, trLabel: 'Felemenkçe'),
  LocaleEntry(code: 'tr', sortOrder: 25, displayName: 'Turkish', nativeName: 'Türkçe', bcp47: 'tr', rtl: false, trLabel: 'Türkçe'),
];

const appLanguageCodes = <String>[
  'en', 'zh', 'hi', 'es', 'ar', 'fr', 'bn', 'pt', 'id', 'ur', 'ru', 'de', 'ja',
  'pcm', 'mr', 'vi', 'te', 'sw', 'ha', 'it', 'pl', 'uk', 'ro', 'nl', 'tr',
];

final _byCode = {for (final e in ayanlabLocales) e.code: e};

bool isAppLanguage(String code) => _byCode.containsKey(code);

LocaleEntry? localeEntry(String code) => _byCode[code];

bool isRtlLanguage(String? code) => _byCode[code]?.rtl ?? false;

/// Label for the language picker (same rules as HRM UI `localeOptionLabel`).
String localeOptionLabel(String code, String? uiLanguage) {
  final entry = _byCode[code];
  if (entry == null) return code;
  if (uiLanguage == 'tr') return entry.trLabel;
  if (uiLanguage == code) return entry.nativeName;
  if (entry.nativeName == entry.displayName) return entry.displayName;
  return '${entry.nativeName} (${entry.displayName})';
}

Map<String, String> localeDisplayNames({String? uiLanguage}) {
  return {
    for (final e in ayanlabLocales) e.code: localeOptionLabel(e.code, uiLanguage),
  };
}
