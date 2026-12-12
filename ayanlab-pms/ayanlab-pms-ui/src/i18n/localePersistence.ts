/**
 * Cross-app locale persistence contract:
 * - Canonical key: `ayanlab.language`
 * - Web: localStorage + cookie (SameSite=Lax, path=/, 1y)
 * - Legacy reads: ayanlab.locale | language | pms.locale
 */

export const AYANLAB_LANGUAGE_KEY = "ayanlab.language";

const LEGACY_KEYS = ["ayanlab.locale", "language", "pms.locale"] as const;

const COOKIE_MAX_AGE = 60 * 60 * 24 * 365;

function readCookie(name: string): string | null {
  if (typeof document === "undefined") return null;
  const match = document.cookie.match(
    new RegExp(`(?:^|; )${name.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}=([^;]*)`)
  );
  return match ? decodeURIComponent(match[1]) : null;
}

function writeCookie(name: string, value: string): void {
  if (typeof document === "undefined") return;
  document.cookie = `${name}=${encodeURIComponent(value)}; path=/; max-age=${COOKIE_MAX_AGE}; SameSite=Lax`;
}

export function persistLocale(code: string): void {
  if (typeof window === "undefined") return;
  window.localStorage.setItem(AYANLAB_LANGUAGE_KEY, code);
  writeCookie(AYANLAB_LANGUAGE_KEY, code);
}

export function readLocale(isValid: (code: string) => boolean, fallback = "en"): string {
  if (typeof window === "undefined") return fallback;

  const fromCanonical = window.localStorage.getItem(AYANLAB_LANGUAGE_KEY);
  if (fromCanonical && isValid(fromCanonical)) return fromCanonical;

  const fromCookie = readCookie(AYANLAB_LANGUAGE_KEY);
  if (fromCookie && isValid(fromCookie)) {
    persistLocale(fromCookie);
    return fromCookie;
  }

  for (const key of LEGACY_KEYS) {
    const legacy = window.localStorage.getItem(key);
    if (legacy && isValid(legacy)) {
      persistLocale(legacy);
      return legacy;
    }
  }

  const nav = (navigator.language || "en").toLowerCase().split("-")[0];
  if (nav && isValid(nav)) {
    return nav;
  }

  return fallback;
}
