import { useState, type ReactNode } from "react";
import { loadSession, saveSession } from "./api";
import type { Session } from "./types";
import { Login } from "./pages/Login";
import { Dashboard } from "./pages/Dashboard";
import { Companies, Contacts, Products } from "./pages/Sales";
import { Opportunities } from "./pages/Pipeline";
import { Quotes, Orders } from "./pages/Documents";
import { Team, Reminders } from "./pages/Team";
import { Reports } from "./pages/Reports";
import { Settings } from "./pages/Settings";
import { Leads, Activities, Contracts } from "./pages/Leads";
import { Helpdesk, Feed } from "./pages/Helpdesk";
import { Forms, Goals } from "./pages/Forms";
import { ControlPanel } from "./pages/ControlPanel";

type PageKey = "dashboard" | "feed" | "companies" | "contacts" | "leads" | "opportunities" | "quotes" | "orders" | "contracts" | "products" | "activities" | "reports" | "reminders" | "tickets" | "forms" | "goals" | "team" | "control" | "settings";

interface NavItem { key: PageKey; label: string; icon: string; read?: string }

const NAV: { section: string; items: NavItem[] }[] = [
  { section: "Overview", items: [
    { key: "dashboard", label: "Dashboard", icon: "◎", read: "crm:dashboard:read" },
    { key: "feed", label: "News feed", icon: "✉", read: "crm:feed:read" },
    { key: "reports", label: "Reports", icon: "▥", read: "crm:reports:read" },
    { key: "reminders", label: "Reminders", icon: "◷", read: "crm:reminders:read" }
  ] },
  { section: "Sales", items: [
    { key: "leads", label: "Leads", icon: "◌", read: "crm:leads:read" },
    { key: "opportunities", label: "Opportunities", icon: "◈", read: "crm:opportunities:read" },
    { key: "quotes", label: "Quotes", icon: "▤", read: "crm:quotes:read" },
    { key: "orders", label: "Orders", icon: "▦", read: "crm:orders:read" },
    { key: "contracts", label: "Contracts", icon: "▧", read: "crm:contracts:read" },
    { key: "activities", label: "Activities", icon: "☑", read: "crm:activities:read" },
    { key: "products", label: "Products", icon: "▢", read: "crm:products:read" }
  ] },
  { section: "Database", items: [
    { key: "companies", label: "Companies", icon: "▣", read: "crm:companies:read" },
    { key: "contacts", label: "Contacts", icon: "◉", read: "crm:contacts:read" }
  ] },
  { section: "Service & tools", items: [
    { key: "tickets", label: "Helpdesk", icon: "⚑", read: "crm:tickets:read" },
    { key: "forms", label: "Forms", icon: "≡", read: "crm:forms:read" },
    { key: "goals", label: "Goals", icon: "◎", read: "crm:goals:read" }
  ] },
  { section: "Workspace", items: [
    { key: "team", label: "Team", icon: "◐", read: "crm:members:read" },
    { key: "control", label: "Control panel", icon: "⚙", read: "crm:settings:read" },
    { key: "settings", label: "My settings", icon: "◦" }
  ] }
];

export default function App() {
  const [session, setSession] = useState<Session | null>(() => loadSession());
  const [page, setPage] = useState<PageKey>("dashboard");

  if (!session) return <Login onLogin={setSession} />;

  const can = (perm?: string) => !perm || session.permissions.includes(perm);
  const logout = () => {
    saveSession(null);
    setSession(null);
  };

  let content: ReactNode;
  switch (page) {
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
    case "team": content = <Team session={session} />; break;
    case "settings": content = <Settings session={session} />; break;
  }

  return (
    <div className="app">
      <aside className="sidebar">
        <div className="brand">
          <div className="brand-mark">AY</div>
          <div>
            <strong>AyanLab CRM</strong>
            <span className="muted small">US market</span>
          </div>
        </div>
        {NAV.map((group) => {
          const items = group.items.filter((i) => can(i.read));
          if (items.length === 0) return null;
          return (
            <nav key={group.section}>
              <span className="nav-section">{group.section}</span>
              {items.map((item) => (
                <button key={item.key} className={`nav-item${page === item.key ? " active" : ""}`} onClick={() => setPage(item.key)}>
                  <span className="nav-icon">{item.icon}</span>
                  {item.label}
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
          <button className="icon-btn" onClick={logout} title="Sign out">⎋</button>
        </div>
      </aside>
      <main className="content">{content}</main>
    </div>
  );
}
