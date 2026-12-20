import { createContext, useContext, useMemo, useState, type ReactNode } from "react";
import { flushSync } from "react-dom";

export type Theme = "light" | "dark";
const KEY = "ayanlab.crm.theme";

interface ThemeValue {
  theme: Theme;
  setTheme: (next: Theme) => void;
  toggleTheme: () => void;
}

const ThemeCtx = createContext<ThemeValue | null>(null);

function initialTheme(): Theme {
  const stored = typeof localStorage !== "undefined" ? localStorage.getItem(KEY) : null;
  if (stored === "light" || stored === "dark") return stored;
  return typeof window !== "undefined" && window.matchMedia?.("(prefers-color-scheme: dark)").matches ? "dark" : "light";
}

function reducedMotion() {
  return typeof window !== "undefined" && window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
}

/** Applies data-theme on <html> synchronously so the first paint already uses the chosen palette. */
export function ThemeProvider({ children }: { children: ReactNode }) {
  const [theme, setThemeState] = useState<Theme>(() => {
    const initial = initialTheme();
    document.documentElement.dataset.theme = initial;
    return initial;
  });

  const value = useMemo<ThemeValue>(() => {
    // Cross-fades the whole page when the browser supports view transitions; otherwise switches at once.
    const setTheme = (next: Theme) => {
      if (next === theme) return;
      localStorage.setItem(KEY, next);
      const apply = () => {
        document.documentElement.dataset.theme = next;
        flushSync(() => setThemeState(next));
      };
      const doc = document as Document & { startViewTransition?: (cb: () => void) => unknown };
      if (doc.startViewTransition && !reducedMotion()) doc.startViewTransition(apply);
      else apply();
    };
    return { theme, setTheme, toggleTheme: () => setTheme(theme === "dark" ? "light" : "dark") };
  }, [theme]);

  return <ThemeCtx.Provider value={value}>{children}</ThemeCtx.Provider>;
}

export function useTheme() {
  const ctx = useContext(ThemeCtx);
  if (!ctx) throw new Error("useTheme requires ThemeProvider");
  return ctx;
}
