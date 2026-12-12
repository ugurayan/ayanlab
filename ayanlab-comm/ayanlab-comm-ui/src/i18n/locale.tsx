import React, { createContext, useContext, useMemo, useState, useEffect } from "react";
import { LOCALES, isLocale, type Locale } from "./localeCatalog";
import { t as translate } from "./messages";

const KEY = "ayanlab.locale";

type Ctx = { locale: Locale; setLocale: (l: Locale) => void; t: (key: string) => string };

const LocaleCtx = createContext<Ctx | null>(null);

export function LocaleProvider({ children }: { children: React.ReactNode }) {
  const [locale, setLocaleState] = useState<Locale>(() => {
    if (typeof localStorage === "undefined") return "en";
    const raw = localStorage.getItem(KEY);
    return raw && isLocale(raw) ? raw : "en";
  });
  const setLocale = (l: Locale) => {
    setLocaleState(l);
    localStorage.setItem(KEY, l);
    document.documentElement.lang = l;
  };
  useEffect(() => {
    document.documentElement.lang = locale;
  }, [locale]);
  const value = useMemo(
    () => ({ locale, setLocale, t: (key: string) => translate(locale, key) }),
    [locale]
  );
  return <LocaleCtx.Provider value={value}>{children}</LocaleCtx.Provider>;
}

export function useLocale() {
  const ctx = useContext(LocaleCtx);
  if (!ctx) throw new Error("useLocale requires LocaleProvider");
  return ctx;
}

export { LOCALES };
