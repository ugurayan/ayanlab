import { useEffect, useRef, useState } from "react";
import { api, shortDate } from "../api";
import { useData } from "../useData";
import type { AppNotification, Session } from "../types";
import { NAV, LABEL_KEY, type PageKey } from "../nav";
import { useT } from "../i18n/locale";
import { useTheme } from "../theme";
import { LanguageSelect } from "./LanguageSelect";
import { ChatPanel } from "./ChatPanel";
import { Icon } from "./Icon";
import { SidePanel } from "./SidePanel";

interface Props {
  session: Session;
  page: PageKey;
  can: (perm?: string) => boolean;
  onNavigate: (page: PageKey) => void;
  onMenu: () => void;
}

const POLL_MS = 30_000;

/** Top bar: menu, page search, language, theme, notifications, chat, guide and full screen. */
export function Topbar({ session, page, can, onNavigate, onMenu }: Props) {
  const { t } = useT();
  const { theme, setTheme } = useTheme();
  const [notifOpen, setNotifOpen] = useState(false);
  const [chatOpen, setChatOpen] = useState(false);
  const [query, setQuery] = useState("");
  const [guideOpen, setGuideOpen] = useState(false);
  const [fullscreen, setFullscreen] = useState(false);
  const wrapRef = useRef<HTMLDivElement>(null);

  const notifications = useData<AppNotification[]>("/crm/api/notifications", session, []);
  const unread = useData<{ unread: number }>("/crm/api/messages/unread-count", session, { unread: 0 });
  const { reload: reloadNotifications } = notifications;
  const { reload: reloadUnread } = unread;

  // Refresh notifications and the unread chat counter in the background.
  useEffect(() => {
    const id = window.setInterval(() => {
      reloadNotifications();
      reloadUnread();
    }, POLL_MS);
    return () => window.clearInterval(id);
  }, [reloadNotifications, reloadUnread]);

  // Close the notification dropdown on outside click or Escape.
  useEffect(() => {
    const onDown = (e: MouseEvent) => {
      if (wrapRef.current && !wrapRef.current.contains(e.target as Node)) setNotifOpen(false);
    };
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") setNotifOpen(false);
    };
    document.addEventListener("mousedown", onDown);
    document.addEventListener("keydown", onKey);
    return () => {
      document.removeEventListener("mousedown", onDown);
      document.removeEventListener("keydown", onKey);
    };
  }, []);

  useEffect(() => {
    const onChange = () => setFullscreen(!!document.fullscreenElement);
    document.addEventListener("fullscreenchange", onChange);
    return () => document.removeEventListener("fullscreenchange", onChange);
  }, []);

  // Read notifications leave the panel, so a read one never shows again.
  async function markRead(n: AppNotification) {
    await api(`/crm/api/notifications/${n.id}/read`, { method: "POST" }, session);
    reloadNotifications();
  }

  async function markAllRead() {
    await api("/crm/api/notifications/read-all", { method: "POST" }, session);
    reloadNotifications();
  }

  async function openNotification(n: AppNotification) {
    await markRead(n).catch(() => undefined);
    setNotifOpen(false);
    if (n.link && NAV.some((g) => g.items.some((i) => i.key === n.link))) onNavigate(n.link as PageKey);
  }

  function toggleNotifications() {
    setNotifOpen((o) => !o);
    reloadNotifications();
  }

  function toggleFullscreen() {
    if (document.fullscreenElement) void document.exitFullscreen();
    else void document.documentElement.requestFullscreen?.();
  }

  function go(page: PageKey) {
    onNavigate(page);
    setQuery("");
  }

  const open = notifications.data;
  const q = query.trim().toLowerCase();
  const results = q
    ? NAV.flatMap((g) => g.items).filter((i) => can(i.read) && t(LABEL_KEY[i.key]).toLowerCase().includes(q))
    : [];

  return (
    <>
      <header className="topbar" ref={wrapRef}>
        <button className="topbar-btn topbar-menu" onClick={onMenu} aria-label={t("topbar.menu")} title={t("topbar.menu")}><Icon name="menu" /></button>
        <div className="search-wrap">
          <span className="search-icon" aria-hidden="true"><Icon name="search" size={16} /></span>
          <input
            className="topbar-search"
            type="search"
            placeholder={t("topbar.search")}
            aria-label={t("topbar.search")}
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === "Enter" && results[0]) go(results[0].key);
              if (e.key === "Escape") setQuery("");
            }}
          />
          {q && (
            <div className="panel search-panel">
              {results.length === 0 ? <p className="muted small">{t("topbar.noResults")}</p> : results.map((i) => (
                <button key={i.key} className="panel-item" onClick={() => go(i.key)}>
                  <span className="nav-icon"><Icon name={i.icon} /></span> {t(LABEL_KEY[i.key])}
                </button>
              ))}
            </div>
          )}
        </div>

        <div className="topbar-actions">
          <LanguageSelect className="lang-select topbar-lang" />

          <div className="theme-seg" role="group">
            <button
              className={`theme-seg-btn${theme === "light" ? " on" : ""}`}
              onClick={() => setTheme("light")}
              aria-pressed={theme === "light"}
              title={t("topbar.themeLight")}
              aria-label={t("topbar.themeLight")}
            >
              <Icon name="sun" size={15} />
            </button>
            <button
              className={`theme-seg-btn${theme === "dark" ? " on" : ""}`}
              onClick={() => setTheme("dark")}
              aria-pressed={theme === "dark"}
              title={t("topbar.themeDark")}
              aria-label={t("topbar.themeDark")}
            >
              <Icon name="moon" size={15} />
            </button>
          </div>

          <div className="topbar-pop">
            <button className="topbar-btn" onClick={toggleNotifications} title={t("topbar.notifications")} aria-label={t("topbar.notifications")}>
              <Icon name="bell" />
              {open.length > 0 && <span className="count">{open.length}</span>}
            </button>
            {notifOpen && (
              <div className="panel notif-panel">
                <div className="notif-head">
                  <strong>{t("topbar.notifications")}</strong>
                  {open.length > 0 && <button className="link-btn" onClick={markAllRead}>{t("notifications.markAllRead")}</button>}
                </div>
                {open.length === 0 ? <p className="muted small">{t("topbar.notificationsEmpty")}</p> : open.map((n) => (
                  <div key={n.id} className="notif-item">
                    <button className="notif-open" onClick={() => openNotification(n)}>
                      <span>{n.title}</span>
                      {n.body && <span className="muted small">{n.body}</span>}
                      <span className="muted small">{t("notifications.expiresOn", { date: shortDate(n.expiresAt) })}</span>
                    </button>
                    <button className="icon-btn notif-read" onClick={() => markRead(n)} title={t("notifications.markRead")} aria-label={t("notifications.markRead")}><Icon name="check" /></button>
                  </div>
                ))}
              </div>
            )}
          </div>

          <button className="topbar-btn" onClick={() => setChatOpen((o) => !o)} title={t("topbar.chat")} aria-label={t("topbar.chat")}>
            <Icon name="chat" />
            {unread.data.unread > 0 && <span className="count">{unread.data.unread}</span>}
          </button>

          <button className="topbar-btn" onClick={() => setGuideOpen(true)} title={t("topbar.guide")} aria-label={t("topbar.guide")}><Icon name="help" /></button>
          <button className="topbar-btn" onClick={toggleFullscreen} title={fullscreen ? t("topbar.exitFullscreen") : t("topbar.fullscreen")} aria-label={fullscreen ? t("topbar.exitFullscreen") : t("topbar.fullscreen")}>
            <Icon name={fullscreen ? "exitFullscreen" : "fullscreen"} />
          </button>
        </div>
      </header>

      {chatOpen && (
        <ChatPanel
          session={session}
          onClose={() => setChatOpen(false)}
          onOpenMailbox={() => {
            setChatOpen(false);
            go("messages");
          }}
          onChanged={reloadUnread}
        />
      )}

      {guideOpen && (
        <SidePanel title={t("topbar.guideTitle")} onClose={() => setGuideOpen(false)}>
          <p className="muted">{t("topbar.guideIntro")}</p>
          {NAV.filter((group) => group.items.some((i) => i.key === page)).map((group) => (
            <section key={group.section} style={{ marginBottom: 16 }}>
              <strong>{t(group.section)}</strong>
              <ul className="guide-list">
                {group.items.filter((i) => can(i.read)).map((item) => (
                  <li key={item.key}>
                    <button type="button" className="link-btn" onClick={() => { setGuideOpen(false); onNavigate(item.key); }}>
                      {t(LABEL_KEY[item.key])}
                    </button>
                  </li>
                ))}
              </ul>
            </section>
          ))}
          <p className="small muted">{t("topbar.guideTip")}</p>
        </SidePanel>
      )}
    </>
  );
}
