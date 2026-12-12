import type { Locale } from "./types";

export type LocaleOption = { code: Locale; label: string; native: string };

/** All catalog interface languages */
export const LOCALE_OPTIONS: LocaleOption[] = [
  { code: "en", label: "English", native: "English" },
  { code: "zh", label: "Mandarin Chinese", native: "\u4e2d\u6587" },
  { code: "hi", label: "Hindi", native: "\u0939\u093f\u0928\u094d\u0926\u0940" },
  { code: "es", label: "Spanish", native: "Espa\u00f1ol" },
  { code: "ar", label: "Standard Arabic", native: "\u0627\u0644\u0639\u0631\u0628\u064a\u0629" },
  { code: "fr", label: "French", native: "Fran\u00e7ais" },
  { code: "bn", label: "Bengali", native: "\u09ac\u09be\u0982\u09b2\u09be" },
  { code: "pt", label: "Portuguese", native: "Portugu\u00eas" },
  { code: "id", label: "Indonesian", native: "Bahasa Indonesia" },
  { code: "ur", label: "Urdu", native: "\u0627\u0631\u062f\u0648" },
  { code: "ru", label: "Russian", native: "\u0420\u0443\u0441\u0441\u043a\u0438\u0439" },
  { code: "de", label: "German", native: "Deutsch" },
  { code: "ja", label: "Japanese", native: "\u65e5\u672c\u8a9e" },
  { code: "pcm", label: "Nigerian Pidgin", native: "Nigerian Pidgin" },
  { code: "mr", label: "Marathi", native: "\u092e\u0930\u093e\u0920\u0940" },
  { code: "vi", label: "Vietnamese", native: "Ti\u1ebfng Vi\u1ec7t" },
  { code: "te", label: "Telugu", native: "\u0c24\u0c46\u0c32\u0c41\u0c17\u0c41" },
  { code: "sw", label: "Swahili", native: "Kiswahili" },
  { code: "ha", label: "Hausa", native: "Hausa" },
  { code: "it", label: "Italian", native: "Italiano" },
  { code: "pl", label: "Polish", native: "Polski" },
  { code: "uk", label: "Ukrainian", native: "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430" },
  { code: "ro", label: "Romanian", native: "Rom\u00e2n\u0103" },
  { code: "nl", label: "Dutch", native: "Nederlands" },
  { code: "tr", label: "Turkish", native: "T\u00fcrk\u00e7e" },
];

export function localeOptionLabel(o: LocaleOption): string {
  if (o.native === o.label) return o.label;
  return `${o.label} (${o.native})`;
}
