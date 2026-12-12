import { useState, type FormEvent } from "react";
import { api, APP_ID, saveSession } from "../api";
import type { Session } from "../types";
import { Button, ErrorBox } from "../components/ui";

interface LoginData { accessToken: string; refreshToken: string; userId: string; profileId: string; orgId: string; email?: string; name?: string }
interface Context { permissions: string[]; roles: string[] }

export const DEMO_ACCOUNTS = [
  { email: "admin@crm.test", label: "Admin", note: "Full access" },
  { email: "manager@crm.test", label: "Sales manager", note: "Sales + reports" },
  { email: "rep@crm.test", label: "Sales rep", note: "Own records" },
  { email: "rep2@crm.test", label: "Sales rep 2", note: "Own records" },
  { email: "viewer@crm.test", label: "Viewer", note: "Read only" }
];

export function Login({ onLogin }: { onLogin: (s: Session) => void }) {
  const [email, setEmail] = useState(DEMO_ACCOUNTS[0].email);
  const [password, setPassword] = useState("Demo123!");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function submit(e: FormEvent) {
    e.preventDefault();
    setBusy(true);
    setError(null);
    try {
      const data = await api<LoginData>("/core/api/login", {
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
      setError(err instanceof Error ? err.message : "Sign-in failed");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="login-page">
      <div className="login-card">
        <div className="brand-mark">AY</div>
        <h1>AyanLab CRM</h1>
        <p className="muted">Sign in to your sales workspace</p>
        <form onSubmit={submit} className="login-form">
          <label className="field full">
            <span>Email</span>
            <input value={email} onChange={(e) => setEmail(e.target.value)} autoComplete="username" />
          </label>
          <label className="field full">
            <span>Password</span>
            <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} autoComplete="current-password" />
          </label>
          <ErrorBox message={error} />
          <Button type="submit" disabled={busy}>{busy ? "Signing in…" : "Sign in"}</Button>
        </form>
        <div className="demo-box">
          <strong>Demo accounts</strong>
          <p className="muted small">Password for all: Demo123!  (app {APP_ID.slice(0, 8)}…)</p>
          <div className="demo-grid">
            {DEMO_ACCOUNTS.map((a) => (
              <button key={a.email} className="demo-chip" type="button" onClick={() => setEmail(a.email)}>
                <span>{a.label}</span>
                <small>{a.email}</small>
              </button>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
