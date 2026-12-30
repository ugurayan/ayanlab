import { useEffect, useRef, useState } from 'react';
import { createPortal } from 'react-dom';
import { CustomerDrawer } from './CustomerDrawer';
import { formatTaxId } from './money';
import { api, ApiError, Business, Customer, Invoice, Product, StateRow, TaxEstimate } from './api';
import { can, getSession, logout, Session, SESSION_EXPIRED_EVENT } from './auth';
import { AuthPages } from './AuthPages';
import { ProfilePage, ProfileGate } from './Profile';
import { OnboardingWizard } from './OnboardingWizard';
import { MeInfo, sessionApi } from './platform';
import { useT } from './i18n/locale';
import { INTL_TAG } from './i18n/localeCatalog';
import { LanguageSelect } from './i18n/LanguageSelect';
import { Icon, IconName } from './Icon';
import { CashPage } from './CashPage';
import { TemplatesPage } from './TemplatesPage';
import { QuotesPage } from './QuotesPage';
import { SalesReportPage, CollectionsReportPage, IncomeExpenseReportPage } from './ReportsPages';
import { StockPage, StockScreen } from './Stock';
import { SuppliersPage, EmployeesPage, ExpensesPage, ChecksPage } from './FinancePages';
import { ExpenseReportPage, PaymentReportPage, CashBankReportPage, CashFlowPage } from './FinanceReports';
import { StockCountPage } from './StockCount';

type Tab = 'dashboard' | 'invoices' | 'quotes' | 'customers' | 'cash' | 'templates' | 'sales-report' | 'collections-report' | 'income-report' | 'reports' | 'settings'
  | 'expenses' | 'suppliers' | 'employees' | 'expense-report' | 'payment-report' | 'checks' | 'cash-bank-report' | 'cash-flow' | 'stock-count' | 'profile' | StockPage;

const STOCK_TABS: StockPage[] = [
  'products', 'warehouses', 'transfers', 'transfer-approvals', 'deliveries-out', 'deliveries-in', 'delivery-approvals', 'price-lists', 'movements', 'stock-report',
];
const TAB_ICON: Record<Tab, IconName> = {
  dashboard: 'dashboard',
  invoices: 'invoices',
  quotes: 'tag',
  customers: 'customers',
  cash: 'cash',
  templates: 'layout',
  'sales-report': 'reports',
  'collections-report': 'wave',
  'income-report': 'pie',
  reports: 'percent',
  settings: 'settings',
  products: 'products',
  warehouses: 'warehouse',
  transfers: 'transfer',
  'transfer-approvals': 'shield',
  'deliveries-out': 'truck',
  'deliveries-in': 'package',
  'delivery-approvals': 'shield',
  'price-lists': 'tag',
  movements: 'history',
  'stock-report': 'stock',
  'stock-count': 'clipboard',
  expenses: 'receipt',
  suppliers: 'store',
  employees: 'badge',
  'expense-report': 'pie',
  'payment-report': 'cash',
  checks: 'check',
  'cash-bank-report': 'bank',
  'cash-flow': 'wave',
  profile: 'badge',
};
const TAB_LABEL: Record<Tab, string> = {
  profile: 'profile.nav',
  dashboard: 'nav.dashboard',
  invoices: 'nav.invoices',
  customers: 'nav.customers',
  quotes: 'nav.quotes',
  cash: 'nav.cash',
  templates: 'nav.templates',
  'sales-report': 'nav.sales_report',
  'collections-report': 'nav.collections_report',
  'income-report': 'nav.income_report',
  reports: 'nav.reports',
  settings: 'nav.settings',
  products: 'nav.products',
  warehouses: 'nav.warehouses',
  transfers: 'nav.transfers',
  'transfer-approvals': 'nav.transfer_approvals',
  'delivery-approvals': 'nav.delivery_approvals',
  'deliveries-out': 'nav.deliveries_out',
  'deliveries-in': 'nav.deliveries_in',
  'price-lists': 'nav.price_lists',
  movements: 'nav.movements',
  'stock-report': 'nav.stock_report',
  'stock-count': 'nav.stock_count',
  expenses: 'nav.expenses',
  suppliers: 'nav.suppliers',
  employees: 'nav.employees',
  'expense-report': 'nav.expense_report',
  'payment-report': 'nav.payment_report',
  checks: 'nav.checks',
  'cash-bank-report': 'nav.cash_bank_report',
  'cash-flow': 'nav.cash_flow',
};
/** Her sekmenin gerektirdiği platform izni (authz/accounting.json ile aynı kaynak:işlem adları). */
const TAB_PERMISSION: Record<Tab, string> = {
  dashboard: 'accounting:dashboard:read',
  invoices: 'accounting:invoices:read',
  quotes: 'accounting:quotes:read',
  customers: 'accounting:customers:read',
  cash: 'accounting:cash_accounts:read',
  templates: 'accounting:document_templates:read',
  'sales-report': 'accounting:reports:read',
  'collections-report': 'accounting:reports:read',
  'income-report': 'accounting:reports:read',
  reports: 'accounting:reports:read',
  settings: 'accounting:business:read',
  products: 'accounting:products:read',
  warehouses: 'accounting:stock:read',
  transfers: 'accounting:stock:read',
  'transfer-approvals': 'accounting:stock_transfers:approve',
  'delivery-approvals': 'accounting:stock_deliveries:approve',
  'deliveries-out': 'accounting:stock:read',
  'deliveries-in': 'accounting:stock:read',
  'price-lists': 'accounting:stock:read',
  movements: 'accounting:stock:read',
  'stock-report': 'accounting:stock:read',
  'stock-count': 'accounting:stock_counts:read',
  expenses: 'accounting:expenses:read',
  suppliers: 'accounting:suppliers:read',
  employees: 'accounting:employees:read',
  'expense-report': 'accounting:reports:read',
  'payment-report': 'accounting:reports:read',
  checks: 'accounting:checks:read',
  'cash-bank-report': 'accounting:reports:read',
  'cash-flow': 'accounting:reports:read',
  profile: '',
};
/** Sol menü: açılır-kapanır gruplar. Tek öğeli kayıtlar (label yok) düz listelenir. */
const NAV_SECTIONS: { key: string; label?: string; icon?: IconName; tabs: Tab[] }[] = [
  { key: 'dashboard', tabs: ['dashboard'] },
  { key: 'sales', label: 'nav.group_sales', icon: 'sales',
    tabs: ['invoices', 'quotes', 'customers', 'templates', 'sales-report', 'collections-report', 'income-report'] },
  { key: 'expenses', label: 'nav.group_expenses', icon: 'receipt',
    tabs: ['expenses', 'suppliers', 'employees', 'expense-report', 'payment-report', 'reports'] },
  { key: 'cash', label: 'nav.group_cash', icon: 'cash', tabs: ['cash', 'checks', 'cash-bank-report', 'cash-flow'] },
  { key: 'stock', label: 'nav.stock_group', icon: 'stock', tabs: [...STOCK_TABS, 'stock-count'] },
  { key: 'settings', tabs: ['settings'] },
];

/** Sol üstte yol bilgisi: Home › grup › sayfa. */
function Breadcrumb({ tab, sections }: { tab: Tab; sections: { key: string; label?: string; tabs: Tab[] }[] }) {
  const { t } = useT();
  const group = sections.find((sec) => sec.label && sec.tabs.includes(tab));
  const items: string[] = [t('breadcrumb.home')];
  if (group?.label) items.push(t(group.label));
  items.push(t(TAB_LABEL[tab]));
  return (
    <nav className="breadcrumb" aria-label={t('breadcrumb.label')}>
      {items.map((label, i) => (
        <span key={`${label}-${i}`} className="crumb">
          {i > 0 && <span className="crumb-sep" aria-hidden="true">›</span>}
          <span className={i === items.length - 1 ? 'crumb-current' : undefined}
            aria-current={i === items.length - 1 ? 'page' : undefined}>{label}</span>
        </span>
      ))}
    </nav>
  );
}

const THEME_KEY = 'ayanlab.accounting.theme';

/** Açık / koyu tema anahtarı (güneş / ay, segmentli). */
function ThemeToggle() {
  const { t } = useT();
  const [theme, setTheme] = useState<'light' | 'dark'>(() =>
    localStorage.getItem(THEME_KEY) === 'dark' ? 'dark' : 'light');
  useEffect(() => {
    document.documentElement.dataset.theme = theme;
    localStorage.setItem(THEME_KEY, theme);
  }, [theme]);
  return (
    <div className="theme-switch" role="group" aria-label={t('theme.label')}>
      <button type="button" className={theme === 'light' ? 'on' : ''} aria-pressed={theme === 'light'}
        onClick={() => setTheme('light')} title={t('theme.light')} aria-label={t('theme.light')}>
        <Icon name="sun" />
      </button>
      <button type="button" className={theme === 'dark' ? 'on' : ''} aria-pressed={theme === 'dark'}
        onClick={() => setTheme('dark')} title={t('theme.dark')} aria-label={t('theme.dark')}>
        <Icon name="moon" />
      </button>
    </div>
  );
}

/** Tam ekran düğmesi (Fullscreen API). */
function FullscreenButton() {
  const { t } = useT();
  const [full, setFull] = useState<boolean>(() => !!document.fullscreenElement);
  useEffect(() => {
    const sync = () => setFull(!!document.fullscreenElement);
    document.addEventListener('fullscreenchange', sync);
    return () => document.removeEventListener('fullscreenchange', sync);
  }, []);
  const toggle = () => {
    if (document.fullscreenElement) void document.exitFullscreen();
    else void document.documentElement.requestFullscreen().catch(() => undefined);
  };
  const label = full ? t('fullscreen.exit') : t('fullscreen.enter');
  return (
    <button type="button" className="icon-btn" onClick={toggle} title={label} aria-label={label}>
      <Icon name={full ? 'compress' : 'expand'} />
    </button>
  );
}

const FONT_SCALE_KEY = 'ayanlab.accounting.fontScale';
const FONT_SCALE_STEPS = [0.75, 0.875, 1, 1.125, 1.25];
const FONT_SCALE_DEFAULT = 1; // 0.875: varsayılan bir kademe küçük

/** A- / A+ : içerik yazı boyutunu (zoom ile) değiştirir; tercih tarayıcıda saklanır. */
function FontSizeControl() {
  const { t } = useT();
  const [index, setIndex] = useState<number>(() => {
    const saved = Number(localStorage.getItem(FONT_SCALE_KEY));
    const found = FONT_SCALE_STEPS.indexOf(saved);
    return found === -1 ? FONT_SCALE_DEFAULT : found;
  });
  useEffect(() => {
    document.documentElement.style.setProperty('--font-scale', String(FONT_SCALE_STEPS[index]));
    localStorage.setItem(FONT_SCALE_KEY, String(FONT_SCALE_STEPS[index]));
  }, [index]);
  return (
    <div className="font-size-control" role="group" aria-label={t('font.label')}>
      <button type="button" onClick={() => setIndex((i) => Math.max(0, i - 1))} disabled={index === 0}
        aria-label={t('font.smaller')} title={t('font.smaller')}>A−</button>
      <button type="button" onClick={() => setIndex((i) => Math.min(FONT_SCALE_STEPS.length - 1, i + 1))}
        disabled={index === FONT_SCALE_STEPS.length - 1} aria-label={t('font.larger')} title={t('font.larger')}>A+</button>
    </div>
  );
}

/** Oturum yoksa giriş; varsa izinleri yükleyip çalışma alanını açar. Kimlik platformdadır. */
export function App() {
  const [session, setSession] = useState<Session | null>(() => getSession());
  useEffect(() => {
    const expired = () => setSession(null);
    window.addEventListener(SESSION_EXPIRED_EVENT, expired);
    return () => window.removeEventListener(SESSION_EXPIRED_EVENT, expired);
  }, []);
  if (!session) return <AuthPages onSignedIn={setSession} />;
  return <SignedIn onLogout={() => { logout(); setSession(null); }} />;
}

/** Application administrators and system users run the platform: no organisation, no sign-up wizard. */
const OPERATOR_ROLES = ['APPLICATION_ADMINISTRATOR', 'SYSTEM_USER', 'SUPER_ADMIN'];
function isOperator(grants: string[], me: MeInfo): boolean {
  const auth = me.authorization;
  return can(grants, 'core:organizations:manage')
    || (auth?.permissionCodes ?? []).includes('core:organizations:manage')
    || (auth?.roleCodes ?? []).some((r) => OPERATOR_ROLES.includes(r));
}

function SignedIn({ onLogout }: { onLogout: () => void }) {
  const { t } = useT();
  const [grants, setGrants] = useState<string[] | null>(null);
  const [me, setMe] = useState<MeInfo | null>(null);
  const [grantError, setGrantError] = useState(false);
  const [grantsVersion, setGrantsVersion] = useState(0);
  useEffect(() => {
    let alive = true;
    api.authContext()
      .then((c) => { if (alive) setGrants(c.permissions ?? []); })
      .catch(() => { if (alive) setGrantError(true); });
    sessionApi.me()
      .then((m) => { if (alive) setMe(m); })
      .catch(() => { if (alive) setGrantError(true); });
    return () => { alive = false; };
  }, [grantsVersion]);
  if (grantError) return <div className="login-wrap"><div className="login-error" role="alert">{t('common.unexpected_error')}</div></div>;
  if (!grants || !me) return <div className="login-wrap"><p className="login-sub">{t('login.loading_permissions')}</p></div>;
  // Platform operators (application administrator, system user) review organisations; they belong to none,
  // so the sign-up wizard does not apply to them.
  const operator = isOperator(grants, me);
  // Right after sign-up the user chooses an organisation and accepts the agreements; then the profile page opens.
  if (!me.agreementsAccepted && !operator) {
    return <OnboardingWizard onDone={() => setGrantsVersion((v) => v + 1)} onLogout={onLogout} />;
  }
  // The workspace is ready when email, mobile and the organisation are approved (grants exist). Until then the
  // menu stays fully visible, and each page body points the user to their profile instead of showing content.
  const ready = grants.length > 0 && me.emailVerified && me.mobileVerified;
  return (
    <Workspace grants={grants} ready={ready} me={me} onChanged={() => setGrantsVersion((v) => v + 1)} onLogout={onLogout} />
  );
}

function Workspace({ grants, ready, me, onChanged, onLogout }: {
  grants: string[]; ready: boolean; me: MeInfo; onChanged: () => void; onLogout: () => void;
}) {
  const { t } = useT();
  const [chosen, setTab] = useState<Tab>(ready ? 'dashboard' : 'profile');
  // Menü yalnızca izin verilen sekmeleri gösterir; seçili sekme izinli değilse ilk izinli sekmeye düşer.
  const visibleSections = NAV_SECTIONS
    .map((section) => ({ ...section, tabs: section.tabs.filter((k) => !ready || k === 'profile' || can(grants, TAB_PERMISSION[k])) }))
    .filter((section) => section.tabs.length > 0);
  const allowedTabs = visibleSections.flatMap((section) => section.tabs);
  // The profile lives in the account block, not in a menu group, and every signed-in user may open it.
  const tab: Tab = chosen === 'profile' || allowedTabs.includes(chosen) || allowedTabs.length === 0 ? chosen : allowedTabs[0];
  // Until the profile is approved, only the profile page renders; other pages show the notice instead.
  const gated = !ready && tab !== 'profile';
  const NAV = visibleSections;
  const [error, setError] = useState<string | null>(null);
  // Açık/kapalı durumu: kullanıcı ne seçtiyse o; seçmediyse yalnızca aktif sekmenin grubu açık (referans tasarım).
  const [openGroups, setOpenGroups] = useState<Record<string, boolean>>({});
  const isGroupOpen = (key: string, tabs: Tab[]) => openGroups[key] ?? tabs.includes(tab);
  // Dar ekranda (tablet/telefon) menü kayan panel olur; bu durum onu açar/kapatır.
  const [navOpen, setNavOpen] = useState(false);
  // Marka altındaki şirket satırı: "Şirket adı · eyalet". İzin yoksa ya da henüz hazır değilse boş kalır.
  const [business, setBusiness] = useState<Business | null>(null);
  useEffect(() => {
    if (!ready) return;
    let alive = true;
    api.business().then((b) => { if (alive) setBusiness(b); }).catch(() => undefined);
    return () => { alive = false; };
  }, [ready]);
  const fullName = [me.firstName, me.lastName].filter(Boolean).join(' ') || me.email;
  const initials = (me.firstName || me.lastName)
    ? `${me.firstName?.[0] ?? ''}${me.lastName?.[0] ?? ''}`.toUpperCase()
    : me.email.slice(0, 2).toUpperCase();

  return (
    <div className={navOpen ? 'shell ds-shell nav-open' : 'shell ds-shell'}>
      <div className="nav-scrim" onClick={() => setNavOpen(false)} aria-hidden="true" />
      <aside className="sidebar" onClick={(e) => { if ((e.target as HTMLElement).closest('button.nav')) setNavOpen(false); }}>
        <div className="brand">
          <span className="brand-mark" aria-hidden="true"><Icon name="cash" /></span>
          <span className="brand-text">
            <span className="brand-name">{t('app.name')}</span>
            {business && <span className="brand-org">{business.name}{business.stateCode ? ` · ${business.stateCode}` : ''}</span>}
          </span>
        </div>
        <nav className="nav-list" aria-label={t('nav.menu')}>
        {NAV.map((section) => {
          if (!section.label) {
            return section.tabs.map((key) => (
              <button key={key} type="button" className={tab === key ? 'nav nav-top active' : 'nav nav-top'}
                aria-current={tab === key ? 'page' : undefined} onClick={() => setTab(key)}>
                <Icon name={TAB_ICON[key]} />
                <span>{t(TAB_LABEL[key])}</span>
              </button>
            ));
          }
          const open = isGroupOpen(section.key, section.tabs);
          const holdsActive = section.tabs.includes(tab);
          return (
            <div key={section.key} className="nav-section">
              <button type="button" className={`nav-group-toggle${open ? ' open' : ''}${holdsActive ? ' holds-active' : ''}`}
                aria-expanded={open} aria-controls={`nav-${section.key}`}
                onClick={() => setOpenGroups({ ...openGroups, [section.key]: !open })}>
                {section.icon && <Icon name={section.icon} />}
                <span className="nav-group-label">{t(section.label)}</span>
                <svg className="nav-chevron" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 9l6 6 6-6" /></svg>
              </button>
              <div id={`nav-${section.key}`} className="nav-items" hidden={!open}>
                {section.tabs.map((key) => (
                  <button key={key} type="button" className={tab === key ? 'nav nav-sub active' : 'nav nav-sub'}
                    aria-current={tab === key ? 'page' : undefined} onClick={() => setTab(key)}>
                    <span>{t(TAB_LABEL[key])}</span>
                  </button>
                ))}
              </div>
            </div>
          );
        })}
        </nav>
        <div className="sidebar-account">
          <button type="button" className={tab === 'profile' ? 'account-card active' : 'account-card'}
            aria-current={tab === 'profile' ? 'page' : undefined} onClick={() => { setTab('profile'); setNavOpen(false); }}>
            <span className="account-avatar" aria-hidden="true">{initials}</span>
            <span className="account-text">
              <span className="account-name">{fullName}</span>
              <span className="account-sub">{t('profile.nav')}</span>
            </span>
            <svg className="account-chevron" viewBox="0 0 24 24" aria-hidden="true"><path d="M9 6l6 6-6 6" /></svg>
          </button>
          <button type="button" className="sidebar-signout" onClick={onLogout}>{t('nav.logout')}</button>
        </div>
      </aside>
      <main className="content">
        <header className="topbar">
          <button type="button" className="nav-toggle" aria-label={t('nav.menu')} aria-expanded={navOpen}
            onClick={() => setNavOpen((o) => !o)}>
            <span aria-hidden="true">☰</span>
          </button>
          <Breadcrumb tab={tab} sections={NAV} />
          <Notifications onError={setError} />
          <FontSizeControl />
          <LanguageSelect className="lang-select light" />
          <ThemeToggle />
          <FullscreenButton />
        </header>
        <div className="page-body">
        {error && (
          <button type="button" className="error" role="alert" onClick={() => setError(null)}>
            {/missing permission/i.test(error) ? t('common.no_access') : error}
          </button>
        )}
        {gated && <ProfileGate onOpenProfile={() => setTab('profile')} />}
        {tab === 'profile' && <ProfilePage me={me} operator={isOperator(grants, me)} onChanged={onChanged} onLogout={onLogout} />}
        {!gated && tab === 'dashboard' && <Dashboard onError={setError} />}
        {!gated && tab === 'invoices' && <Invoices onError={setError} />}
        {!gated && tab === 'customers' && <Customers onError={setError} />}
        {!gated && tab === 'quotes' && <QuotesPage onError={setError} />}
        {!gated && tab === 'cash' && <CashPage onError={setError} />}
        {!gated && tab === 'templates' && <TemplatesPage onError={setError} />}
        {!gated && tab === 'sales-report' && <SalesReportPage onError={setError} />}
        {!gated && tab === 'collections-report' && <CollectionsReportPage onError={setError} />}
        {!gated && tab === 'income-report' && <IncomeExpenseReportPage onError={setError} />}
        {!gated && tab === 'reports' && <Reports onError={setError} />}
        {!gated && tab === 'expenses' && <ExpensesPage onError={setError} />}
        {!gated && tab === 'suppliers' && <SuppliersPage onError={setError} />}
        {!gated && tab === 'employees' && <EmployeesPage onError={setError} />}
        {!gated && tab === 'expense-report' && <ExpenseReportPage onError={setError} />}
        {!gated && tab === 'payment-report' && <PaymentReportPage onError={setError} />}
        {!gated && tab === 'checks' && <ChecksPage onError={setError} />}
        {!gated && tab === 'cash-bank-report' && <CashBankReportPage onError={setError} />}
        {!gated && tab === 'cash-flow' && <CashFlowPage onError={setError} />}
        {!gated && tab === 'stock-count' && <StockCountPage onError={setError} />}
        {!gated && tab === 'settings' && <Settings onError={setError} />}
        {(STOCK_TABS as Tab[]).includes(tab) && (
          <StockScreen key={tab} page={tab as StockPage} grants={grants} onError={setError} />
        )}
        </div>
      </main>
    </div>
  );
}

type Props = { onError: (msg: string) => void };

/** Returns an error handler that shows API messages, or a translated fallback. */
/** Bell with a count of overdue invoices; the panel lists them and closes on outside click or Escape. */
function Notifications({ onError }: Props) {
  const { t, money } = useT();
  const [open, setOpen] = useState(false);
  const [overdue, setOverdue] = useState<Invoice[]>([]);
  const [loaded, setLoaded] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    api.invoices().then((list) => {
      const today = new Date().toISOString().slice(0, 10);
      setOverdue(list.filter((i) => ['SENT', 'PARTIALLY_PAID'].includes(i.status) && i.dueDate && i.dueDate < today));
    }).catch((e) => onError(e instanceof ApiError ? e.message : t('common.unexpected_error')))
      .finally(() => setLoaded(true));
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  useEffect(() => {
    if (!open) return;
    const onDown = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    document.addEventListener('mousedown', onDown);
    return () => document.removeEventListener('mousedown', onDown);
  }, [open]);

  return (
    <div className="notify" ref={ref} onKeyDown={(e) => { if (e.key === 'Escape') setOpen(false); }}>
      <button type="button" className="icon-btn" aria-label={t('notifications.open')} aria-expanded={open}
        aria-controls="notify-panel" onClick={() => setOpen((o) => !o)}>
        <Icon name="bell" />
        {overdue.length > 0 && <span className="count" aria-hidden="true">{overdue.length}</span>}
      </button>
      {open && (
        <div className="popover" id="notify-panel" role="region" aria-label={t('notifications.title')}>
          <div className="pop-head">{t('notifications.title')}</div>
          {overdue.length === 0
            ? <p className="muted">{loaded ? t('notifications.empty') : ''}</p>
            : <ul className="pop-list">
                {overdue.slice(0, 6).map((i) => (
                  <li key={i.id}>{t('notifications.overdue', { number: i.number, amount: money(i.balanceDue) })}</li>
                ))}
              </ul>}
        </div>
      )}
    </div>
  );
}

function useFail(onError: Props['onError']) {
  const { t } = useT();
  return (e: unknown) => onError(e instanceof ApiError ? e.message : t('common.unexpected_error'));
}

type Bucket = { label: string; series: number[] };

function Dashboard({ onError }: Props) {
  const { t, money, locale } = useT();
  const fail = useFail(onError);
  const [invoices, setInvoices] = useState<Invoice[]>([]);
  useEffect(() => {
    api.invoices().then(setInvoices).catch(fail);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [onError]);

  const todayIso = new Date().toISOString().slice(0, 10);
  const billed = invoices.filter((i) => !['DRAFT', 'VOID'].includes(i.status));
  const billedTotal = billed.reduce((s, i) => s + i.total, 0);
  const collected = billed.reduce((s, i) => s + i.amountPaid, 0);
  const open = billed.filter((i) => ['SENT', 'PARTIALLY_PAID'].includes(i.status));
  const overdue = open.filter((i) => i.dueDate && i.dueDate < todayIso);
  const unpaid = open.reduce((s, i) => s + i.balanceDue, 0);
  const overdueBalance = overdue.reduce((s, i) => s + i.balanceDue, 0);

  // Next 12 weeks of expected collections, with an overdue bucket first.
  const today = new Date(`${todayIso}T00:00:00`);
  const addDays = (d: Date, n: number) => { const x = new Date(d); x.setDate(x.getDate() + n); return x; };
  const weekly: Bucket[] = [{ label: t('dashboard.chart_overdue_bucket'), series: [overdueBalance] }];
  for (let w = 0; w < 12; w++) {
    const start = addDays(today, w * 7).toISOString().slice(0, 10);
    const end = addDays(today, (w + 1) * 7).toISOString().slice(0, 10);
    const sum = open
      .filter((i) => i.dueDate && i.dueDate >= start && i.dueDate < end && i.dueDate >= todayIso)
      .reduce((s, i) => s + i.balanceDue, 0);
    weekly.push({
      label: new Date(`${start}T00:00:00`).toLocaleDateString(INTL_TAG[locale], { month: 'short', day: 'numeric' }),
      series: [sum],
    });
  }

  // Last six months: invoiced vs collected, by issue month.
  const monthly: Bucket[] = [];
  for (let k = 5; k >= 0; k--) {
    const m = new Date(today.getFullYear(), today.getMonth() - k, 1);
    const key = `${m.getFullYear()}-${String(m.getMonth() + 1).padStart(2, '0')}`;
    const inMonth = billed.filter((i) => i.issueDate.startsWith(key));
    monthly.push({
      label: m.toLocaleDateString(INTL_TAG[locale], { month: 'short' }),
      series: [inMonth.reduce((s, i) => s + i.total, 0), inMonth.reduce((s, i) => s + i.amountPaid, 0)],
    });
  }

  // Sales tax by ship-to state.
  const byState = new Map<string, number>();
  billed.forEach((i) => {
    const k = i.shipState ?? t('dashboard.state_unknown');
    byState.set(k, (byState.get(k) ?? 0) + i.taxTotal);
  });
  const states = [...byState.entries()].sort((a, b) => b[1] - a[1]);
  const maxTax = Math.max(1, ...states.map(([, v]) => v));

  return (
    <section>
      <h1>{t('dashboard.title')}</h1>
      <div className="dash-grid">
        <div className="card wide">
          <div className="card-head"><h2>{t('dashboard.panel_receivables')}</h2></div>
          <div className="kpis">
            <Kpi label={t('dashboard.kpi_unpaid')} value={money(unpaid)} />
            <Kpi label={t('dashboard.kpi_overdue')} value={money(overdueBalance)} tone="neg"
              share={unpaid ? overdueBalance / unpaid : 0} />
            <Kpi label={t('dashboard.kpi_collected')} value={money(collected)}
              share={billedTotal ? collected / billedTotal : 0} />
          </div>
          <div className="card-sub">{t('dashboard.chart_week_title')}</div>
          <AreaChart
            points={weekly.map((d) => ({ label: d.label, value: d.series[0] ?? 0 }))}
            color="#E0603A"
            fmt={money}
            ariaLabel={t('dashboard.panel_collections')}
          />
        </div>

        <div className="card">
          <div className="card-head"><h2>{t('dashboard.panel_monthly')}</h2></div>
          <LineChart
            labels={monthly.map((d) => d.label)}
            series={[
              { name: t('dashboard.legend_invoiced'), color: '#2F5DA8', values: monthly.map((d) => d.series[0] ?? 0) },
              { name: t('dashboard.legend_collected'), color: '#1E7A5C', values: monthly.map((d) => d.series[1] ?? 0) },
            ]}
            fmt={money}
            ariaLabel={t('dashboard.panel_monthly')}
          />
        </div>

        <div className="card">
          <div className="card-head"><h2>{t('dashboard.panel_receivables')}</h2></div>
          <DonutChart
            segments={[
              { label: t('dashboard.kpi_overdue'), value: overdueBalance, color: '#C2410C' },
              { label: t('dashboard.kpi_unpaid'), value: Math.max(unpaid - overdueBalance, 0), color: '#3566d6' },
              { label: t('dashboard.kpi_collected'), value: collected, color: '#1E7A5C' },
            ]}
            fmt={money}
            ariaLabel={t('dashboard.panel_receivables')}
          />
        </div>

        <div className="card">
          <div className="card-head"><h2>{t('dashboard.panel_tax_states')}</h2></div>
          {states.length === 0 && <p className="muted">{t('dashboard.no_data')}</p>}
          <ul className="state-bars">
            {states.map(([state, value]) => (
              <li key={state}>
                <span className="state-name">{state}</span>
                <span className="state-track"><span style={{ width: `${(value / maxTax) * 100}%` }} /></span>
                <span className="state-value">{money(value)}</span>
              </li>
            ))}
          </ul>
        </div>
      </div>
    </section>
  );
}

function Kpi({ label, value, share, tone = 'pos' }: { label: string; value: string; share?: number; tone?: 'pos' | 'neg' }) {
  const pct = share === undefined ? undefined : Math.round(Math.min(Math.max(share, 0), 1) * 100);
  return (
    <div className="kpi">
      <div className="kpi-label">{label}</div>
      <div className="kpi-value">{value}</div>
      {pct !== undefined && (
        <div className="meter-row">
          <div className="meter" role="img" aria-label={`${label}: ${pct}%`}>
            <span className={tone === 'neg' ? 'meter-fill neg' : 'meter-fill'} style={{ width: `${pct}%` }} />
          </div>
          <span className="meter-pct">{pct}%</span>
        </div>
      )}
    </div>
  );
}

type ChartPoint = { label: string; value: number };

const GRID_LEVELS = [0.25, 0.5, 0.75, 1];

/** Tek seri için yumuşak çizgi ve gradyan dolgu (zaman serisi). */
function AreaChart({ points, color, fmt, ariaLabel }: {
  points: ChartPoint[]; color: string; fmt: (n: number) => string; ariaLabel: string;
}) {
  const W = 1000, H = 260, pad = { l: 12, r: 12, t: 18, b: 34 };
  const innerH = H - pad.t - pad.b;
  const max = Math.max(1, ...points.map((p) => p.value));
  const xs = points.map((_, i) => pad.l + (points.length > 1 ? (i * (W - pad.l - pad.r)) / (points.length - 1) : (W - pad.l - pad.r) / 2));
  const ys = points.map((p) => pad.t + innerH * (1 - p.value / max));
  const line = points.map((_, i) => `${i === 0 ? 'M' : 'L'}${xs[i]},${ys[i]}`).join(' ');
  const area = points.length ? `${line} L${xs[xs.length - 1]},${H - pad.b} L${xs[0]},${H - pad.b} Z` : '';
  const gid = `area-${color.replace(/[^a-z0-9]/gi, '')}`;
  return (
    <figure className="chart">
      <svg viewBox={`0 0 ${W} ${H}`} role="img" aria-label={ariaLabel}>
        <defs>
          <linearGradient id={gid} x1="0" x2="0" y1="0" y2="1">
            <stop offset="0%" stopColor={color} stopOpacity="0.32" />
            <stop offset="100%" stopColor={color} stopOpacity="0" />
          </linearGradient>
        </defs>
        {GRID_LEVELS.map((f) => (
          <line key={f} className="grid-line" x1={pad.l} x2={W - pad.r}
            y1={pad.t + innerH * (1 - f)} y2={pad.t + innerH * (1 - f)} />
        ))}
        {area && <path d={area} fill={`url(#${gid})`} />}
        {area && <path d={line} fill="none" stroke={color} strokeWidth={3} strokeLinejoin="round" strokeLinecap="round" />}
        {points.map((p, i) => (
          <g key={`${p.label}-${i}`}>
            <circle cx={xs[i]} cy={ys[i]} r={5} fill="var(--surface)" stroke={color} strokeWidth={2.5}>
              <title>{`${p.label}: ${fmt(p.value)}`}</title>
            </circle>
            <text x={xs[i]} y={H - 10} textAnchor="middle" className="axis">{p.label}</text>
          </g>
        ))}
      </svg>
    </figure>
  );
}

/** Birden çok seriyi çizgi olarak gösterir (ay bazlı karşılaştırma). */
function LineChart({ labels, series, fmt, ariaLabel }: {
  labels: string[]; series: { name: string; color: string; values: number[] }[];
  fmt: (n: number) => string; ariaLabel: string;
}) {
  const W = 1000, H = 260, pad = { l: 12, r: 12, t: 18, b: 34 };
  const innerH = H - pad.t - pad.b;
  const max = Math.max(1, ...series.flatMap((s) => s.values));
  const step = labels.length > 1 ? (W - pad.l - pad.r) / (labels.length - 1) : 0;
  const xs = labels.map((_, i) => pad.l + i * step);
  const y = (v: number) => pad.t + innerH * (1 - v / max);
  return (
    <figure className="chart">
      <svg viewBox={`0 0 ${W} ${H}`} role="img" aria-label={ariaLabel}>
        {GRID_LEVELS.map((f) => (
          <line key={f} className="grid-line" x1={pad.l} x2={W - pad.r}
            y1={pad.t + innerH * (1 - f)} y2={pad.t + innerH * (1 - f)} />
        ))}
        {series.map((s) => (
          <g key={s.name}>
            <polyline fill="none" stroke={s.color} strokeWidth={3} strokeLinejoin="round" strokeLinecap="round"
              points={s.values.map((v, i) => `${xs[i]},${y(v)}`).join(' ')} />
            {s.values.map((v, i) => (
              <circle key={i} cx={xs[i]} cy={y(v)} r={4.5} fill={s.color}>
                <title>{`${s.name} · ${labels[i]}: ${fmt(v)}`}</title>
              </circle>
            ))}
          </g>
        ))}
        {labels.map((l, i) => (
          <text key={`${l}-${i}`} x={xs[i]} y={H - 10} textAnchor="middle" className="axis">{l}</text>
        ))}
      </svg>
      <figcaption className="legend">
        {series.map((s) => (<span key={s.name}><i style={{ background: s.color }} />{s.name}</span>))}
      </figcaption>
    </figure>
  );
}

/** Halka grafik: parçaların toplam içindeki payı. */
function DonutChart({ segments, fmt, ariaLabel }: {
  segments: { label: string; value: number; color: string }[]; fmt: (n: number) => string; ariaLabel: string;
}) {
  const R = 70, C = 2 * Math.PI * R;
  const total = segments.reduce((sum, s) => sum + s.value, 0);
  let offset = 0;
  const arcs = segments.map((s) => {
    const len = total > 0 ? (s.value / total) * C : 0;
    const arc = { ...s, len, offset };
    offset += len;
    return arc;
  });
  return (
    <figure className="chart donut">
      <svg viewBox="0 0 200 200" role="img" aria-label={ariaLabel}>
        <circle cx="100" cy="100" r={R} fill="none" stroke="var(--line)" strokeWidth={24} />
        {arcs.map((a) => (
          <circle key={a.label} cx="100" cy="100" r={R} fill="none" stroke={a.color} strokeWidth={24}
            strokeDasharray={`${a.len} ${C - a.len}`} strokeDashoffset={-a.offset} transform="rotate(-90 100 100)">
            <title>{`${a.label}: ${fmt(a.value)}`}</title>
          </circle>
        ))}
        <text x="100" y="104" textAnchor="middle" className="donut-total">{fmt(total)}</text>
      </svg>
      <figcaption className="legend">
        {segments.map((s) => (<span key={s.label}><i style={{ background: s.color }} />{s.label} · {fmt(s.value)}</span>))}
      </figcaption>
    </figure>
  );
}

function Invoices({ onError }: Props) {
  const { t, money, date } = useT();
  const fail = useFail(onError);
  const [invoices, setInvoices] = useState<Invoice[]>([]);
  const [customers, setCustomers] = useState<Customer[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [creating, setCreating] = useState(false);

  const reload = () => api.invoices().then(setInvoices).catch(fail);
  useEffect(() => {
    reload();
    api.customers().then(setCustomers).catch(fail);
    api.products().then(setProducts).catch(fail);
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  if (creating) {
    return (
      <InvoiceForm
        customers={customers}
        products={products}
        onError={onError}
        onDone={() => {
          setCreating(false);
          reload();
        }}
      />
    );
  }

  return (
    <section>
      <div className="row between">
        <h1>{t('invoices.title')}</h1>
        <button className="primary" onClick={() => setCreating(true)}>{t('invoices.new')}</button>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('invoices.col_number')}</th>
            <th>{t('invoices.col_date')}</th>
            <th>{t('invoices.col_state')}</th>
            <th>{t('invoices.col_status')}</th>
            <th>{t('invoices.col_tax')}</th>
            <th>{t('invoices.col_total')}</th>
            <th>{t('invoices.col_balance')}</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {invoices.map((i) => (
            <tr key={i.id}>
              <td>{i.number}</td>
              <td>{date(i.issueDate)}</td>
              <td>{i.shipState ?? t('common.none')}</td>
              <td><span className={`badge ${i.status.toLowerCase()}`}>{t(`status.${i.status}`)}</span></td>
              <td>{money(i.taxTotal)}</td>
              <td>{money(i.total)}</td>
              <td>{money(i.balanceDue)}</td>
              <td>
                {i.status === 'DRAFT' && (
                  <button onClick={() => api.sendInvoice(i.id).then(reload).catch(fail)}>{t('invoices.send')}</button>
                )}
                {['SENT', 'PARTIALLY_PAID'].includes(i.status) && (
                  <PayButton invoice={i} onDone={reload} onError={onError} />
                )}
              </td>
            </tr>
          ))}
          {invoices.length === 0 && <tr><td colSpan={8}>{t('invoices.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

function PayButton({ invoice, onDone, onError }: { invoice: Invoice } & Props & { onDone: () => void }) {
  const { t, money } = useT();
  const fail = useFail(onError);
  return (
    <button
      onClick={() => {
        const amount = Number(prompt(t('invoices.payment_amount_prompt'), invoice.balanceDue.toFixed(2)));
        if (!amount) return;
        api.pay(invoice.id, { amount, paidOn: new Date().toISOString().slice(0, 10), method: 'ACH' })
          .then(onDone)
          .catch(fail);
      }}
      aria-label={`${t('invoices.record_payment')} ${money(invoice.balanceDue)}`}
    >
      {t('invoices.record_payment')}
    </button>
  );
}

type DraftLine = { productId?: number; description: string; quantity: number; unitPrice: number; taxable: boolean };

function InvoiceForm({ customers, products, onError, onDone }: {
  customers: Customer[]; products: Product[]; onDone: () => void;
} & Props) {
  const { t, money } = useT();
  const fail = useFail(onError);
  const today = new Date().toISOString().slice(0, 10);
  const [customerId, setCustomerId] = useState<number | ''>('');
  const [issueDate, setIssueDate] = useState(today);
  const [lines, setLines] = useState<DraftLine[]>([{ description: '', quantity: 1, unitPrice: 0, taxable: true }]);
  const [estimate, setEstimate] = useState<TaxEstimate | null>(null);

  const customer = customers.find((c) => c.id === customerId);
  const subtotal = lines.reduce((s, l) => s + l.quantity * l.unitPrice, 0);

  useEffect(() => {
    if (!customer?.shipState) {
      setEstimate(null);
      return;
    }
    api.estimate({
      shipState: customer.shipState,
      localityCode: customer.localityCode,
      exempt: Boolean(customer.exemptionCertificate),
      lines,
    }).then(setEstimate).catch(() => setEstimate(null));
  }, [customerId, lines]); // eslint-disable-line react-hooks/exhaustive-deps

  const update = (idx: number, patch: Partial<DraftLine>) =>
    setLines(lines.map((l, i) => (i === idx ? { ...l, ...patch } : l)));

  return (
    <section>
      <h1>{t('invoice_form.title')}</h1>
      <div className="form">
        <label>{t('invoice_form.customer')}
          <select value={customerId} onChange={(e) => setCustomerId(e.target.value ? Number(e.target.value) : '')}>
            <option value="">{t('common.select')}</option>
            {customers.map((c) => <option key={c.id} value={c.id}>{c.name} {c.shipState ? `(${c.shipState})` : ''}</option>)}
          </select>
        </label>
        <label>{t('invoice_form.issue_date')}
          <input type="date" value={issueDate} onChange={(e) => setIssueDate(e.target.value)} />
        </label>
      </div>

      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('invoice_form.col_product')}</th>
            <th>{t('invoice_form.col_description')}</th>
            <th>{t('invoice_form.col_qty')}</th>
            <th>{t('invoice_form.col_unit_price')}</th>
            <th>{t('invoice_form.col_taxable')}</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {lines.map((l, idx) => (
            <tr key={idx}>
              <td>
                <select
                  aria-label={t('invoice_form.col_product')}
                  value={l.productId ?? ''}
                  onChange={(e) => {
                    const p = products.find((x) => x.id === Number(e.target.value));
                    update(idx, p
                      ? { productId: p.id, description: p.name, unitPrice: p.unitPrice, taxable: p.taxable }
                      : { productId: undefined });
                  }}
                >
                  <option value="">{t('common.none')}</option>
                  {products.map((p) => <option key={p.id} value={p.id}>{p.name}</option>)}
                </select>
              </td>
              <td><input aria-label={t('invoice_form.col_description')} value={l.description}
                onChange={(e) => update(idx, { description: e.target.value })} /></td>
              <td><input type="number" min={0} step="0.001" aria-label={t('invoice_form.col_qty')} value={l.quantity}
                onChange={(e) => update(idx, { quantity: Number(e.target.value) })} /></td>
              <td><input type="number" min={0} step="0.01" aria-label={t('invoice_form.col_unit_price')} value={l.unitPrice}
                onChange={(e) => update(idx, { unitPrice: Number(e.target.value) })} /></td>
              <td><input type="checkbox" aria-label={t('invoice_form.col_taxable')} checked={l.taxable}
                onChange={(e) => update(idx, { taxable: e.target.checked })} /></td>
              <td>
                <button onClick={() => setLines(lines.filter((_, i) => i !== idx))} disabled={lines.length === 1}>
                  {t('invoice_form.remove_line')}
                </button>
              </td>
            </tr>
          ))}
        </tbody>
      </table></div>
      <button onClick={() => setLines([...lines, { description: '', quantity: 1, unitPrice: 0, taxable: true }])}>
        {t('invoice_form.add_line')}
      </button>

      <div className="totals">
        <div>{t('invoice_form.subtotal')}: <strong>{money(subtotal)}</strong></div>
        {estimate ? (
          <>
            <div>{t('invoice_form.state_tax')}: <strong>{money(estimate.stateTax)}</strong></div>
            <div>{t('invoice_form.local_tax')}: <strong>{money(estimate.localTax)}</strong></div>
            <div className="grand">{t('invoice_form.total')}: <strong>{money(subtotal + estimate.totalTax)}</strong></div>
            {estimate.note && <div className="note">{estimate.note}</div>}
          </>
        ) : (
          <div className="note">{t('invoice_form.tax_hint')}</div>
        )}
      </div>

      <div className="row">
        <button className="primary" disabled={!customerId}
          onClick={() => api.createInvoice({
            customerId,
            issueDate,
            lines: lines.map((l) => ({
              productId: l.productId, description: l.description, quantity: l.quantity,
              unitPrice: l.unitPrice, taxable: l.taxable,
            })),
          }).then(() => onDone()).catch(fail)}
        >
          {t('invoice_form.save_draft')}
        </button>
        <button onClick={onDone}>{t('invoice_form.discard')}</button>
      </div>
    </section>
  );
}

function Customers({ onError }: Props) {
  const { t } = useT();
  const fail = useFail(onError);
  const [customers, setCustomers] = useState<Customer[]>([]);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [editing, setEditing] = useState<Customer | null>(null);
  const [viewing, setViewing] = useState<Customer | null>(null);
  /** Açık satır menüsü: hangi müşteri ve ekrandaki konumu (fixed menü kaydırma alanında kesilmesin diye). */
  const [menu, setMenu] = useState<{ customer: Customer; x: number; y: number } | null>(null);

  const reload = () => api.customers().then(setCustomers).catch(fail);
  useEffect(() => { reload(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const toggleActive = (c: Customer) => {
    setMenu(null);
    if (c.active && !window.confirm(t('customers.confirm_deactivate'))) return;
    api.setCustomerActive(c.id, !c.active).then(() => reload()).catch(fail);
  };

  return (
    <section>
      <div className="row between">
        <h1>{t('customers.title')}</h1>
        <button className="primary" onClick={() => setDrawerOpen(true)}>{t('customers.add')}</button>
      </div>
      <div className="table-wrap"><table className="customers-table">
        <thead>
          <tr>
            <th>{t('customers.col_name')}</th>
            <th>{t('customers.col_company')}</th>
            <th>{t('customers.col_tax_id')}</th>
            <th>{t('customers.col_ship_state')}</th>
            <th>{t('customers.col_currency')}</th>
            <th>{t('customers.col_exempt')}</th>
            <th>{t('customers.col_status')}</th>
            <th aria-label={t('customers.col_actions')} />
          </tr>
        </thead>
        <tbody>
          {customers.map((c) => (
            <tr key={c.id} className={c.active ? undefined : 'inactive-row'}>
              <td>{c.name}</td>
              <td>{c.companyName && c.companyName !== c.name ? c.companyName : t('common.none')}</td>
              <td>{c.taxId ? formatTaxId(c.taxId, c.customerType) : t('common.none')}</td>
              <td>{c.shipState ?? t('common.none')}</td>
              <td>{c.currencyCode}</td>
              <td>{c.exemptionCertificate ? t('common.on_file') : t('common.none')}</td>
              <td><span className={c.active ? 'badge status-active' : 'badge status-inactive'}>
                {c.active ? t('customers.status_active') : t('customers.status_inactive')}</span></td>
              <td className="row-actions">
                <button type="button" className="kebab" aria-haspopup="menu"
                  aria-expanded={menu?.customer.id === c.id} aria-label={t('customers.actions')}
                  onClick={(e) => {
                    const r = e.currentTarget.getBoundingClientRect();
                    setMenu(menu?.customer.id === c.id ? null : { customer: c, x: r.right, y: r.bottom });
                  }}>⋯</button>
              </td>
            </tr>
          ))}
        </tbody>
      </table></div>
      {menu && createPortal(
        <>
          <div className="menu-backdrop" onClick={() => setMenu(null)} />
          <ul className="row-menu" role="menu" style={{ top: menu.y + 4, left: Math.max(8, menu.x - 200) }}>
            <li><button type="button" role="menuitem" onClick={() => { setEditing(menu.customer); setMenu(null); }}>
              {t('customers.action_edit')}</button></li>
            <li><button type="button" role="menuitem" onClick={() => { setViewing(menu.customer); setMenu(null); }}>
              {t('customers.action_view')}</button></li>
            <li><button type="button" role="menuitem" className={menu.customer.active ? 'danger' : undefined}
              onClick={() => toggleActive(menu.customer)}>
              {menu.customer.active ? t('customers.action_deactivate') : t('customers.action_activate')}</button></li>
          </ul>
        </>,
        document.body,
      )}
      {drawerOpen && (
        <CustomerDrawer
          onSaved={() => { setDrawerOpen(false); reload(); }}
          onClose={() => setDrawerOpen(false)}
          onError={onError}
        />
      )}
      {editing && (
        <CustomerDrawer
          customer={editing}
          onSaved={() => { setEditing(null); reload(); }}
          onClose={() => setEditing(null)}
          onError={onError}
        />
      )}
      {viewing && (
        <CustomerDrawer
          customer={viewing}
          readOnly
          onSaved={() => setViewing(null)}
          onClose={() => setViewing(null)}
          onError={onError}
        />
      )}
    </section>
  );
}

function Reports({ onError }: Props) {
  const { t, money } = useT();
  const fail = useFail(onError);
  const year = new Date().getFullYear();
  const [from, setFrom] = useState(`${year}-01-01`);
  const [to, setTo] = useState(`${year}-12-31`);
  const [rows, setRows] = useState<StateRow[]>([]);

  const run = () => api.salesTax(from, to).then((r) => setRows(r.rows)).catch(fail);

  return (
    <section>
      <h1>{t('reports.title')}</h1>
      <div className="form">
        <label>{t('reports.from')}<input type="date" value={from} onChange={(e) => setFrom(e.target.value)} /></label>
        <label>{t('reports.to')}<input type="date" value={to} onChange={(e) => setTo(e.target.value)} /></label>
        <button className="primary" onClick={run}>{t('reports.run')}</button>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('reports.col_state')}</th>
            <th>{t('reports.col_invoices')}</th>
            <th>{t('reports.col_sales')}</th>
            <th>{t('reports.col_state_tax')}</th>
            <th>{t('reports.col_local_tax')}</th>
            <th>{t('reports.col_total_tax')}</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.state}>
              <td>{r.state}</td><td>{r.invoiceCount}</td><td>{money(r.salesSubtotal)}</td>
              <td>{money(r.stateTax)}</td><td>{money(r.localTax)}</td><td>{money(r.taxTotal)}</td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={6}>{t('reports.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

function Settings({ onError }: Props) {
  const { t } = useT();
  const fail = useFail(onError);
  const [biz, setBiz] = useState<Business | null>(null);
  const [name, setName] = useState('');
  const [stateCode, setStateCode] = useState('');
  const [nexus, setNexus] = useState('');

  useEffect(() => {
    api.business().then((b) => {
      setBiz(b);
      setName(b.name);
      setStateCode(b.stateCode);
      setNexus(b.nexusStates.join(', '));
    }).catch(() => setBiz(null));
  }, []);

  const initials = (biz?.name ?? '').split(/\s+/).filter(Boolean).slice(0, 2).map((w) => w[0]).join('').toUpperCase();

  return (
    <section>
      <h1>{t('settings.title')}</h1>
      <p className="note">{t('settings.note')}</p>
      {biz && (
        <>
          <h2 className="sub">{t('settings.account_title')}</h2>
          <div className="card account">
            <div className="avatar" aria-hidden="true">{initials || '?'}</div>
            <div>
              <div className="account-name">{biz.name}</div>
              <div className="muted">{t('settings.account_note')}</div>
            </div>
          </div>
        </>
      )}
      <h2 className="sub">{t('settings.business_title')}</h2>
      <div className="form">
        <label>{t('settings.field_name')}<input value={name} onChange={(e) => setName(e.target.value)} /></label>
        <label>{t('settings.field_state')}<input value={stateCode} maxLength={2} onChange={(e) => setStateCode(e.target.value.toUpperCase())} /></label>
        <label>{t('settings.field_nexus')}<input value={nexus} onChange={(e) => setNexus(e.target.value.toUpperCase())} /></label>
        <button className="primary" onClick={() =>
          api.saveBusiness({
            name,
            stateCode,
            nexusStates: nexus.split(',').map((s) => s.trim()).filter(Boolean),
          }).then(setBiz).catch(fail)}>
          {t('common.save')}
        </button>
      </div>
      {biz && (
        <div className="note">
          {t('settings.saved', {
            name: biz.name,
            state: biz.stateCode,
            nexus: biz.nexusStates.join(', ') || t('common.none'),
          })}
        </div>
      )}
    </section>
  );
}
