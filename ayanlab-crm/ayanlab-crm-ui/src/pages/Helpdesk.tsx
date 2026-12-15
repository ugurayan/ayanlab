import { useState } from "react";
import { api, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { FeedComment, FeedPost, Session, Ticket } from "../types";
import { Badge, Button, Card, ErrorBox, PageHeader, Table, Empty } from "../components/ui";
import { RecordForm } from "./Sales";
import { useT } from "../i18n/locale";

const TICKET_STATUSES = ["INBOX", "IN_PROGRESS", "WAITING", "RESOLVED", "CLOSED"];
const PRIORITIES = ["LOW", "NORMAL", "HIGH", "URGENT"];
const PRIORITY_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = { LOW: "neutral", NORMAL: "info", HIGH: "warn", URGENT: "bad" };

export function Helpdesk({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const [status, setStatus] = useState("");
  const [editing, setEditing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const counts = useData<Ticket[]>("/crm/api/tickets", session, []);
  const tickets = useData<Ticket[]>(`/crm/api/tickets${status ? `?status=${status}` : ""}`, session, []);
  const count = (s: string) => counts.data.filter((x) => x.status === s).length;

  async function setTicketStatus(tk: Ticket, next: string) {
    setError(null);
    try { await api(`/crm/api/tickets/${tk.id}/status`, { method: "PATCH", json: { status: next } }, session); tickets.reload(); counts.reload(); }
    catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title={t("helpdesk.title")} subtitle={t("helpdesk.subtitle")} actions={
        can("crm:tickets:create") && <Button onClick={() => setEditing(true)}>{t("helpdesk.new")}</Button>
      } />
      <div className="stats">
        {TICKET_STATUSES.map((s) => (
          <button key={s} className={`stat-btn${status === s ? " on" : ""}`} onClick={() => setStatus(status === s ? "" : s)}>
            <span className="muted">{t(`status.${s}`)}</span><strong>{count(s)}</strong>
          </button>
        ))}
      </div>
      <ErrorBox message={tickets.error ?? error} />
      <Card>
        {tickets.data.length === 0 && !tickets.loading ? <Empty text={t("helpdesk.empty")} /> : (
          <Table headers={[t("col.request"), t("col.priority"), t("col.type"), t("col.category"), t("col.source"), t("col.status"), t("col.opened"), ""]}>
            {tickets.data.map((tk) => (
              <tr key={tk.id}>
                <td><strong>{tk.subject}</strong><div className="muted small">{tk.description}</div></td>
                <td><Badge tone={PRIORITY_TONE[tk.priority]}>{tOr(`priority.${tk.priority}`, tk.priority)}</Badge></td>
                <td>{tk.type ? tOr(`ticketType.${tk.type}`, tk.type) : t("common.dash")}</td>
                <td>{tk.category ? tOr(`ticketCategory.${tk.category}`, tk.category) : t("common.dash")}</td>
                <td>{tk.source ? tOr(`ticketSource.${tk.source}`, tk.source) : t("common.dash")}</td>
                <td><Badge tone={tk.status === "RESOLVED" || tk.status === "CLOSED" ? "good" : tk.status === "WAITING" ? "warn" : "info"}>{tOr(`status.${tk.status}`, tk.status)}</Badge></td>
                <td>{shortDate(tk.createdAt)}</td>
                <td className="right">
                  {can("crm:tickets:update") && (
                    <select value={tk.status} onChange={(e) => setTicketStatus(tk, e.target.value)}>
                      {TICKET_STATUSES.map((s) => <option key={s} value={s}>{t(`status.${s}`)}</option>)}
                    </select>
                  )}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={t("helpdesk.newTitle")}
          fields={[
            { key: "subject", label: t("field.subject"), required: true },
            { key: "description", label: t("field.description") },
            { key: "priority", label: t("field.priority"), options: PRIORITIES.map((v) => ({ value: v, label: t(`priority.${v}`) })) },
            { key: "source", label: t("field.source"), options: ["EMAIL", "PHONE", "PORTAL"].map((v) => ({ value: v, label: t(`ticketSource.${v}`) })) },
            { key: "type", label: t("field.type"), options: ["SERVICE", "BILLING", "WARRANTY"].map((v) => ({ value: v, label: t(`ticketType.${v}`) })) },
            { key: "category", label: t("col.category"), options: ["SCHEDULING", "PARTS", "INVOICE"].map((v) => ({ value: v, label: t(`ticketCategory.${v}`) })) }
          ]}
          initial={{ subject: "", description: "", priority: "NORMAL", source: "EMAIL", type: "SERVICE", category: "SCHEDULING" }}
          session={session}
          path="/crm/api/tickets"
          method="POST"
          onClose={() => setEditing(false)}
          onSave={() => { setEditing(false); tickets.reload(); counts.reload(); }}
        />
      )}
    </>
  );
}

export function Feed({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const [body, setBody] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [open, setOpen] = useState<string | null>(null);
  const [comments, setComments] = useState<FeedComment[]>([]);
  const [draft, setDraft] = useState("");
  const posts = useData<FeedPost[]>("/crm/api/feed", session, []);

  async function publish() {
    setError(null);
    try { await api("/crm/api/feed", { method: "POST", json: { body, pinned: false } }, session); setBody(""); posts.reload(); }
    catch (e) { setError((e as Error).message); }
  }
  async function like(p: FeedPost) {
    setError(null);
    try { await api(`/crm/api/feed/${p.id}/like`, { method: "POST" }, session); posts.reload(); }
    catch (e) { setError((e as Error).message); }
  }
  async function toggleComments(p: FeedPost) {
    if (open === p.id) { setOpen(null); return; }
    setOpen(p.id);
    setComments(await api<FeedComment[]>(`/crm/api/feed/${p.id}/comments`, {}, session));
  }
  async function comment(p: FeedPost) {
    if (!draft.trim()) return;
    try {
      await api(`/crm/api/feed/${p.id}/comments`, { method: "POST", json: { body: draft } }, session);
      setDraft("");
      setComments(await api<FeedComment[]>(`/crm/api/feed/${p.id}/comments`, {}, session));
      posts.reload();
    } catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title={t("feed.title")} subtitle={t("feed.subtitle")} />
      <ErrorBox message={posts.error ?? error} />
      {can("crm:feed:create") && (
        <Card>
          <textarea rows={3} placeholder={t("feed.placeholder")} value={body} onChange={(e) => setBody(e.target.value)} />
          <div className="actions-right"><Button onClick={publish} disabled={!body.trim()}>{t("feed.post")}</Button></div>
        </Card>
      )}
      {posts.data.length === 0 && !posts.loading && <Empty text={t("feed.empty")} />}
      {posts.data.map((p) => (
        <Card key={p.id}>
          <div className="post-head">
            <div className="avatar">{p.authorProfileId ? "•" : "?"}</div>
            <div><strong>{t("feed.teamUpdate")}</strong> {p.pinned && <Badge tone="warn">{t("badge.pinned")}</Badge>}<div className="muted small">{shortDate(p.createdAt)}</div></div>
          </div>
          <p className="post-body">{p.body}</p>
          <div className="post-actions">
            <button className={`link-btn${p.likedByMe ? " on" : ""}`} onClick={() => like(p)}>{p.likedByMe ? "♥" : "♡"} {p.likeCount}</button>
            <button className="link-btn" onClick={() => toggleComments(p)}>💬 {p.commentCount}</button>
          </div>
          {open === p.id && (
            <div className="comments">
              {comments.map((c) => <div key={c.id} className="comment"><span>{c.body}</span><span className="muted small">{shortDate(c.createdAt)}</span></div>)}
              {can("crm:feed:create") && (
                <div className="inline-form">
                  <input placeholder={t("feed.commentPlaceholder")} value={draft} onChange={(e) => setDraft(e.target.value)} />
                  <Button variant="ghost" onClick={() => comment(p)}>{t("common.comment")}</Button>
                </div>
              )}
            </div>
          )}
        </Card>
      ))}
    </>
  );
}
