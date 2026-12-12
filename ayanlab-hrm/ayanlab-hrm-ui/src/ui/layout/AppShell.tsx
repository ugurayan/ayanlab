import React, { useState } from "react";
import { Outlet, NavLink, useLocation, useNavigate } from "react-router-dom";
import {
  Building2,
  CalendarClock,
  ClipboardList,
  FileCheck2,
  LayoutDashboard,
  LogOut,
  MapPin,
  Receipt,
  ShieldCheck,
  CheckCircle2,
  Menu,
  X,
  LayoutPanelLeft,
  Calendar,
  Mail,
  Briefcase,
  Users,
  Star,
  Globe2,
  Type,
  Maximize2,
  SunMedium,
  Search,
  Bookmark,
  Bell,
  Settings,
  Tag,
  UserCircle,
  ChevronDown,
  ChevronRight,
  ChevronLeft,
  HelpCircle,
  Lightbulb,
  Moon,
  Monitor
} from "lucide-react";
import { cn } from "../../lib/cn";
import { useAuth } from "../../state/auth";
import { useTheme } from "../../state/theme";
import { Language, useLanguage, useTranslations } from "../../state/i18n";
import { NAV_GROUP_TEXTS } from "./i18n/navGroups";
import { APP_LANGUAGE_CODES, localeOptionLabel } from "../../i18n/localeCatalog";
import { Button } from "../components/Button";
import { TEXTS } from "./i18n";
import { P } from "../../security/permissions";
import { routeVisibleInShell, SHELL_LABEL, useActiveShell, type HrmShell } from "../../security/shell";
import { InfoDrawerProvider, useInfoDrawer } from "../../state/infoDrawer";
import { ShellPrimaryNav } from "../components/ShellPrimaryNav";

// Collapsible Group Definition for Buildium Flow
interface NavGroup {
  label: string;
  icon: React.ReactNode;
  items: Array<{
    to: string;
    labelKey: keyof typeof TEXTS.en.nav;
    icon: React.ReactNode;
    perm: string[];
  }>;
}

function AppShellContent() {
  const { user, logout, has } = useAuth();
  const { shell, available, setShell, constrained } = useActiveShell();
  const { isExpanded, setIsExpanded, title, content, quickTips } = useInfoDrawer();
  const navigate = useNavigate();
  const location = useLocation();
  const [isNavOpen, setIsNavOpen] = useState(false);
  const { language, setLanguage } = useLanguage();
  const copy = useTranslations(TEXTS);
  const navGroupCopy = useTranslations(NAV_GROUP_TEXTS);
  const { mode: themeMode, resolved: resolvedTheme, cycleMode: cycleTheme } = useTheme();

  const [isSearchOpen, setIsSearchOpen] = useState(false);
  const [isNotificationsOpen, setIsNotificationsOpen] = useState(false);
  const [profileNotifications, setProfileNotifications] = useState<
    { id: string; kind: string; title: string; body?: string; createdAt?: string }[]
  >([]);
  const [isProfileSwitcherOpen, setIsProfileSwitcherOpen] = useState(false);
  const [isProfileChangeOpen, setIsProfileChangeOpen] = useState(false);
  const [textScale, setTextScale] = useState<"sm" | "md" | "lg" >("md");

  // Local state for expanded collapsible nav groups in sidebar
  const [expandedGroups, setExpandedGroups] = useState<Record<string, boolean>>({
    staffing: true,
    locations: false,
    finance: false,
    system: false
  });

  const toggleGroup = (groupKey: string) => {
    setExpandedGroups(prev => ({ ...prev, [groupKey]: !prev[groupKey] }));
  };

  // Close overlays on outside click
  React.useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      const target = e.target as HTMLElement;
      if (!target.closest('[data-notifications-panel]') && !target.closest('[data-notifications-button]')) {
        setIsNotificationsOpen(false);
      }
      if (!target.closest('[data-profile-change-panel]') && !target.closest('[data-profile-change-button]')) {
        setIsProfileChangeOpen(false);
      }
    };

    if (isNotificationsOpen || isProfileChangeOpen) {
      document.addEventListener("mousedown", handleClickOutside);
      return () => document.removeEventListener("mousedown", handleClickOutside);
    }
  }, [isNotificationsOpen, isProfileChangeOpen]);

  React.useEffect(() => {
    if (!isNotificationsOpen) return;
    let cancelled = false;
    void import("../../api/client")
      .then(({ http }) => http.get("/profile-notifications"))
      .then((res) => {
        if (cancelled) return;
        const rows = res.data?.data ?? res.data ?? [];
        setProfileNotifications(Array.isArray(rows) ? rows : []);
      })
      .catch(() => {
        if (!cancelled) setProfileNotifications([]);
      });
    return () => {
      cancelled = true;
    };
  }, [isNotificationsOpen]);

  React.useEffect(() => {
    try {
      const stored = window.localStorage.getItem("app-text-scale");
      if (stored === "sm" || stored === "md" || stored === "lg") {
        setTextScale(stored);
      }
    } catch {
      // ignore
    }
  }, []);

  React.useEffect(() => {
    try {
      window.localStorage.setItem("app-text-scale", textScale);
    } catch {
      // ignore
    }
  }, [textScale]);

  const isProfileApproved = user?.profileApproved === true;

  // Dynamic visible filter helper — unapproved: settings + profile only
  const isItemVisible = (item: { to: string; perm: string[] }) => {
    if (item.to === "/app/settings" || item.to === "/app/profile") return true;
    if (!isProfileApproved) return false;
    if (constrained && !routeVisibleInShell(item.to, shell)) return false;
    return item.perm.some((p) => has(p));
  };

  // Buildium-Style Grouped Nav Structure
  const navGroups: Record<string, NavGroup> = {
    staffing: {
      label: navGroupCopy.staffing,
      icon: <Users size={16} />,
      items: [
        { to: "/app/workers", labelKey: "workers", icon: <FileCheck2 size={16} />, perm: [P.workersRead] },
        { to: "/app/workers/favorites", labelKey: "favorites", icon: <Star size={16} />, perm: [P.workersRead] },
        { to: "/app/jobs", labelKey: "jobs", icon: <Briefcase size={16} />, perm: [P.jobsRead] },
        { to: "/app/applications", labelKey: "applications", icon: <ClipboardList size={16} />, perm: [P.applicationsRead] },
        { to: "/app/job-roles", labelKey: "jobRoles", icon: <Briefcase size={16} />, perm: [P.jobRolesRead] },
        { to: "/app/skills", labelKey: "skills", icon: <Star size={16} />, perm: [P.skillsRead] },
        { to: "/app/certificates", labelKey: "certificates", icon: <FileCheck2 size={16} />, perm: [P.certificatesRead] }
      ]
    },
    locations: {
      label: navGroupCopy.locations,
      icon: <MapPin size={16} />,
      items: [
        { to: "/app/orgs", labelKey: "orgs", icon: <Building2 size={16} />, perm: [P.orgsRead] },
        { to: "/app/legal-entities", labelKey: "legalEntities", icon: <Building2 size={16} />, perm: [P.legalEntitiesRead] },
        { to: "/app/brands", labelKey: "brands", icon: <Tag size={16} />, perm: [P.brandsRead] },
        { to: "/app/locations", labelKey: "locations", icon: <MapPin size={16} />, perm: [P.locationsRead] },
        { to: "/app/shifts", labelKey: "shifts", icon: <CalendarClock size={16} />, perm: [P.shiftsRead] },
        { to: "/app/shifts/ops", labelKey: "shiftOps", icon: <CalendarClock size={16} />, perm: [P.shiftsRead] },
        { to: "/app/documents", labelKey: "documents", icon: <FileCheck2 size={16} />, perm: [P.documentsRead] },
        { to: "/app/document-types", labelKey: "documentTypes", icon: <FileCheck2 size={16} />, perm: [P.documentTypesRead] }
      ]
    },
    finance: {
      label: navGroupCopy.finance,
      icon: <Receipt size={16} />,
      items: [
        { to: "/app/finance", labelKey: "finance", icon: <Receipt size={16} />, perm: [P.financeRead] },
        { to: "/app/transactions", labelKey: "transactions", icon: <Receipt size={16} />, perm: [P.transactionsRead] }
      ]
    },
    system: {
      label: navGroupCopy.system,
      icon: <Settings size={16} />,
      items: [
        { to: "/app/verification", labelKey: "verification", icon: <CheckCircle2 size={16} />, perm: [P.verificationRead] },
        { to: "/app/reviews", labelKey: "reviews", icon: <ClipboardList size={16} />, perm: [P.auditRead, P.verificationRead] },
        { to: "/app/admin/employer-verification", labelKey: "employerVerification", icon: <CheckCircle2 size={16} />, perm: [P.verificationRead] },
        { to: "/app/admin/config", labelKey: "adminConfig", icon: <Settings size={16} />, perm: [P.settingsRead] },
        { to: "/app/audit/user", labelKey: "userAudit", icon: <ShieldCheck size={16} />, perm: [P.auditRead] },
        { to: "/app/audit/system", labelKey: "systemAudit", icon: <ShieldCheck size={16} />, perm: [P.auditRead] },
        { to: "/app/settings", labelKey: "settings", icon: <Settings size={16} />, perm: [P.settingsRead] },
        { to: "/app/profile", labelKey: "profile", icon: <Users size={16} />, perm: [P.profileRead] }
      ]
    }
  };

  const switchShell = (next: HrmShell) => {
    setShell(next);
    setIsProfileChangeOpen(false);
    setIsProfileSwitcherOpen(false);
    if (!routeVisibleInShell(location.pathname, next)) {
      navigate("/app/profile");
    }
  };

  const isOrgOrAdmin =
    user?.roles.includes("4a3207bf-cc00-46db-8db7-42e8d9568b8b") ||
    user?.roles.includes("a0fdb0b8-a079-4315-ae21-31e68cd80778") ||
    user?.roles.includes("4b029d24-e658-4a65-8d76-ddbc2627a05c");

  return (
    <div className={cn(
      "h-screen grid grid-cols-1 pt-[56px] md:pt-0 overflow-hidden transition-all duration-300",
      isExpanded ? "md:grid-cols-[260px_1fr_320px]" : "md:grid-cols-[260px_1fr_0px]"
    )}>
      {/* Mobile top bar */}
      <header className="fixed top-0 left-0 right-0 z-30 flex items-center justify-between px-4 py-3 border-b border-line md:hidden bg-canvas">
        <div>
          <div className="text-sm font-semibold text-slate-900">{copy.portalName}</div>
          <div className="text-xs text-slate-500">{copy.portalSubtitle}</div>
        </div>
        <button
          type="button"
          className="inline-flex items-center justify-center rounded-full p-2 text-slate-700 hover:bg-slate-100"
          onClick={() => setIsNavOpen(true)}
        >
          <Menu size={20} />
        </button>
      </header>

      {/* Sidebar - Buildium Grouped Sidebar Layout */}
      <aside className="hidden h-full flex-col overflow-hidden border-r border-line bg-canvas p-4 md:flex">
        <div className="flex-shrink-0 flex items-center gap-3 px-2 pb-4 mb-3 border-b border-line">
          <div className="grid h-9 w-9 flex-shrink-0 place-items-center rounded-xl bg-action text-white shadow-sm">
            <Building2 size={18} />
          </div>
          <div className="min-w-0">
            <div className="text-sm font-bold tracking-tight text-ink leading-tight">Staffing Portal</div>
            <div className="text-xs text-ink-muted leading-tight mt-0.5">Employer / admin console</div>
          </div>
        </div>

        <nav className="flex flex-col gap-1 flex-1 min-h-0 overflow-y-auto">
          {/* Dashboard Direct NavLink */}
          <NavLink
            to="/app/dashboard"
            className={({ isActive }) =>
              cn("nav-item flex items-center gap-2 px-3 py-2 rounded-xl text-sm transition-all",
                isActive ? "nav-item-active" : "nav-item-idle"
              )
            }
          >
            <LayoutDashboard size={18} />
            <span>{copy.nav.dashboard}</span>
          </NavLink>

          {/* Grouped Modules */}
          {Object.entries(navGroups).map(([groupKey, group]) => {
            // Check if group has any visible child
            const visibleItems = group.items.filter(isItemVisible);
            if (visibleItems.length === 0) return null;

            const isExpandedGroup = expandedGroups[groupKey];

            return (
              <div key={groupKey} className="mt-2">
                <button
                  type="button"
                  onClick={() => toggleGroup(groupKey)}
                  className="w-full flex items-center justify-between px-3 py-2 text-xs font-bold uppercase tracking-wider text-ink-muted hover:text-ink transition-colors"
                >
                  <div className="flex items-center gap-2">
                    {group.icon}
                    <span>{group.label}</span>
                  </div>
                  <ChevronDown size={14} className={cn("transition-transform duration-200", isExpandedGroup ? "rotate-0" : "-rotate-90")} />
                </button>

                {isExpandedGroup && (
                  <div className="pl-2 mt-1 flex flex-col gap-0.5 border-l border-line ml-4">
                    {visibleItems.map((item) => (
                      <NavLink
                        key={item.to}
                        to={item.to}
                        className={({ isActive }) =>
                          cn("nav-item flex items-center gap-2 px-3 py-1.5 rounded-lg text-[13px] transition-all",
                            isActive ? "nav-item-active" : "nav-item-idle"
                          )
                        }
                      >
                        {item.icon}
                        <span>{copy.nav[item.labelKey]}</span>
                      </NavLink>
                    ))}
                  </div>
                )}
              </div>
            );
          })}
        </nav>

        {/* User Card */}
        <div className="mt-auto pt-4 border-t border-line">
          <div className="rounded-xl bg-slate-50 border border-line p-3">
            <div className="text-sm font-semibold text-ink">{user?.displayName}</div>
            <div className="text-xs text-ink-muted truncate">{user?.email}</div>
            <div className="mt-3 flex gap-2">
              <Button
                variant="secondary"
                className="w-full text-xs py-1.5"
                onClick={() => {
                  logout();
                  navigate("/login");
                }}
              >
                <LogOut size={14} /> {copy.profile.logout}
              </Button>
            </div>
          </div>
        </div>
      </aside>

      {/* Mobile Drawer */}
      {isNavOpen && (
        <div className="fixed inset-0 z-40 flex md:hidden">
          <div className="fixed inset-0 bg-black/30" onClick={() => setIsNavOpen(false)} />
          <div className="relative z-50 w-72 max-w-full bg-canvas border-r border-line p-4 flex flex-col">
            <div className="flex items-center justify-between mb-4 border-b pb-3">
              <div>
                <div className="text-sm font-bold text-slate-900">{copy.portalName}</div>
                <div className="text-xs text-slate-500">{copy.portalSubtitle}</div>
              </div>
              <button
                type="button"
                className="inline-flex items-center justify-center rounded-full p-2 text-slate-700 hover:bg-slate-100"
                onClick={() => setIsNavOpen(false)}
              >
                <X size={18} />
              </button>
            </div>

            <nav className="flex flex-col gap-1 overflow-y-auto flex-1">
              <NavLink
                to="/app/dashboard"
                className="nav-item flex items-center gap-2 px-3 py-2 rounded-xl text-sm"
                onClick={() => setIsNavOpen(false)}
              >
                <LayoutDashboard size={18} />
                <span>{copy.nav.dashboard}</span>
              </NavLink>

              {Object.entries(navGroups).map(([groupKey, group]) => {
                const visibleItems = group.items.filter(isItemVisible);
                if (visibleItems.length === 0) return null;

                return (
                  <div key={groupKey} className="mt-3">
                    <div className="px-3 text-xs font-bold uppercase tracking-wider text-slate-400 mb-1">
                      {group.label}
                    </div>
                    <div className="flex flex-col gap-1 pl-2">
                      {visibleItems.map((item) => (
                        <NavLink
                          key={item.to}
                          to={item.to}
                          className="nav-item flex items-center gap-2 px-3 py-1.5 rounded-lg text-sm"
                          onClick={() => setIsNavOpen(false)}
                        >
                          {item.icon}
                          <span>{copy.nav[item.labelKey]}</span>
                        </NavLink>
                      ))}
                    </div>
                  </div>
                );
              })}
            </nav>

            <div className="mt-auto pt-4 border-t">
              <div className="rounded-xl bg-slate-50 p-3">
                <div className="text-sm font-semibold">{user?.displayName}</div>
                <div className="text-xs text-slate-500 truncate">{user?.email}</div>
                <Button
                  variant="secondary"
                  className="w-full mt-3 text-xs"
                  onClick={() => {
                    logout();
                    navigate("/login");
                  }}
                >
                  <LogOut size={14} /> {copy.profile.logout}
                </Button>
              </div>
            </div>
          </div>
        </div>
      )}

      {/* Main & Right Side Workspace */}
      <main className="flex h-full min-h-0 flex-col bg-surface p-4 md:p-6 overflow-hidden">
        {/* Top Control Header Panel */}
        <div className="mb-4 flex flex-shrink-0 items-center justify-between rounded-2xl border border-line bg-canvas/90 px-3 py-2 text-sm text-ink-muted shadow-card backdrop-blur supports-[backdrop-filter]:bg-canvas/80">
          <div className="flex items-center gap-3">
            <button className="flex h-8 w-8 items-center justify-center rounded-xl border border-slate-300 bg-canvas">
              <LayoutPanelLeft size={16} />
            </button>
            <div className="h-5 w-px bg-slate-200" />
            <button className="hover:text-brand" onClick={() => navigate("/app/shifts")}>
              <Calendar size={16} />
            </button>
            <button className="hover:text-brand" onClick={() => navigate("/app/inbox")}>
              <Mail size={16} />
            </button>
            {isOrgOrAdmin && (
              <button className="hover:text-brand" onClick={() => navigate("/app/workers")}>
                <Users size={16} />
              </button>
            )}
            <button className="hover:text-brand">
              <Star size={16} />
            </button>
          </div>

          <div className="flex items-center gap-3">
            <div className="flex items-center gap-1">
              <Globe2 size={14} className="text-slate-500" />
              <select
                value={language}
                onChange={(e) => setLanguage(e.target.value as Language)}
                className="bg-transparent text-xs font-medium text-slate-700 outline-none border-none focus:ring-0 max-w-[9rem]"
              >
                {APP_LANGUAGE_CODES.map((code) => (
                  <option key={code} value={code}>
                    {localeOptionLabel(code, language)}
                  </option>
                ))}
              </select>
            </div>

            <button
              className="hover:text-brand"
              onClick={() => setTextScale((p) => p === "sm" ? "md" : p === "md" ? "lg" : "sm")}
            >
              <Type size={16} />
            </button>
            <button
              className="hover:text-brand"
              onClick={() => {
                const el = document.documentElement;
                if (!document.fullscreenElement) el.requestFullscreen?.();
                else document.exitFullscreen?.();
              }}
            >
              <Maximize2 size={16} />
            </button>
            <button
              type="button"
              className="hover:text-brand"
              onClick={cycleTheme}
              title={`Theme: ${themeMode} (${resolvedTheme})`}
              aria-label={`Theme: ${themeMode}`}
            >
              {themeMode === "dark" ? <Moon size={16} /> : themeMode === "light" ? <SunMedium size={16} /> : <Monitor size={16} />}
            </button>
            <button className="hover:text-brand" onClick={() => setIsSearchOpen((v) => !v)}>
              <Search size={16} />
            </button>
            <button className="hover:text-brand" onClick={() => setIsProfileSwitcherOpen((v) => !v)}>
              <Bookmark size={16} />
            </button>

            {/* Context Info Drawer Toggle */}
            <button
              className={cn("p-1.5 rounded-lg hover:bg-slate-100 transition-colors flex items-center gap-1 text-xs font-semibold",
                isExpanded ? "text-brand bg-brand-soft" : "text-slate-600"
              )}
              onClick={() => setIsExpanded(!isExpanded)}
              title="Toggle Info Panel"
            >
              <HelpCircle size={16} />
              <span className="hidden lg:inline">{isExpanded ? "Hide Guide" : "Show Guide"}</span>
            </button>

            <div className="relative">
              <button
                data-notifications-button
                className="relative hover:text-brand"
                onClick={() => setIsNotificationsOpen((v) => !v)}
              >
                <Bell size={16} />
                {profileNotifications.length > 0 && (
                  <span className="absolute -right-0.5 -top-0.5 h-2 w-2 rounded-full bg-brand" />
                )}
              </button>
              {isNotificationsOpen && (
                <div
                  data-notifications-panel
                  className="absolute right-0 top-full mt-2 w-80 max-h-96 overflow-auto rounded-2xl border border-line bg-canvas p-2 shadow-panel z-50 animate-pop-in"
                >
                  <div className="px-3 py-2 text-xs font-semibold text-slate-500">Notifications</div>
                  {profileNotifications.length === 0 ? (
                    <div className="px-3 py-6 text-sm text-slate-500 text-center">No notifications yet</div>
                  ) : (
                    profileNotifications.map((n) => (
                      <div key={n.id} className="rounded-xl px-3 py-2 hover:bg-slate-50 border-b border-slate-50 last:border-0">
                        <div className="text-sm font-semibold text-slate-900">{n.title}</div>
                        {n.body && <div className="text-xs text-slate-600 mt-0.5">{n.body}</div>}
                        <div className="text-[10px] text-slate-400 mt-1 uppercase tracking-wide">{n.kind}</div>
                      </div>
                    ))
                  )}
                </div>
              )}
            </div>

            {/* Profile Change Button */}
            <div className="relative">
              <button
                data-profile-change-button
                className="flex items-center gap-2 rounded-xl border border-line bg-canvas px-3 py-1.5 text-sm font-medium text-slate-700 hover:bg-slate-50 shadow-sm"
                onClick={() => setIsProfileChangeOpen((v) => !v)}
              >
                <UserCircle size={16} />
                <span className="hidden md:inline">{user?.displayName || "Profile"}</span>
                <ChevronDown size={14} className={cn("transition-transform", isProfileChangeOpen && "rotate-180")} />
              </button>

              {isProfileChangeOpen && (
                <div
                  data-profile-change-panel
                  className="absolute right-0 top-full mt-2 w-64 rounded-2xl border border-line bg-canvas p-2 shadow-panel z-50 animate-pop-in"
                >
                  <div className="space-y-1">
                    {(["worker", "employer", "admin", "user"] as HrmShell[])
                      .filter((item) => available.includes(item))
                      .map((item) => (
                        <button
                          key={item}
                          className={cn(
                            "w-full rounded-xl px-3 py-2 text-left text-sm hover:bg-slate-50 flex items-center gap-2",
                            shell === item && "bg-slate-50 font-semibold"
                          )}
                          onClick={() => switchShell(item)}
                        >
                          {item === "worker" ? (
                            <Users size={16} />
                          ) : item === "employer" ? (
                            <Building2 size={16} />
                          ) : item === "admin" ? (
                            <ShieldCheck size={16} />
                          ) : (
                            <UserCircle size={16} />
                          )}
                          <span>{SHELL_LABEL[item]}</span>
                        </button>
                      ))}
                    <div className="border-t border-line my-1"></div>
                    <button
                      className="w-full rounded-xl px-3 py-2 text-left text-sm hover:bg-slate-50 flex items-center gap-2 text-red-600"
                      onClick={() => {
                        logout();
                        navigate("/login");
                        setIsProfileChangeOpen(false);
                      }}
                    >
                      <LogOut size={16} />
                      <span>{copy.profile.logout}</span>
                    </button>
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>

        {/* Search Panel */}
        {isSearchOpen && (
          <div className="mb-4 rounded-2xl border border-line bg-canvas p-3 text-sm shadow-sm">
            <div className="text-xs font-semibold text-slate-500 mb-2">Quick Search</div>
            {/* simple search */}
          </div>
        )}

        {/* Workspace Area */}
        <div className={cn(
          "w-full flex-1 min-h-0 overflow-y-auto",
          textScale === "sm" && "text-[13px]",
          textScale === "md" && "text-[14px]",
          textScale === "lg" && "text-[15px]"
        )}>
          <ShellPrimaryNav shell={shell} />
          <div key={location.pathname} className="page-enter">
            <Outlet />
          </div>
        </div>
      </main>

      {/* Collapsible Sliding Contextual Info Panel (Right Side Drawer) */}
      <aside className={cn(
        "hidden md:flex h-full flex-col border-l border-line bg-canvas p-5 overflow-hidden transition-all duration-300",
        isExpanded ? "w-[320px] opacity-100" : "w-0 opacity-0 pointer-events-none p-0 border-l-0"
      )}>
        <div className="flex items-center justify-between pb-4 border-b border-line mb-4 flex-shrink-0">
          <div className="flex items-center gap-2 text-brand font-bold text-sm">
            <HelpCircle size={18} />
            <span>Screen Guide</span>
          </div>
          <button
            onClick={() => setIsExpanded(false)}
            className="p-1 rounded-full hover:bg-slate-100 text-slate-400 hover:text-slate-600 transition-colors"
          >
            <ChevronRight size={18} />
          </button>
        </div>

        {/* Guidance Content (Dynamic markdown text wrapper) */}
        <div className="flex-1 overflow-y-auto pr-1">
          <h2 className="text-base font-bold text-ink mb-3">{title}</h2>
          <div className="text-xs text-ink-muted leading-relaxed space-y-3" style={{ whiteSpace: "pre-line" }}>
            {content}
          </div>

          {/* Dynamic Quick Tips Accordion Card */}
          {quickTips && quickTips.length > 0 && (
            <div className="mt-6 rounded-xl bg-amber-50/50 border border-amber-100 p-4">
              <h4 className="text-xs font-bold text-amber-800 flex items-center gap-1.5 mb-2">
                <Lightbulb size={14} className="text-amber-600" />
                <span>Quick Tips</span>
              </h4>
              <ul className="space-y-1.5">
                {quickTips.map((tip, index) => (
                  <li key={index} className="text-[11px] text-amber-700 leading-normal list-disc pl-1 ml-3">
                    {tip}
                  </li>
                ))}
              </ul>
            </div>
          )}
        </div>
      </aside>
    </div>
  );
}

// AppShell wraps Content with the Context Provider
export function AppShell() {
  return (
    <InfoDrawerProvider>
      <AppShellContent />
    </InfoDrawerProvider>
  );
}
