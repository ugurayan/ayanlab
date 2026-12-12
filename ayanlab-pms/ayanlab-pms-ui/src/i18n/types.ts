export const SUPPORTED_LOCALES = [
  "en",
  "zh",
  "hi",
  "es",
  "ar",
  "fr",
  "bn",
  "pt",
  "id",
  "ur",
  "ru",
  "de",
  "ja",
  "pcm",
  "mr",
  "vi",
  "te",
  "sw",
  "ha",
  "it",
  "pl",
  "uk",
  "ro",
  "nl",
  "tr"
] as const;

export type Locale = (typeof SUPPORTED_LOCALES)[number];

export type MessageTree = {
  [key: string]: string | MessageTree;
};

export function isLocale(value: string): value is Locale {
  return (SUPPORTED_LOCALES as readonly string[]).includes(value);
}
