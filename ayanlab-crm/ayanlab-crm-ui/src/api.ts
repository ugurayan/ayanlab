import type { Session } from "./types";

export const APP_ID = "5fd9fde7-e513-40fb-9622-9ce3e9699f89";
const SESSION_KEY = "ayanlab.crm.session";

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

/** Calls platform (`/core/...`) or CRM (`/crm/...`) endpoints and unwraps the `data` envelope. */
export async function api<T>(path: string, init: RequestInit & { json?: unknown } = {}, session?: Session | null): Promise<T> {
  const headers = new Headers(init.headers);
  headers.set("X-Correlation-Id", correlationId());
  headers.set("X-App-Id", APP_ID);
  headers.set("X-Client-Type", "Web");
  headers.set("X-Client-Language", "en");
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
  if (!response.ok || parsed?.success === false) {
    const message = parsed?.message ?? (response.status === 403 ? "You do not have permission for this action." : `Request failed (${response.status})`);
    throw new ApiError(response.status, message);
  }
  return (parsed?.data ?? (parsed as unknown as T)) as T;
}

export const money = (value: number | string | null | undefined, currency = "USD") => {
  const n = Number(value ?? 0);
  return new Intl.NumberFormat("en-US", { style: "currency", currency }).format(n);
};

export const shortDate = (value?: string | null) => (value ? new Date(value).toLocaleDateString("en-US") : "—");
