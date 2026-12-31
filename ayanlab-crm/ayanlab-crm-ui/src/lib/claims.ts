/**
 * Reads the display claims from an access token (payload only, no signature check). The backend decides access;
 * the UI only uses these to show verification state and days left.
 */
export interface DisplayClaims {
  ev?: boolean;
  mv?: boolean;
  entStatus?: string;
  entEndsAt?: string;
}

export function readDisplayClaims(token: string | undefined): DisplayClaims {
  if (!token) return {};
  try {
    const payload = token.split(".")[1];
    if (!payload) return {};
    const base64 = payload.replace(/-/g, "+").replace(/_/g, "/");
    const json = decodeURIComponent(
      atob(base64)
        .split("")
        .map((c) => "%" + c.charCodeAt(0).toString(16).padStart(2, "0"))
        .join(""),
    );
    return JSON.parse(json) as DisplayClaims;
  } catch {
    return {};
  }
}

/** Whole days from now until the end instant, or null when there is no end. */
export function daysLeft(endsAt: string | undefined, now: number = Date.now()): number | null {
  if (!endsAt) return null;
  const end = Date.parse(endsAt);
  if (Number.isNaN(end)) return null;
  return Math.max(0, Math.ceil((end - now) / 86_400_000));
}
