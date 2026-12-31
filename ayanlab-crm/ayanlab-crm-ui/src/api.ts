import type { Session } from "./types";
import { INTL_TAG, type Locale } from "./i18n/localeCatalog";
import { messages } from "./i18n/messages";

export const APP_ID = "5fd9fde7-e513-40fb-9622-9ce3e9699f89";
const SESSION_KEY = "ayanlab.crm.session";

/** Fired when the backend rejects the stored token. The App clears the session and shows sign-in. */
export const SESSION_EXPIRED_EVENT = "ayanlab:crm-session-expired";

/**
 * The backend answers a missing or invalid token with a bare 403 (Spring's default entry point), while a real
 * permission denial carries the service's own `message`. So a 401, or a 403 without a message on a signed-in
 * request, means the session is no longer valid.
 */
function isSessionRejection(status: number, parsed: { message?: string } | null): boolean {
  return status === 401 || (status === 403 && !parsed?.message);
}

const PLATFORM_UI_URL = import.meta.env.VITE_PLATFORM_UI_URL ?? "http://localhost:3102";

/** Sends the user to the platform's subscription page, which shows the access status and the plans. */
export function redirectToSubscription(appId: string) {
  const url = new URL("/subscription", PLATFORM_UI_URL);
  url.searchParams.set("appId", appId);
  url.searchParams.set("returnTo", window.location.origin);
  window.location.assign(url.toString());
}

// Active UI language, kept in sync by LocaleProvider so requests and formatting follow the picker.
let formatLocale: Locale = "en";
export function setFormatLocale(locale: Locale) {
  formatLocale = locale;
}

function tr(key: string, vars: Record<string, string | number> = {}): string {
  const raw = messages[formatLocale]?.[key] ?? messages.en[key] ?? key;
  return raw.replace(/\{(\w+)\}/g, (m, name) => (name in vars ? String(vars[name]) : m));
}

export class ApiError extends Error {
  status: number;
  constructor(status: number, message: string) {
    super(message);
    this.status = status;
  }
}

export function loadSession(): Session | null {
  const raw = localStorage.getItem(SESSION_KEY);
  return raw ? (JSON.parse(raw) as Session) : null;
}

export function saveSession(session: Session | null) {
  if (session) localStorage.setItem(SESSION_KEY, JSON.stringify(session));
  else localStorage.removeItem(SESSION_KEY);
}

function correlationId() {
  return crypto.randomUUID();
}

/** Calls this app's backend (`/crm/...`) and unwraps the `data` envelope. */
export async function api<T>(path: string, init: RequestInit & { json?: unknown } = {}, session?: Session | null): Promise<T> {
  const headers = new Headers(init.headers);
  headers.set("X-Correlation-Id", correlationId());
  headers.set("X-App-Id", APP_ID);
  headers.set("X-Client-Type", "Web");
  headers.set("X-Client-Language", formatLocale);
  if (session) {
    headers.set("Authorization", `Bearer ${session.accessToken}`);
    headers.set("X-Client-Token", session.accessToken);
    headers.set("X-Client-Refresh-Token", session.refreshToken);
    headers.set("X-Profile-Id", session.profileId);
    headers.set("X-Org-Id", session.orgId);
  }
  let body = init.body;
  if (init.json !== undefined) {
    headers.set("Content-Type", "application/json");
    body = JSON.stringify(init.json);
  }
  const response = await fetch(path, { ...init, headers, body });
  const text = await response.text();
  let parsed: { success?: boolean; data?: T; message?: string } | null = null;
  try {
    parsed = text ? JSON.parse(text) : null;
  } catch {
    parsed = null;
  }
  // 402: the organisation has no active subscription for CRM. Admins and billing admins go to the subscription
  // page; everyone else stays here and sees the notice.
  if (response.status === 402) {
    const body = parsed?.data as { canManageSubscription?: boolean } | undefined;
    if (body?.canManageSubscription === true) {
      redirectToSubscription(APP_ID);
    }
    throw new ApiError(402, tr("common.subscriptionRequired"));
  }
  if (session && (!response.ok || parsed?.success === false) && isSessionRejection(response.status, parsed)) {
    window.dispatchEvent(new Event(SESSION_EXPIRED_EVENT));
    throw new ApiError(401, tr("common.sessionExpired"));
  }
  if (!response.ok || parsed?.success === false) {
    const message = parsed?.message ?? (response.status === 403 ? tr("common.permissionDenied") : tr("common.requestFailed", { status: response.status }));
    throw new ApiError(response.status, message);
  }
  return (parsed?.data ?? (parsed as unknown as T)) as T;
}

/**
 * Calls the platform (`/core/...`) with the same app headers. The platform rejects a token with no organisation
 * header, so X-Org-Id is only sent once the user belongs to one (the sign-up wizard runs before that).
 */
export async function platformApi<T>(path: string, init: RequestInit & { json?: unknown } = {}, session?: Session | null): Promise<T> {
  const headers = new Headers(init.headers);
  headers.set("X-Correlation-Id", correlationId());
  headers.set("X-App-Id", APP_ID);
  headers.set("X-Client-Type", "Web");
  headers.set("X-Client-Language", formatLocale);
  if (session) {
    headers.set("Authorization", `Bearer ${session.accessToken}`);
    headers.set("X-Client-Token", session.accessToken);
    headers.set("X-Client-Refresh-Token", session.refreshToken);
    if (session.profileId) headers.set("X-Profile-Id", session.profileId);
    if (session.orgId) headers.set("X-Org-Id", session.orgId);
  }
  let body = init.body;
  if (init.json !== undefined) {
    headers.set("Content-Type", "application/json");
    body = JSON.stringify(init.json);
  }
  const response = await fetch(path, { ...init, headers, body });
  const text = await response.text();
  let parsed: { success?: boolean; data?: T; message?: string } | null = null;
  try {
    parsed = text ? JSON.parse(text) : null;
  } catch {
    parsed = null;
  }
  if (!response.ok || parsed?.success === false) {
    throw new ApiError(response.status, parsed?.message ?? tr("common.requestFailed", { status: response.status }));
  }
  return (parsed?.data ?? (parsed as unknown as T)) as T;
}

export const money = (value: number | string | null | undefined, currency = "USD") => {
  const n = Number(value ?? 0);
  return new Intl.NumberFormat(INTL_TAG[formatLocale], { style: "currency", currency }).format(n);
};

export const shortDate = (value?: string | null) => (value ? new Date(value).toLocaleDateString(INTL_TAG[formatLocale]) : "—");

export const dateTime = (value?: string | null) => (value ? new Date(value).toLocaleString(INTL_TAG[formatLocale]) : "—");

/** Translate a message key outside React components (errors, toasts). */
export const translateKey = tr;

/** Fetches an authenticated binary resource (such as a product image) and returns an object URL for it. Revoke it when done. */
export async function apiBlobUrl(path: string, session: Session): Promise<string> {
  const headers = new Headers();
  headers.set("X-App-Id", APP_ID);
  headers.set("X-Client-Type", "Web");
  headers.set("Authorization", `Bearer ${session.accessToken}`);
  headers.set("X-Client-Token", session.accessToken);
  headers.set("X-Client-Refresh-Token", session.refreshToken);
  headers.set("X-Profile-Id", session.profileId);
  headers.set("X-Org-Id", session.orgId);
  const response = await fetch(path, { headers });
  if (!response.ok) throw new ApiError(response.status, tr("common.requestFailed", { status: response.status }));
  return URL.createObjectURL(await response.blob());
}
