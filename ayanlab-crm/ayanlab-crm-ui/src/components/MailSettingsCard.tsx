import { useEffect, useState } from "react";
import { api, dateTime } from "../api";
import type { Session } from "../types";
import { useT } from "../i18n/locale";
import { Button, Card, Empty, ErrorBox, Field, Table } from "./ui";

interface MailAccount {
  enabled: boolean;
  host: string | null;
  port: number;
  ssl: boolean;
  username: string | null;
  folder: string;
  passwordSet: boolean;
  encryptionConfigured: boolean;
  lastSyncAt: string | null;
  lastError: string | null;
}

interface MailMessage {
  id: string;
  folder: string;
  from: string | null;
  to: string | null;
  subject: string | null;
  body: string | null;
  sentAt: string | null;
}

interface SyncResult { fetched: number; syncedAt: string }

/** Admins only: the mailbox contents are visible to them, matching the server's admin check. */
const ADMIN_MARKER = "crm:departments:delete";

/**
 * Company mailbox (IMAP) under control-panel settings. The enabled switch turns background sync on or off
 * for the whole organization. The password is never sent back; leave it blank to keep the stored one.
 */
export function MailSettingsCard({ session }: { session: Session }) {
  const { t } = useT();
  const isAdmin = session.permissions.includes(ADMIN_MARKER);
  const [loaded, setLoaded] = useState<MailAccount | null>(null);
  const [enabled, setEnabled] = useState(false);
  const [host, setHost] = useState("");
  const [port, setPort] = useState("993");
  const [ssl, setSsl] = useState(true);
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [folder, setFolder] = useState("INBOX");
  const [messages, setMessages] = useState<MailMessage[]>([]);
  const [openId, setOpenId] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [saved, setSaved] = useState(false);
  const [error, setError] = useState<string | null>(null);

  function apply(a: MailAccount) {
    setLoaded(a);
    setEnabled(a.enabled);
    setHost(a.host ?? "");
    setPort(String(a.port));
    setSsl(a.ssl);
    setUsername(a.username ?? "");
    setFolder(a.folder || "INBOX");
    setPassword("");
  }

  async function loadMessages() {
    if (!isAdmin) return;
    setMessages(await api<MailMessage[]>("/crm/api/settings/mail/messages", { method: "GET" }, session));
  }

  useEffect(() => {
    api<MailAccount>("/crm/api/settings/mail", { method: "GET" }, session)
      .then(apply)
      .then(loadMessages)
      .catch((e: Error) => setError(e.message));
    // Loaded once per session; later changes come from this card's own actions.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [session]);

  async function save(nextEnabled: boolean) {
    setError(null);
    setSaved(false);
    const portNumber = Number(port);
    if (!Number.isInteger(portNumber) || portNumber < 1 || portNumber > 65535) {
      setError(t("mail.portRange"));
      return;
    }
    setBusy(true);
    try {
      const a = await api<MailAccount>("/crm/api/settings/mail", {
        method: "PUT",
        json: { enabled: nextEnabled, host, port: portNumber, ssl, username, folder, password: password || null },
      }, session);
      apply(a);
      setSaved(true);
      await loadMessages();
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setBusy(false);
    }
  }

  async function syncNow() {
    setError(null);
    setBusy(true);
    try {
      await api<SyncResult>("/crm/api/settings/mail/sync", { method: "POST" }, session);
      apply(await api<MailAccount>("/crm/api/settings/mail", { method: "GET" }, session));
      await loadMessages();
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setBusy(false);
    }
  }

  const open = messages.find((m) => m.id === openId) ?? null;

  return (
    <Card title={t("mail.title")}>
      <ErrorBox message={error} />
      <p className="muted small">{t("mail.hint")}</p>
      {loaded && !loaded.encryptionConfigured && <p className="warn-text small">{t("mail.noKey")}</p>}

      <div className="inline-form">
        <Field label={t("mail.enabled")}>
          <select value={enabled ? "true" : "false"} onChange={(e) => setEnabled(e.target.value === "true")}>
            <option value="true">{t("common.yes")}</option>
            <option value="false">{t("common.no")}</option>
          </select>
        </Field>
        <Field label={t("mail.host")}>
          <input value={host} onChange={(e) => setHost(e.target.value)} placeholder="imap.example.com" />
        </Field>
        <Field label={t("mail.port")}>
          <input type="number" min={1} max={65535} value={port} onChange={(e) => setPort(e.target.value)} />
        </Field>
        <Field label={t("mail.ssl")}>
          <select value={ssl ? "true" : "false"} onChange={(e) => setSsl(e.target.value === "true")}>
            <option value="true">{t("common.yes")}</option>
            <option value="false">{t("common.no")}</option>
          </select>
        </Field>
        <Field label={t("mail.username")}>
          <input value={username} onChange={(e) => setUsername(e.target.value)} autoComplete="off" />
        </Field>
        <Field label={t("mail.password")}>
          <input
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="new-password"
            placeholder={loaded?.passwordSet ? t("mail.passwordKeep") : ""}
          />
        </Field>
        <Field label={t("mail.folder")}>
          <input value={folder} onChange={(e) => setFolder(e.target.value)} />
        </Field>
      </div>

      <div className="actions">
        <Button onClick={() => save(enabled)} disabled={busy}>{busy ? t("common.saving") : t("common.save")}</Button>
        {loaded?.enabled && <Button variant="ghost" onClick={() => save(false)} disabled={busy}>{t("mail.disable")}</Button>}
        {loaded?.enabled && <Button variant="ghost" onClick={syncNow} disabled={busy}>{t("mail.syncNow")}</Button>}
        {saved && <span className="good-text small">{t("notifications.saved")}</span>}
      </div>

      {loaded?.lastSyncAt && <p className="muted small">{t("mail.lastSync", { date: dateTime(loaded.lastSyncAt) })}</p>}
      {loaded?.lastError && <p className="warn-text small">{t("mail.lastError", { reason: loaded.lastError })}</p>}

      {isAdmin && (
        <>
          <h4>{t("mail.inbox")}</h4>
          {messages.length === 0 ? <Empty text={t("mail.empty")} /> : (
            <Table headers={[t("mail.col.date"), t("mail.col.from"), t("mail.col.subject")]}>
              {messages.map((m) => (
                <tr key={m.id} onClick={() => setOpenId(m.id)} className="clickable">
                  <td>{m.sentAt ? dateTime(m.sentAt) : ""}</td>
                  <td>{m.from ?? ""}</td>
                  <td>{m.subject || t("mail.noSubject")}</td>
                </tr>
              ))}
            </Table>
          )}
          {open && (
            <div className="mail-preview">
              <p className="small"><strong>{open.subject || t("mail.noSubject")}</strong></p>
              <p className="muted small">{open.from} → {open.to}</p>
              <pre className="mail-body">{open.body ?? ""}</pre>
              <Button variant="ghost" onClick={() => setOpenId(null)}>{t("common.close")}</Button>
            </div>
          )}
        </>
      )}
    </Card>
  );
}
