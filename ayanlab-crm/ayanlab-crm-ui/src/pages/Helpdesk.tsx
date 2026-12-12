import { useState } from "react";
import { api, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { FeedComment, FeedPost, Session, Ticket } from "../types";
import { Badge, Button, Card, ErrorBox, PageHeader, Table, Empty } from "../components/ui";
import { RecordForm } from "./Sales";

const TICKET_STATUSES = ["INBOX", "IN_PROGRESS", "WAITING", "RESOLVED", "CLOSED"];
const PRIORITY_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = { LOW: "neutral", NORMAL: "info", HIGH: "warn", URGENT: "bad" };

export function Helpdesk({ session }: { session: Session }) {
  const can = useCan(session);
  const [status, setStatus] = useState("");
  const [editing, setEditing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const counts = useData<Ticket[]>("/crm/api/tickets", session, []);
  const tickets = useData<Ticket[]>(`/crm/api/tickets${status ? `?status=${status}` : ""}`, session, []);
  const count = (s: string) => counts.data.filter((t) => t.status === s).length;

  async function setTicketStatus(t: Ticket, next: string) {
    setError(null);
    try { await api(`/crm/api/tickets/${t.id}/status`, { method: "PATCH", json: { status: next } }, session); tickets.reload(); counts.reload(); }
    catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title="Helpdesk" subtitle="Customer requests from intake to resolution" actions={
        can("crm:tickets:create") && <Button onClick={() => setEditing(true)}>New request</Button>
      } />
      <div className="stats">
        {TICKET_STATUSES.map((s) => (
          <button key={s} className={`stat-btn${status === s ? " on" : ""}`} onClick={() => setStatus(status === s ? "" : s)}>
            <span className="muted">{s.replace("_", " ")}</span><strong>{count(s)}</strong>
          </button>
        ))}
      </div>
      <ErrorBox message={tickets.error ?? error} />
      <Card>
        {tickets.data.length === 0 && !tickets.loading ? <Empty text="No requests in this view." /> : (
          <Table headers={["Request", "Priority", "Type", "Category", "Source", "Status", "Opened", ""]}>
            {tickets.data.map((t) => (
              <tr key={t.id}>
                <td><strong>{t.subject}</strong><div className="muted small">{t.description}</div></td>
                <td><Badge tone={PRIORITY_TONE[t.priority]}>{t.priority}</Badge></td>
                <td>{t.type ?? "—"}</td>
                <td>{t.category ?? "—"}</td>
                <td>{t.source ?? "—"}</td>
                <td><Badge tone={t.status === "RESOLVED" || t.status === "CLOSED" ? "good" : t.status === "WAITING" ? "warn" : "info"}>{t.status.replace("_", " ")}</Badge></td>
                <td>{shortDate(t.createdAt)}</td>
                <td className="right">
                  {can("crm:tickets:update") && (
                    <select value={t.status} onChange={(e) => setTicketStatus(t, e.target.value)}>
                      {TICKET_STATUSES.map((s) => <option key={s} value={s}>{s.replace("_", " ")}</option>)}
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
          title="New helpdesk request"
          fields={[
            { key: "subject", label: "Subject", required: true },
            { key: "description", label: "Description" },
            { key: "priority", label: "Priority", options: ["LOW", "NORMAL", "HIGH", "URGENT"].map((v) => ({ value: v, label: v })) },
            { key: "source", label: "Source", options: [{ value: "EMAIL", label: "Email" }, { value: "PHONE", label: "Phone" }, { value: "PORTAL", label: "Customer portal" }] },
            { key: "type", label: "Type", options: [{ value: "SERVICE", label: "Service request" }, { value: "BILLING", label: "Billing question" }, { value: "WARRANTY", label: "Warranty claim" }] },
            { key: "category", label: "Category", options: [{ value: "SCHEDULING", label: "Scheduling" }, { value: "PARTS", label: "Parts & equipment" }, { value: "INVOICE", label: "Invoices" }] }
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
      <PageHeader title="News feed" subtitle="Share updates, wins and notes with the team" />
      <ErrorBox message={posts.error ?? error} />
      {can("crm:feed:create") && (
        <Card>
          <textarea rows={3} placeholder="Share a customer note, status update or idea…" value={body} onChange={(e) => setBody(e.target.value)} />
          <div className="actions-right"><Button onClick={publish} disabled={!body.trim()}>Post</Button></div>
        </Card>
      )}
      {posts.data.length === 0 && !posts.loading && <Empty text="No posts yet." />}
      {posts.data.map((p) => (
        <Card key={p.id}>
          <div className="post-head">
            <div className="avatar">{p.authorProfileId ? "•" : "?"}</div>
            <div><strong>Team update</strong> {p.pinned && <Badge tone="warn">Pinned</Badge>}<div className="muted small">{shortDate(p.createdAt)}</div></div>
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
                  <input placeholder="Write a comment" value={draft} onChange={(e) => setDraft(e.target.value)} />
                  <Button variant="ghost" onClick={() => comment(p)}>Comment</Button>
                </div>
              )}
            </div>
          )}
        </Card>
      ))}
    </>
  );
}
