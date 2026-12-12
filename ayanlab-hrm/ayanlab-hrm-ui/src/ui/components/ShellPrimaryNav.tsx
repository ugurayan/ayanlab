import type { ReactNode } from "react";
import { NavLink } from "react-router-dom";
import { Briefcase, CalendarClock, ClipboardCheck, Inbox, LayoutDashboard, ShieldCheck, UserCircle, Building2 } from "lucide-react";
import { cn } from "../../lib/cn";
import { SHELL_PRIMARY_NAV, type HrmShell } from "../../security/shell";
import { useAuth } from "../../state/auth";
import { useTranslations } from "../../state/i18n";
import { TEXTS } from "../layout/i18n";

const ICONS: Record<string, ReactNode> = {
  "/app/shifts": <CalendarClock size={14} />,
  "/app/jobs": <Briefcase size={14} />,
  "/app/applications": <ClipboardCheck size={14} />,
  "/app/inbox": <Inbox size={14} />,
  "/app/profile": <UserCircle size={14} />,
  "/app/dashboard": <LayoutDashboard size={14} />,
  "/app/verification": <ShieldCheck size={14} />,
  "/app/orgs": <Building2 size={14} />,
  "/app/audit/system": <ShieldCheck size={14} />,
  "/app/support": <Inbox size={14} />,
};

/**
 * Compact primary destinations for the active shell (mirrors mobile bottom tabs).
 * Still filtered by permissions via `has`.
 */
export function ShellPrimaryNav({ shell }: { shell: HrmShell }) {
  const { has } = useAuth();
  const copy = useTranslations(TEXTS);
  const routes = SHELL_PRIMARY_NAV[shell] ?? [];

  const labelFor = (to: string): string => {
    switch (to) {
      case "/app/shifts":
        return copy.nav.shifts;
      case "/app/jobs":
        return copy.nav.jobs;
      case "/app/applications":
        return copy.nav.applications;
      case "/app/inbox":
        return copy.nav.inbox;
      case "/app/profile":
        return copy.nav.profile;
      case "/app/dashboard":
        return copy.nav.dashboard;
      case "/app/verification":
        return copy.nav.reviews;
      case "/app/orgs":
        return copy.nav.orgs;
      case "/app/audit/system":
        return copy.nav.audit;
      case "/app/support":
        return copy.nav.support;
      default:
        return to.replace("/app/", "");
    }
  };

  const visible = routes.filter((to) => {
    if (to.includes("audit") || to.includes("verification")) return has("hrm:audits:read") || has("hrm:*:*");
    if (to.includes("orgs")) return has("hrm:organizations:read") || has("hrm:*:*");
    if (to.includes("jobs") || to.includes("shifts") || to.includes("applications")) {
      return has("hrm:jobs:read") || has("hrm:shifts:read") || has("hrm:applications:read") || has("hrm:*:*");
    }
    return true;
  });

  if (visible.length === 0) return null;

  return (
    <div className="mb-3 flex flex-wrap gap-1.5 rounded-xl border border-slate-200 bg-canvas p-1.5">
      {visible.map((to) => (
        <NavLink
          key={to}
          to={to}
          className={({ isActive }) =>
            cn(
              "inline-flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-xs font-semibold transition-colors",
              isActive ? "bg-action text-white" : "text-slate-600 hover:bg-slate-50"
            )
          }
        >
          {ICONS[to] ?? null}
          {labelFor(to)}
        </NavLink>
      ))}
    </div>
  );
}
