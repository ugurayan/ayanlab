import React, { createContext, useCallback, useContext, useEffect, useState } from "react";
import { type AppLanguage, APP_LANGUAGE_CODES, isAppLanguage } from "../i18n/localeCatalog";
import { persistLocale, readLocale } from "../i18n/localePersistence";

export type Language = AppLanguage;

type I18nContextValue = {
  language: Language;
  setLanguage: (lang: Language) => void;
};

const I18nContext = createContext<I18nContextValue | undefined>(undefined);

function resolveInitialLanguage(): Language {
  return readLocale(isAppLanguage, "en") as Language;
}

export function LanguageProvider({ children }: { children: React.ReactNode }) {
  const [language, setLanguageState] = useState<Language>(() => resolveInitialLanguage());

  useEffect(() => {
    if (typeof window === "undefined") {
      return;
    }
    persistLocale(language);
    document.documentElement.lang = language;
  }, [language]);

  const setLanguage = useCallback((lang: Language) => {
    if (!isAppLanguage(lang)) return;
    setLanguageState(lang);
    persistLocale(lang);
    if (typeof document !== "undefined") {
      document.documentElement.lang = lang;
    }
  }, []);

  return (
    <I18nContext.Provider value={{ language, setLanguage }}>
      {children}
    </I18nContext.Provider>
  );
}

export function useLanguage() {
  const ctx = useContext(I18nContext);
  if (!ctx) {
    throw new Error("useLanguage must be used within LanguageProvider");
  }
  return ctx;
}

/**
 * Widens literal string types so every locale's copy can be checked against the English shape
 * (`as const` in English would otherwise make other locales fail to type-check).
 */
type LooseText<T> = T extends string
  ? string
  : T extends ReadonlyArray<infer U>
    ? LooseText<U>[]
    : T extends object
      ? { [K in keyof T]: LooseText<T[K]> }
      : T;

/** UI copy bundles: missing locales fall back to English. */
export function useTranslations<T>(variants: { [L in Language]?: LooseText<T> } & { en: T }): LooseText<T> {
  const { language } = useLanguage();
  return (variants[language] ?? variants.en) as LooseText<T>;
}

/** @deprecated Prefer AppLanguage / Language — kept for older call sites. */
export type UiTranslationLanguage = Language;

/** Resolve UI language for translation packs (all catalog locales supported). */
export function resolveTranslationLanguage(language: Language): Language {
  return language;
}

export { APP_LANGUAGE_CODES };
