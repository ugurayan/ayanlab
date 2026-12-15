import { useState } from "react";
import { api, dateTime } from "../api";
import { useData } from "../useData";
import type { InternalMessage, Member, Session } from "../types";
import { Button, ErrorBox, Field, Modal, PageHeader } from "../components/ui";
import { Icon, type IconName } from "../components/Icon";
import { Avatar } from "../components/Avatar";
import { useT } from "../i18n/locale";

type Folder = "inbox" | "sent" | "trash";

const FOLDERS: { key: Folder; icon: IconName; label: string }[] = [
  { key: "inbox", icon: "inbox", label: "messages.inbox" },
  { key: "sent", icon: "send", label: "messages.sent" },
  { key: "trash", icon: "trash", label: "messages.trash" },
];

/** Internal mail: folders, a message list and a reading pane. Works between company members only. */
export function Messages({ session }: { session: Session }) {
  const { t } = useT();
  const [folder, setFolder] = useState<Folder>("inbox");
  const [selected, setSelected] = useState<InternalMessage | null>(null);
  const [composing, setComposing] = useState<{ to: string[]; subject: string; parentId?: string } | null>(null);
  const [error, setError] = useState<string | null>(null);
  const list = useData<InternalMessage[]>(`/crm/api/messages?folder=${folder}`, session, []);
  const members = useData<Member[]>("/crm/api/members", session, []);
  const unread = useData<{ unread: number }>("/crm/api/messages/unread-count", session, { unread: 0 });
  const names = new Map(members.data.filter((m) => m.profileId).map((m) => [m.profileId!, m.displayName]));
  const nameOf = (id: string) => names.get(id) ?? t("messages.unknownSender");
  const otherOf = (m: InternalMessage) => (folder === "sent" ? m.recipientProfileId : m.senderProfileId);

  function changeFolder(f: Folder) {
    setFolder(f);
    setSelected(null);
    setError(null);
  }

  async function open(m: InternalMessage) {
    setSelected(m);
    if (folder === "inbox" && !m.readAt) {
      await api(`/crm/api/messages/${m.id}/read`, { method: "POST" }, session).catch(() => undefined);
      list.reload();
      unread.reload();
    }
  }

  // Moves a message to trash (hides it from this person's folders) or brings it back.
  async function moveToTrash(m: InternalMessage) {
    setError(null);
    try {
      await api(`/crm/api/messages/${m.id}`, { method: "DELETE" }, session);
      setSelected(null);
      list.reload();
      unread.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  async function restore(m: InternalMessage) {
    setError(null);
    try {
      await api(`/crm/api/messages/${m.id}/restore`, { method: "POST" }, session);
      setSelected(null);
      list.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("messages.title")} subtitle={t("messages.subtitle")} />
      <ErrorBox message={list.error ?? error} />

      <div className="mail-layout">
        <aside className="mail-side">
          <button className="btn btn-primary mail-compose" onClick={() => setComposing({ to: [], subject: "" })}>
            <Icon name="plus" size={16} /> {t("messages.compose")}
          </button>
          <nav className="mail-folders" aria-label={t("messages.title")}>
            {FOLDERS.map((f) => (
              <button key={f.key} className={`mail-folder${folder === f.key ? " on" : ""}`} onClick={() => changeFolder(f.key)}>
                <Icon name={f.icon} />
                <span>{t(f.label)}</span>
                {f.key === "inbox" && unread.data.unread > 0 && <span className="mail-count">{unread.data.unread}</span>}
              </button>
            ))}
          </nav>
        </aside>

        <section className="mail-list-pane" aria-label={t(FOLDERS.find((f) => f.key === folder)!.label)}>
          {list.data.length === 0 && !list.loading ? (
            <p className="muted mail-empty">{t("messages.empty")}</p>
          ) : (
            <ul className="mail-list">
              {list.data.map((m) => {
                const isUnread = folder === "inbox" && !m.readAt;
                const other = otherOf(m);
                return (
                  <li key={m.id}>
                    <button className={`mail-row${selected?.id === m.id ? " active" : ""}${isUnread ? " unread" : ""}`} onClick={() => open(m)}>
                      <Avatar name={nameOf(other)} seed={other} size={36} />
                      <span className="mail-row-text">
                        <span className="mail-row-top">
                          <span className="mail-from">{folder === "sent" ? `${t("messages.to")} ${nameOf(other)}` : nameOf(other)}</span>
                          <span className="muted small mail-date">{dateTime(m.createdAt)}</span>
                        </span>
                        <span className="mail-subject">{m.subject || t("messages.noSubject")}</span>
                        <span className="mail-snippet muted small">{m.body.slice(0, 120)}</span>
                      </span>
                    </button>
                  </li>
                );
              })}
            </ul>
          )}
        </section>

        <section className="mail-detail-pane">
          {!selected ? (
            <p className="muted mail-empty">{t("messages.pickOne")}</p>
          ) : (
            <article className="mail-detail">
              <h2 className="mail-title">{selected.subject || t("messages.noSubject")}</h2>
              <div className="mail-meta">
                <Avatar name={nameOf(otherOf(selected))} seed={otherOf(selected)} size={40} />
                <div>
                  <strong>{folder === "sent" ? nameOf(selected.recipientProfileId) : nameOf(selected.senderProfileId)}</strong>
                  <div className="muted small">
                    {folder === "sent" ? t("messages.sentTo") : t("messages.to")} {folder === "sent" ? nameOf(selected.recipientProfileId) : t("messages.me")}
                    {" · "}{dateTime(selected.createdAt)}
                  </div>
                </div>
              </div>
              <p className="mail-body">{selected.body}</p>
              <div className="actions">
                {folder === "inbox" && (
                  <Button onClick={() => setComposing({
                    to: [selected.senderProfileId],
                    subject: selected.subject ?? "",
                    parentId: selected.id,
                  })}>
                    <Icon name="reply" size={16} /> {t("messages.reply")}
                  </Button>
                )}
                {folder === "trash" ? (
                  <Button variant="ghost" onClick={() => restore(selected)}>
                    <Icon name="restore" size={16} /> {t("messages.restore")}
                  </Button>
                ) : (
                  <Button variant="ghost" onClick={() => moveToTrash(selected)}>
                    <Icon name="trash" size={16} /> {t("messages.delete")}
                  </Button>
                )}
              </div>
            </article>
          )}
        </section>
      </div>

      {composing && (
        <Compose
          session={session}
          members={members.data}
          initial={composing}
          onClose={() => setComposing(null)}
          onSent={() => {
            setComposing(null);
            list.reload();
            unread.reload();
          }}
        />
      )}
    </>
  );
}

function Compose({ session, members, initial, onClose, onSent }: {
  session: Session;
  members: Member[];
  initial: { to: string[]; subject: string; parentId?: string };
  onClose: () => void;
  onSent: () => void;
}) {
  const { t } = useT();
  const [to, setTo] = useState<string[]>(initial.to);
  const [subject, setSubject] = useState(initial.subject);
  const [body, setBody] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const recipients = members.filter((m) => m.profileId && m.profileId !== session.profileId && m.active);

  async function send() {
    setError(null);
    if (to.length === 0) return setError(t("messages.recipientRequired"));
    if (!body.trim()) return setError(t("messages.bodyRequired"));
    setSaving(true);
    try {
      await api("/crm/api/messages", {
        method: "POST",
        json: { recipientProfileIds: to, subject: subject.trim() || null, body: body.trim(), parentId: initial.parentId ?? null },
      }, session);
      onSent();
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <Modal
      title={initial.parentId ? t("messages.reply") : t("messages.compose")}
      onClose={onClose}
      footer={<>
        <Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button>
        <Button onClick={send} disabled={saving}>{saving ? t("common.saving") : t("messages.send")}</Button>
      </>}
    >
      <ErrorBox message={error} />
      <Field label={t("messages.to")} full>
        <div className="check-list">
          {recipients.length === 0 && <p className="muted small">{t("chat.noMembers")}</p>}
          {recipients.map((m) => (
            <label key={m.id} className="check-row">
              <input type="checkbox" checked={to.includes(m.profileId!)} onChange={() =>
                setTo((cur) => (cur.includes(m.profileId!) ? cur.filter((x) => x !== m.profileId) : [...cur, m.profileId!]))} />
              <span>{m.displayName}</span>
            </label>
          ))}
        </div>
      </Field>
      <div className="form-grid">
        <Field label={t("messages.subject")} full>
          <input value={subject} onChange={(e) => setSubject(e.target.value)} />
        </Field>
        <Field label={t("messages.body")} full>
          <textarea rows={6} value={body} onChange={(e) => setBody(e.target.value)} />
        </Field>
      </div>
    </Modal>
  );
}
