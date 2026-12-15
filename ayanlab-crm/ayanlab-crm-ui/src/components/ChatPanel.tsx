import { useEffect, useRef, useState } from "react";
import { api, dateTime } from "../api";
import { useData } from "../useData";
import type { InternalMessage, Member, Session } from "../types";
import { useT } from "../i18n/locale";
import { ErrorBox } from "./ui";
import { Icon } from "./Icon";
import { Avatar } from "./Avatar";
import { PRESENCE_STATUSES, presenceDotClass } from "../presence";

const CHAT_POLL_MS = 5_000;
const PRESENCE_POLL_MS = 20_000;

interface RosterEntry { profileId: string; status: string; online: boolean }

/**
 * Company chat. A slim rail on the right lists colleagues as avatars (online ones first, with an
 * unread count). Opening one shows the one-to-one thread in a pane beside the rail.
 */
export function ChatPanel({ session, onClose, onOpenMailbox, onChanged }: {
  session: Session;
  onClose: () => void;
  onOpenMailbox: () => void;
  onChanged: () => void;
}) {
  const { t } = useT();
  const members = useData<Member[]>("/crm/api/members", session, []);
  const roster = useData<RosterEntry[]>("/crm/api/presence/roster", session, []);
  const mine = useData<{ status: string }>("/crm/api/presence/me", session, { status: "AVAILABLE" });
  const unreadBy = useData<Record<string, number>>("/crm/api/messages/unread-by-sender", session, {});
  const [peer, setPeer] = useState<Member | null>(null);
  const [thread, setThread] = useState<InternalMessage[]>([]);
  const [draft, setDraft] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [statusOpen, setStatusOpen] = useState(false);
  const endRef = useRef<HTMLDivElement>(null);
  const { reload: reloadRoster } = roster;
  const { reload: reloadUnread } = unreadBy;

  // The rail refreshes while open; the app shell sends the heartbeat.
  useEffect(() => {
    const id = window.setInterval(() => {
      reloadRoster();
      reloadUnread();
    }, PRESENCE_POLL_MS);
    return () => window.clearInterval(id);
  }, [reloadRoster, reloadUnread]);

  async function chooseStatus(value: string) {
    setStatusOpen(false);
    setError(null);
    try {
      await api("/crm/api/presence/me", { method: "PUT", json: { status: value } }, session);
      mine.reload();
      reloadRoster();
    } catch (e) {
      setError((e as Error).message);
    }
  }
  const myStatus = mine.data.status;
  const statusLabel = (value: string) => t(PRESENCE_STATUSES.find((s) => s.value === value)?.labelKey ?? "presence.available");

  async function loadThread(p: Member) {
    if (!p.profileId) return;
    try {
      setThread(await api<InternalMessage[]>(`/crm/api/messages/conversation/${p.profileId}`, { method: "GET" }, session));
      onChanged();
      reloadUnread();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  // Poll the open thread so replies appear without a reload.
  useEffect(() => {
    if (!peer) return;
    void loadThread(peer);
    const id = window.setInterval(() => void loadThread(peer), CHAT_POLL_MS);
    return () => window.clearInterval(id);
    // loadThread closes over session only; re-running on peer change is what matters here
  }, [peer]); // eslint-disable-line react-hooks/exhaustive-deps

  useEffect(() => {
    endRef.current?.scrollIntoView({ block: "end" });
  }, [thread.length]);

  async function send() {
    const body = draft.trim();
    if (!body || !peer?.profileId) return;
    setError(null);
    try {
      await api("/crm/api/messages", { method: "POST", json: { recipientProfileIds: [peer.profileId], body } }, session);
      setDraft("");
      await loadThread(peer);
    } catch (e) {
      setError((e as Error).message);
    }
  }

  const rosterById = new Map(roster.data.map((r) => [r.profileId, r]));
  const onlineSet = new Set(roster.data.filter((r) => r.online).map((r) => r.profileId));
  const dotFor = (profileId: string) => {
    const entry = rosterById.get(profileId);
    return presenceDotClass(entry?.status, !!entry?.online);
  };
  const others = members.data.filter((m) => m.profileId && m.profileId !== session.profileId && m.active);
  const sorted = [...others].sort((a, b) => Number(onlineSet.has(b.profileId!)) - Number(onlineSet.has(a.profileId!)));
  const names = new Map(members.data.filter((m) => m.profileId).map((m) => [m.profileId!, m.displayName]));

  return (
    <>
      {peer && (
        <section className="chat-thread-pane" aria-label={peer.displayName}>
          <header className="chat-head">
            <Avatar name={peer.displayName} seed={peer.profileId!} size={30}>
              <span className={dotFor(peer.profileId!)} aria-hidden="true" />
            </Avatar>
            <strong>{peer.displayName}</strong>
            <span className="muted small">
              {onlineSet.has(peer.profileId!) ? statusLabel(rosterById.get(peer.profileId!)?.status ?? "AVAILABLE") : t("chat.offline")}
            </span>
            <button className="icon-btn" onClick={() => { setPeer(null); setThread([]); }} aria-label={t("chat.back")} title={t("chat.back")}>
              <Icon name="close" />
            </button>
          </header>

          <ErrorBox message={error ?? members.error} />

          <div className="chat-thread">
            {thread.length === 0 && <p className="muted small">{t("chat.empty")}</p>}
            {thread.map((m) => {
              const mine = m.senderProfileId === session.profileId;
              return (
                <div key={m.id} className={`chat-bubble${mine ? " mine" : ""}`}>
                  <span>{m.body}</span>
                  <span className="muted small">{mine ? "" : `${names.get(m.senderProfileId) ?? ""} · `}{dateTime(m.createdAt)}</span>
                </div>
              );
            })}
            <div ref={endRef} />
          </div>
          <form className="chat-compose" onSubmit={(e) => { e.preventDefault(); void send(); }}>
            <input value={draft} placeholder={t("chat.placeholder")} onChange={(e) => setDraft(e.target.value)} aria-label={t("chat.placeholder")} />
            <button className="btn btn-primary" type="submit" disabled={!draft.trim()}>{t("chat.send")}</button>
          </form>
        </section>
      )}

      <aside className="chat-rail" role="dialog" aria-label={t("chat.title")}>
        <header className="chat-rail-head" title={t("chat.title")}>
          <Icon name="chat" size={20} />
        </header>
        <div className="chat-my-status">
          <button className="rail-btn" onClick={() => setStatusOpen((o) => !o)} aria-expanded={statusOpen}
            title={`${t("presence.setStatus")}: ${statusLabel(myStatus)}`} aria-label={`${t("presence.setStatus")}: ${statusLabel(myStatus)}`}>
            <span className={presenceDotClass(myStatus, true)} aria-hidden="true" />
          </button>
          {statusOpen && (
            <div className="panel status-menu" role="menu">
              <p className="muted small status-hint">{t("presence.soundHint")}</p>
              {PRESENCE_STATUSES.map((s) => (
                <button key={s.value} role="menuitem" className={`panel-item${myStatus === s.value ? " on" : ""}`}
                  onClick={() => void chooseStatus(s.value)}>
                  <span className={presenceDotClass(s.value, true)} aria-hidden="true" /> {t(s.labelKey)}
                </button>
              ))}
            </div>
          )}
        </div>
        <div className="chat-rail-list">
          {sorted.length === 0 && <p className="muted small chat-rail-empty">{t("chat.noMembers")}</p>}
          {sorted.map((m) => {
            const isOnline = onlineSet.has(m.profileId!);
            const count = unreadBy.data[m.profileId!] ?? 0;
            return (
              <button
                key={m.id}
                className={`rail-avatar${peer?.id === m.id ? " active" : ""}`}
                onClick={() => setPeer(m)}
                title={`${m.displayName} · ${isOnline ? t("chat.online") : t("chat.offline")}`}
                aria-label={`${m.displayName}, ${isOnline ? t("chat.online") : t("chat.offline")}${count ? `, ${count}` : ""}`}
              >
                <Avatar name={m.displayName} seed={m.profileId!} size={38}>
                  <span className={dotFor(m.profileId!)} aria-hidden="true" />
                </Avatar>
                {count > 0 && <span className="rail-badge" aria-hidden="true">{count > 99 ? "99+" : count}</span>}
              </button>
            );
          })}
        </div>
        <footer className="chat-rail-foot">
          <button className="rail-btn" onClick={onOpenMailbox} title={t("chat.mailbox")} aria-label={t("chat.mailbox")}>
            <Icon name="inbox" />
          </button>
          <button className="rail-btn" onClick={onClose} title={t("common.close")} aria-label={t("common.close")}>
            <Icon name="close" />
          </button>
        </footer>
      </aside>
    </>
  );
}
