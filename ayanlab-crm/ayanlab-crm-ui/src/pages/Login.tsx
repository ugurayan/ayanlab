import { useState, type FormEvent } from "react";
import { api, APP_ID, saveSession } from "../api";
import type { Session } from "../types";
import { Button, ErrorBox } from "../components/ui";
import { LanguageSelect } from "../components/LanguageSelect";
import { useT } from "../i18n/locale";
import { isValidEmail } from "../authValidation";

interface LoginData { accessToken: string; refreshToken: string; userId: string; profileId: string; orgId: string; email?: string; name?: string }
interface Context { permissions: string[]; roles: string[] }

export function Login({ onLogin }: { onLogin: (s: Session) => void }) {
  const { t, tOr } = useT();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  // Giriş butonu yalnızca geçerli e-posta ve dolu şifre ile açılır.
  const valid = isValidEmail(email) && password.length > 0;

  async function submit(e: FormEvent) {
    e.preventDefault();
    if (!valid) return;
    setBusy(true);
    setError(null);
    try {
      const data = await api<LoginData>("/crm/api/auth/login", {
        method: "POST",
        json: { email, password, appKey: "crm" }
      });
      const probe: Session = {
        accessToken: data.accessToken,
        refreshToken: data.refreshToken,
        userId: data.userId,
        profileId: data.profileId,
        orgId: data.orgId,
        email: data.email ?? email,
        name: data.name ?? email,
        permissions: [],
        roles: []
      };
      const ctx = await api<Context>("/crm/api/authorization/context", { method: "GET" }, probe);
      const session = { ...probe, permissions: ctx.permissions ?? [], roles: ctx.roles ?? [] };
      saveSession(session);
      onLogin(session);
    } catch (err) {
      setError(err instanceof Error ? err.message : t("common.signInFailed"));
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="login-page">
      <div className="login-card">
        <div className="login-lang"><LanguageSelect /></div>
        <div className="brand-mark">AY</div>
        <h1>{t("app.name")}</h1>
        <p className="muted">{t("login.subtitle")}</p>
        <form onSubmit={submit} className="login-form">
          <label className="field full">
            <span>{t("login.email")}</span>
            <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} autoComplete="username" aria-invalid={!!email && !isValidEmail(email)} />
            {email && !isValidEmail(email) && <small className="field-error">{t("auth.email_invalid")}</small>}
          </label>
          <label className="field full">
            <span>{t("login.password")}</span>
            <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} autoComplete="current-password" />
          </label>
          <ErrorBox message={error} />
          <Button type="submit" disabled={busy || !valid}>{busy ? t("login.signingIn") : t("login.signIn")}</Button>
        </form>
      </div>
    </div>
  );
}
