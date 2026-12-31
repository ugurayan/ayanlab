import { AccountNotice } from "./components/AccountNotice";
import { useEffect, useRef, useState, type ReactNode } from "react";
import { useToast } from "@astryxdesign/core/Toast";
import { api, loadSession, saveSession, SESSION_EXPIRED_EVENT } from "./api";
import type { Session } from "./types";
import { useT } from "./i18n/locale";
import { NAV, LABEL_KEY, type PageKey } from "./nav";

const ALL_ITEMS = NAV.flatMap((group) => group.items);
const PAGE_KEYS = new Set<string>(ALL_ITEMS.map((item) => item.key));

/** Each page has its own URL path, e.g. `/leads`. Unknown paths open the dashboard. */
function pageFromPath(pathname: string): PageKey {
  const key = pathname.replace(/^\/+|\/+$/g, "");
  return PAGE_KEYS.has(key) ? (key as PageKey) : "dashboard";
}
import { Topbar } from "./components/Topbar";
import { Auth } from "./pages/Auth";
import { Dashboard } from "./pages/Dashboard";
import { Companies, Contacts } from "./pages/Sales";
import { Products } from "./pages/Products";
import { Opportunities } from "./pages/Pipeline";
import { Quotes, Orders } from "./pages/Documents";
import { Team, Reminders } from "./pages/Team";
import { Reports } from "./pages/Reports";
import { Settings } from "./pages/Settings";
import { Leads, Activities, Contracts } from "./pages/Leads";
import { Helpdesk, Feed } from "./pages/Helpdesk";
import { Forms, Goals } from "./pages/Forms";
import { Automation } from "./pages/Automation";
import { ControlPanel } from "./pages/ControlPanel";
import { Messages } from "./pages/Messages";
import { Notes } from "./pages/Notes";
import { Icon } from "./components/Icon";
import { useChatSound } from "./presence";

export default function App() {
  const { t } = useT();
  const [session, setSession] = useState<Session | null>(() => loadSession());
  const [page, setPage] = useState<PageKey>(() => pageFromPath(window.location.pathname));
  const [navOpen, setNavOpen] = useState(false);
  const showToast = useToast();
  const deniedPageShown = useRef<PageKey | null>(null);

  // A rejected token ends the session here, so the user lands on sign-in instead of a wall of permission errors.
  useEffect(() => {
    const expired = () => {
      saveSession(null);
      setSession(null);
    };
    window.addEventListener(SESSION_EXPIRED_EVENT, expired);
    return () => window.removeEventListener(SESSION_EXPIRED_EVENT, expired);
  }, []);

  // Browser back/forward and typed URLs follow the page path.
  useEffect(() => {
    const onPop = () => setPage(pageFromPath(window.location.pathname));
    window.addEventListener("popstate", onPop);
    return () => window.removeEventListener("popstate", onPop);
  }, []);

  // A session saved before a permission or subscription change keeps its old permission list. On load the current
  // permissions are read again, so new modules show without signing out.
  const sessionUserId = session?.userId;
  useEffect(() => {
    if (!session) return;
    let cancelled = false;
    api<{ permissions: string[]; roles: string[] }>("/crm/api/authorization/context", { method: "GET" }, session)
      .then((ctx) => {
        if (cancelled) return;
        const same = JSON.stringify(ctx.permissions ?? []) === JSON.stringify(session.permissions)
          && JSON.stringify(ctx.roles ?? []) === JSON.stringify(session.roles);
        if (same) return;
        const next: Session = { ...session, permissions: ctx.permissions ?? [], roles: ctx.roles ?? [] };
        saveSession(next);
        setSession(next);
      })
      .catch(() => undefined);
    return () => { cancelled = true; };
    // Runs once per signed-in user; token refreshes are handled by the request layer.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [sessionUserId]);

  // Presence: this signed-in tab is online while it sends a heartbeat (every 30 seconds).
  useEffect(() => {
    if (!session) return;
    const beat = () => api("/crm/api/presence/heartbeat", { method: "POST" }, session).catch(() => undefined);
    beat();
    const id = window.setInterval(beat, 30_000);
    return () => window.clearInterval(id);
  }, [session]);

  // Chat alert: plays a sound for new messages only while the member's status is Available.
  useChatSound(session);

  // A page the user cannot read shows a short top notice, then it disappears on its own.
  useEffect(() => {
    if (!session) return;
    const perm = ALL_ITEMS.find((item) => item.key === page)?.read;
    const denied = !!perm && !session.permissions.includes(perm);
    if (!denied) {
      deniedPageShown.current = null;
      return;
    }
    if (deniedPageShown.current === page) return;
    deniedPageShown.current = page;
    showToast({ body: t("common.accessDenied"), type: "error", isAutoHide: true, autoHideDuration: 4000 });
  }, [page, session, showToast, t]);

  if (!session) return <Auth onLogin={setSession} />;

  // On small screens the sidebar is a drawer; picking a page closes it.
  const navigate = (p: PageKey) => {
    if (window.location.pathname !== `/${p}`) window.history.pushState(null, "", `/${p}`);
    setPage(p);
    setNavOpen(false);
  };

  const can = (perm?: string) => !perm || session.permissions.includes(perm);
  const readPerm = ALL_ITEMS.find((item) => item.key === page)?.read;
  const logout = () => {
    saveSession(null);
    setSession(null);
  };

  let content: ReactNode;
  // A page the signed-in user cannot read does not fetch its data.
  // A page the user cannot read stays empty; the "Access denied" notice is the toast shown above.
  if (!can(readPerm)) {
    content = null;
  } else switch (page) {
    case "dashboard": content = <Dashboard session={session} />; break;
    case "companies": content = <Companies session={session} />; break;
    case "contacts": content = <Contacts session={session} />; break;
    case "opportunities": content = <Opportunities session={session} />; break;
    case "quotes": content = <Quotes session={session} />; break;
    case "orders": content = <Orders session={session} />; break;
    case "products": content = <Products session={session} />; break;
    case "reports": content = <Reports session={session} />; break;
    case "reminders": content = <Reminders session={session} />; break;
    case "feed": content = <Feed session={session} />; break;
    case "leads": content = <Leads session={session} />; break;
    case "activities": content = <Activities session={session} />; break;
    case "contracts": content = <Contracts session={session} />; break;
    case "tickets": content = <Helpdesk session={session} />; break;
    case "forms": content = <Forms session={session} />; break;
    case "goals": content = <Goals session={session} />; break;
    case "control": content = <ControlPanel session={session} />; break;
    case "messages": content = <Messages session={session} />; break;
    case "notes": content = <Notes session={session} />; break;
    case "automation": content = <Automation session={session} />; break;
    case "team": content = <Team session={session} />; break;
    case "settings": content = <Settings session={session} />; break;
  }

  return (
    <div className="app">
      <div className={`nav-backdrop${navOpen ? " open" : ""}`} onClick={() => setNavOpen(false)} aria-hidden="true" />
      <aside className={`sidebar${navOpen ? " open" : ""}`}>
        <div className="brand">
          <div className="brand-mark">AY</div>
          <div>
            <strong>{t("app.name")}</strong>
            <span className="muted small">{t("app.region")}</span>
          </div>
        </div>
        {NAV.map((group) => {
          const items = group.items.filter((i) => can(i.read));
          if (items.length === 0) return null;
          return (
            <nav key={group.section}>
              <span className="nav-section">{t(group.section)}</span>
              {items.map((item) => (
                <button key={item.key} className={`nav-item${page === item.key ? " active" : ""}`} onClick={() => navigate(item.key)}>
                  <span className="nav-icon"><Icon name={item.icon} size={18} /></span>
                  {t(LABEL_KEY[item.key])}
                </button>
              ))}
            </nav>
          );
        })}
        <div className="sidebar-footer">
          <div className="avatar">{session.name.slice(0, 1).toUpperCase()}</div>
          <div className="who">
            <strong>{session.name}</strong>
            <span className="muted small">{session.roles.join(", ").replace(/_/g, " ").toLowerCase() || session.email}</span>
          </div>
          <button className="icon-btn" onClick={logout} title={t("common.signOut")} aria-label={t("common.signOut")}><Icon name="logout" /></button>
        </div>
      </aside>
      <div className="main-col">
        <AccountNotice session={session} onSessionChange={setSession} />
        <Topbar session={session} page={page} can={can} onNavigate={navigate} onMenu={() => setNavOpen((o) => !o)} />
        <main key={page} className="content page-view">{content}</main>
      </div>
    </div>
  );
}
