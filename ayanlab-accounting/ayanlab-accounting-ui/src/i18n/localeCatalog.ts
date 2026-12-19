// Mirrors locales/ayanlab-locales.json (25 languages, sortOrder). Keep in sync via scripts/sync-ayanlab-locales.py.
export const LOCALES = ["en", "zh", "hi", "es", "ar", "fr", "bn", "pt", "id", "ur", "ru", "de", "ja", "pcm", "mr", "vi", "te", "sw", "ha", "it", "pl", "uk", "ro", "nl", "tr"] as const;
export type Locale = (typeof LOCALES)[number];

/** Each language written in its own script, for the language picker. */
export const LOCALE_NAMES: Record<Locale, string> = {
  en: "English", zh: "中文", hi: "हिन्दी", es: "Español", ar: "العربية", fr: "Français", bn: "বাংলা",
  pt: "Português", id: "Bahasa Indonesia", ur: "اردو", ru: "Русский", de: "Deutsch", ja: "日本語",
  pcm: "Naijá (Pidgin)", mr: "मराठी", vi: "Tiếng Việt", te: "తెలుగు", sw: "Kiswahili", ha: "Hausa",
  it: "Italiano", pl: "Polski", uk: "Українська", ro: "Română", nl: "Nederlands", tr: "Türkçe",
};

/** BCP-47 tag used for Intl number/date formatting. */
export const INTL_TAG: Record<Locale, string> = {
  en: "en-US", zh: "zh-CN", hi: "hi-IN", es: "es-ES", ar: "ar", fr: "fr-FR", bn: "bn-BD",
  pt: "pt-BR", id: "id-ID", ur: "ur-PK", ru: "ru-RU", de: "de-DE", ja: "ja-JP",
  pcm: "en-NG", mr: "mr-IN", vi: "vi-VN", te: "te-IN", sw: "sw-KE", ha: "ha-NG",
  it: "it-IT", pl: "pl-PL", uk: "uk-UA", ro: "ro-RO", nl: "nl-NL", tr: "tr-TR",
};

/** Right-to-left scripts. */
export const RTL: readonly Locale[] = ["ar", "ur"];

export function isLocale(value: string): value is Locale {
  return (LOCALES as readonly string[]).includes(value as Locale);
}
