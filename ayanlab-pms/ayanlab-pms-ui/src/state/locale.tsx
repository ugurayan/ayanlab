import React, { createContext, useCallback, useContext, useEffect, useMemo, useState } from "react";
import type { Locale } from "../i18n/types";
import { isLocale } from "../i18n/types";
import { translate } from "../i18n/messages";
import { persistLocale, readLocale } from "../i18n/localePersistence";

type LocaleCtx = {
  locale: Locale;
  setLocale: (l: Locale) => void;
  t: (key: string) => string;
};

const Ctx = createContext<LocaleCtx | undefined>(undefined);

function readInitial(): Locale {
  return readLocale(isLocale, "en") as Locale;
}

export function LocaleProvider({ children }: { children: React.ReactNode }) {
  const [locale, setLocaleState] = useState<Locale>(readInitial);

  useEffect(() => {
    document.documentElement.lang = locale;
    document.documentElement.dir = locale === "ar" || locale === "ur" ? "rtl" : "ltr";
    persistLocale(locale);
  }, [locale]);

  const setLocale = useCallback((l: Locale) => {
    if (!isLocale(l)) return;
    persistLocale(l);
    setLocaleState(l);
    document.documentElement.lang = l;
  }, []);

  const t = useCallback((key: string) => translate(locale, key), [locale]);

  const value = useMemo(() => ({ locale, setLocale, t }), [locale, setLocale, t]);

  return <Ctx.Provider value={value}>{children}</Ctx.Provider>;
}

export function useLocale() {
  const ctx = useContext(Ctx);
  if (!ctx) throw new Error("useLocale outside LocaleProvider");
  return ctx;
}

export function useT() {
  return useLocale().t;
}
