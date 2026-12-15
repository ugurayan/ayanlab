import { createContext, useContext, useEffect, useMemo, useState, type ReactNode } from "react";
import { LOCALES, isLocale, type Locale } from "./localeCatalog";
import { messages } from "./messages";
import { setFormatLocale } from "../api";

const KEY = "ayanlab.crm.locale";

export type Vars = Record<string, string | number>;
type Ctx = {
  locale: Locale;
  setLocale: (l: Locale) => void;
  /** Translate a key; {name} placeholders are filled from vars. Unknown keys return the key. */
  t: (key: string, vars?: Vars) => string;
  /** Translate when the key exists, otherwise show the raw value (for backend-supplied labels). */
  tOr: (key: string, fallback: string) => string;
};

const LocaleCtx = createContext<Ctx | null>(null);

function initialLocale(): Locale {
  if (typeof localStorage === "undefined") return "en";
  const stored = localStorage.getItem(KEY);
  if (stored && isLocale(stored)) return stored;
  const browser = (typeof navigator !== "undefined" ? navigator.language : "en").slice(0, 2).toLowerCase();
  return (LOCALES as readonly string[]).includes(browser) ? (browser as Locale) : "en";
}

function lookup(locale: Locale, key: string): string | undefined {
  return messages[locale]?.[key] ?? messages.en[key];
}

function fill(text: string, vars?: Vars): string {
  if (!vars) return text;
  return text.replace(/\{(\w+)\}/g, (match, name) => (name in vars ? String(vars[name]) : match));
}

export function LocaleProvider({ children }: { children: ReactNode }) {
  // Set synchronously so the very first render already formats money and dates in the active language.
  const [locale, setLocaleState] = useState<Locale>(() => {
    const initial = initialLocale();
    setFormatLocale(initial);
    return initial;
  });

  useEffect(() => {
    document.documentElement.lang = locale;
  }, [locale]);

  const value = useMemo<Ctx>(
    () => ({
      locale,
      setLocale: (l) => {
        localStorage.setItem(KEY, l);
        setFormatLocale(l);
        setLocaleState(l);
      },
      t: (key, vars) => fill(lookup(locale, key) ?? key, vars),
      tOr: (key, fallback) => lookup(locale, key) ?? fallback,
    }),
    [locale]
  );
  return <LocaleCtx.Provider value={value}>{children}</LocaleCtx.Provider>;
}

export function useT() {
  const ctx = useContext(LocaleCtx);
  if (!ctx) throw new Error("useT requires LocaleProvider");
  return ctx;
}
