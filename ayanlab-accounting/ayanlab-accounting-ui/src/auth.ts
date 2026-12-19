// Oturum: kimlik ve RBAC ayanlab-platform'dadır (CRM/HRM ile aynı). Bu uygulama yalnızca platform token'ını taşır.
const KEY = 'accounting.session';
/** Platform kataloğundaki accounting uygulamasının id'si (apps-catalog.json). */
export const APP_ID = 'b7d2c9a4-3e1f-4f6b-9a8e-2c5d7f10a6e3';
export const SESSION_EXPIRED_EVENT = 'accounting:session-expired';

export type Session = { accessToken: string; refreshToken?: string; email: string };

export function getSession(): Session | null {
  try {
    const raw = localStorage.getItem(KEY);
    return raw ? (JSON.parse(raw) as Session) : null;
  } catch {
    return null;
  }
}

export function clearSession(): void {
  localStorage.removeItem(KEY);
}

export class LoginError extends Error {}

/** Platform girişi: POST /core/api/login (dev: 8102 proxy). Başarıda token saklanır. */
export async function login(email: string, password: string): Promise<Session> {
  const res = await fetch('/core/api/login', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'X-App-Id': APP_ID,
      'X-Client-Type': 'Web',
      'X-Client-Language': 'en',
    },
    body: JSON.stringify({ email, password }),
  });
  const body = await res.json().catch(() => ({}));
  if (!res.ok || !body.success || !body.data?.accessToken) {
    throw new LoginError(body.message ?? 'Invalid email or password.');
  }
  const session: Session = {
    accessToken: body.data.accessToken,
    refreshToken: body.data.refreshToken ?? undefined,
    email,
  };
  localStorage.setItem(KEY, JSON.stringify(session));
  return session;
}

/** Oturumu kapatır; platform token'ını da iptal etmeye çalışır (hata olsa bile yerel oturum silinir). */
export function logout(): void {
  const s = getSession();
  if (s?.accessToken) {
    fetch('/core/api/logout', {
      method: 'POST',
      headers: { Authorization: `Bearer ${s.accessToken}`, 'X-App-Id': APP_ID },
    }).catch(() => undefined);
  }
  clearSession();
}

/** Platform izin kodu eşleşmesi; joker desteği backend ile aynıdır (accounting:*:read, accounting:*:*). */
export function can(grants: string[] | null, permission: string): boolean {
  if (!grants) return false;
  const p = permission.split(':');
  return grants.some((g) => {
    if (g === permission) return true;
    const x = g.split(':');
    return x.length === 3 && p.length === 3 && x[0] === p[0]
      && (x[1] === '*' || x[1] === p[1]) && (x[2] === '*' || x[2] === p[2]);
  });
}
