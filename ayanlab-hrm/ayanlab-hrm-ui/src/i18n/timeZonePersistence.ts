/**
 * Workspace timezone persistence (mirrors localePersistence shape):
 * - Canonical key: `ayanlab.timezone`
 * - Web: localStorage + cookie (SameSite=Lax, path=/, 1y)
 * - Legacy reads: `app-settings` JSON `{ timeZone }`
 */

import { DEFAULT_TIME_ZONE, isTimeZoneId } from "./timeZoneCatalog";

export const AYANLAB_TIMEZONE_KEY = "ayanlab.timezone";

const LEGACY_APP_SETTINGS_KEY = "app-settings";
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

export function persistTimeZone(zone: string): void {
  if (typeof window === "undefined") return;
  window.localStorage.setItem(AYANLAB_TIMEZONE_KEY, zone);
  writeCookie(AYANLAB_TIMEZONE_KEY, zone);
}

export function readTimeZone(fallback = DEFAULT_TIME_ZONE): string {
  if (typeof window === "undefined") return fallback;

  const fromCanonical = window.localStorage.getItem(AYANLAB_TIMEZONE_KEY);
  if (fromCanonical && isTimeZoneId(fromCanonical)) return fromCanonical;

  const fromCookie = readCookie(AYANLAB_TIMEZONE_KEY);
  if (fromCookie && isTimeZoneId(fromCookie)) {
    persistTimeZone(fromCookie);
    return fromCookie;
  }

  try {
    const raw = window.localStorage.getItem(LEGACY_APP_SETTINGS_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as { timeZone?: string };
      if (parsed.timeZone && isTimeZoneId(parsed.timeZone)) {
        persistTimeZone(parsed.timeZone);
        return parsed.timeZone;
      }
    }
  } catch {
    // ignore
  }

  return fallback;
}
