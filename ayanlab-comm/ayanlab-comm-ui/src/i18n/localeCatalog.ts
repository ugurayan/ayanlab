// Synced shape with locales/ayanlab-locales.json
export const LOCALES = ["en", "zh", "hi", "es", "ar", "fr", "bn", "pt", "id", "ur", "ru", "de", "ja", "pcm", "mr", "vi", "te", "sw", "ha", "it", "pl", "uk", "ro", "nl", "tr"] as const;
export type Locale = (typeof LOCALES)[number];

export function isLocale(value: string): value is Locale {
  return (LOCALES as readonly string[]).includes(value as Locale);
}
