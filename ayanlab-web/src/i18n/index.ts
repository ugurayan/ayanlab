import i18n from "i18next";
import { initReactI18next } from "react-i18next";
import catalog from "./ayanlab-locales.json";
import en from "./messages/en.json";
import tr from "./messages/tr.json";
import ar from "./messages/ar.json";
import bn from "./messages/bn.json";
import de from "./messages/de.json";
import es from "./messages/es.json";
import fr from "./messages/fr.json";
import ha from "./messages/ha.json";
import hi from "./messages/hi.json";
import id from "./messages/id.json";
import it from "./messages/it.json";
import ja from "./messages/ja.json";
import mr from "./messages/mr.json";
import nl from "./messages/nl.json";
import pcm from "./messages/pcm.json";
import pl from "./messages/pl.json";
import pt from "./messages/pt.json";
import ro from "./messages/ro.json";
import ru from "./messages/ru.json";
import sw from "./messages/sw.json";
import te from "./messages/te.json";
import uk from "./messages/uk.json";
import ur from "./messages/ur.json";
import vi from "./messages/vi.json";
import zh from "./messages/zh.json";

export interface LocaleInfo {
  code: string;
  nativeName: string;
  bcp47: string;
  rtl: boolean;
}

// Kanonik dil listesi: locales/ayanlab-locales.json (kopya: src/i18n/ayanlab-locales.json).
export const LOCALES: LocaleInfo[] = [...catalog.locales]
  .sort((a, b) => a.sortOrder - b.sortOrder)
  .map((l) => ({ code: l.code, nativeName: l.nativeName, bcp47: l.bcp47, rtl: l.rtl }));

const STORAGE_KEY = "ayanlab-web-lang";

// Tüm katalog dilleri tam çeviriye sahip. Eksik bir anahtar olursa İngilizceye düşer (fallbackLng).
const MESSAGES: Record<string, object> = {
  en, tr, ar, bn, de, es, fr, ha, hi, id, it, ja, mr, nl, pcm, pl, pt, ro, ru, sw, te, uk, ur, vi, zh,
};

function detectInitial(): string {
  try {
    const saved = window.localStorage.getItem(STORAGE_KEY);
    if (saved && LOCALES.some((l) => l.code === saved)) return saved;
  } catch {
    /* localStorage kapalı olabilir */
  }
  const browser = (navigator.language || "en").toLowerCase();
  const exact = LOCALES.find((l) => l.bcp47.toLowerCase() === browser);
  if (exact) return exact.code;
  const base = browser.split("-")[0];
  const byBase = LOCALES.find((l) => l.code === base || l.bcp47.toLowerCase().startsWith(base));
  return byBase ? byBase.code : "en";
}

export function applyLocale(code: string): void {
  const info = LOCALES.find((l) => l.code === code) ?? LOCALES[0];
  document.documentElement.lang = info.bcp47;
  document.documentElement.dir = info.rtl ? "rtl" : "ltr";
}

i18n.use(initReactI18next).init({
  resources: Object.fromEntries(
    Object.entries(MESSAGES).map(([code, res]) => [code, { translation: res }]),
  ),
  lng: detectInitial(),
  fallbackLng: "en",
  interpolation: { escapeValue: false },
});

applyLocale(i18n.language);

export function setLocale(code: string): void {
  i18n.changeLanguage(code);
  applyLocale(code);
  try {
    window.localStorage.setItem(STORAGE_KEY, code);
  } catch {
    /* yoksay */
  }
}

export default i18n;
