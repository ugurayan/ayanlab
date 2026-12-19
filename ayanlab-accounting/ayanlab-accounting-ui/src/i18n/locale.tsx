import { createContext, useContext, useEffect, useMemo, useState, type ReactNode } from 'react';
import { INTL_TAG, LOCALES, RTL, isLocale, type Locale } from './localeCatalog';
import { messages } from './messages';

const KEY = 'ayanlab.accounting.locale';

export type Vars = Record<string, string | number>;

type Ctx = {
  locale: Locale;
  setLocale: (l: Locale) => void;
  /** Translate a key; {name} placeholders are filled from vars. Unknown keys return the key. */
  t: (key: string, vars?: Vars) => string;
  /** Format an amount in US dollars using the active locale's number format. */
  money: (n: number | string | null | undefined) => string;
  /** Format an ISO date (YYYY-MM-DD) using the active locale. */
  date: (iso: string | null | undefined) => string;
  /** Languages offered in the picker, in catalog order. */
  locales: readonly Locale[];
};

const LocaleCtx = createContext<Ctx | null>(null);

function initialLocale(): Locale {
  if (typeof localStorage === 'undefined') return 'en';
  const stored = localStorage.getItem(KEY);
  if (stored && isLocale(stored)) return stored;
  const browser = (typeof navigator !== 'undefined' ? navigator.language : 'en').slice(0, 2).toLowerCase();
  return (LOCALES as readonly string[]).includes(browser) ? (browser as Locale) : 'en';
}

function lookup(locale: Locale, key: string): string | undefined {
  return messages[locale]?.[key] ?? messages.en[key];
}

function fill(text: string, vars?: Vars): string {
  if (!vars) return text;
  return text.replace(/\{(\w+)\}/g, (match, name) => (name in vars ? String(vars[name]) : match));
}

export function LocaleProvider({ children }: { children: ReactNode }) {
  const [locale, setLocaleState] = useState<Locale>(initialLocale);

  useEffect(() => {
    document.documentElement.lang = locale;
    document.documentElement.dir = RTL.includes(locale) ? 'rtl' : 'ltr';
  }, [locale]);

  const value = useMemo<Ctx>(() => {
    const tag = INTL_TAG[locale];
    return {
      locale,
      setLocale: (l) => {
        localStorage.setItem(KEY, l);
        setLocaleState(l);
      },
      t: (key, vars) => fill(lookup(locale, key) ?? key, vars),
      money: (n) => Number(n ?? 0).toLocaleString(tag, { style: 'currency', currency: 'USD' }),
      date: (iso) => {
        if (!iso) return '—';
        const d = new Date(`${iso}T00:00:00`);
        return Number.isNaN(d.getTime()) ? iso : d.toLocaleDateString(tag, { year: 'numeric', month: 'short', day: 'numeric' });
      },
      locales: LOCALES,
    };
  }, [locale]);

  return <LocaleCtx.Provider value={value}>{children}</LocaleCtx.Provider>;
}

export function useT() {
  const ctx = useContext(LocaleCtx);
  if (!ctx) throw new Error('useT requires LocaleProvider');
  return ctx;
}
