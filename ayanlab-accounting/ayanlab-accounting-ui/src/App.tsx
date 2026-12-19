import { useEffect, useRef, useState } from 'react';
import { api, ApiError, Business, Customer, Invoice, Product, StateRow, TaxEstimate } from './api';
import { can, getSession, logout, Session, SESSION_EXPIRED_EVENT } from './auth';
import { AuthPages } from './AuthPages';
import { useT } from './i18n/locale';
import { INTL_TAG } from './i18n/localeCatalog';
import { LanguageSelect } from './i18n/LanguageSelect';
import { Icon, IconName } from './Icon';
import { CashPage } from './CashPage';
import { TemplatesPage } from './TemplatesPage';
import { QuotesPage } from './QuotesPage';
import { SalesReportPage, CollectionsReportPage, IncomeExpenseReportPage } from './ReportsPages';
import { StockPage, StockScreen } from './Stock';

type Tab = 'dashboard' | 'invoices' | 'quotes' | 'customers' | 'cash' | 'templates' | 'sales-report' | 'collections-report' | 'income-report' | 'reports' | 'settings' | StockPage;

const STOCK_TABS: StockPage[] = [
  'products', 'warehouses', 'transfers', 'deliveries-out', 'deliveries-in', 'price-lists', 'movements', 'stock-report',
];
const TAB_ICON: Record<Tab, IconName> = {
  dashboard: 'dashboard',
  invoices: 'invoices',
  customers: 'customers',
  quotes: 'list',
  cash: 'reports',
  templates: 'list',
  'sales-report': 'reports',
  'collections-report': 'reports',
  'income-report': 'reports',
  reports: 'reports',
  settings: 'settings',
  products: 'products',
  warehouses: 'warehouse',
  transfers: 'transfer',
  'deliveries-out': 'truck',
  'deliveries-in': 'truck',
  'price-lists': 'list',
  movements: 'history',
  'stock-report': 'stock',
};
const TAB_LABEL: Record<Tab, string> = {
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
  'deliveries-out': 'nav.deliveries_out',
  'deliveries-in': 'nav.deliveries_in',
  'price-lists': 'nav.price_lists',
  movements: 'nav.movements',
  'stock-report': 'nav.stock_report',
};
/** Her sekmenin gerektirdiği platform izni (authz/accounting.json ile aynı kaynak:işlem adları). */
const TAB_PERMISSION: Record<Tab, string> = {
  dashboard: 'accounting:dashboard:read',
  invoices: 'accounting:invoices:read',
  quotes: 'accounting:quotes:read',
  customers: 'accounting:customers:read',
  cash: 'accounting:cash-accounts:read',
  templates: 'accounting:document-templates:read',
  'sales-report': 'accounting:reports:read',
  'collections-report': 'accounting:reports:read',
  'income-report': 'accounting:reports:read',
  reports: 'accounting:reports:read',
  settings: 'accounting:business:read',
  products: 'accounting:products:read',
  warehouses: 'accounting:stock:read',
  transfers: 'accounting:stock:read',
  'deliveries-out': 'accounting:stock:read',
  'deliveries-in': 'accounting:stock:read',
  'price-lists': 'accounting:stock:read',
  movements: 'accounting:stock:read',
  'stock-report': 'accounting:stock:read',
};
/** Sol menü: açılır-kapanır gruplar. Tek öğeli kayıtlar (label yok) düz listelenir. */
const NAV_SECTIONS: { key: string; label?: string; icon?: IconName; tabs: Tab[] }[] = [
  { key: 'dashboard', tabs: ['dashboard'] },
  { key: 'sales', label: 'nav.group_sales', icon: 'sales', tabs: ['invoices', 'quotes', 'customers', 'templates'] },
  { key: 'stock', label: 'nav.stock_group', icon: 'stock', tabs: STOCK_TABS },
  { key: 'finance', label: 'nav.group_finance', icon: 'cash', tabs: ['cash', 'sales-report', 'collections-report', 'income-report', 'reports'] },
  { key: 'settings', tabs: ['settings'] },
];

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

function SignedIn({ onLogout }: { onLogout: () => void }) {
  const { t } = useT();
  const [grants, setGrants] = useState<string[] | null>(null);
  const [grantError, setGrantError] = useState(false);
  useEffect(() => {
    let alive = true;
    api.authContext()
      .then((c) => { if (alive) setGrants(c.permissions ?? []); })
      .catch(() => { if (alive) setGrantError(true); });
    return () => { alive = false; };
  }, []);
  if (grantError) return <div className="login-wrap"><div className="login-error" role="alert">{t('common.unexpected_error')}</div></div>;
  if (!grants) return <div className="login-wrap"><p className="login-sub">{t('login.loading_permissions')}</p></div>;
  if (grants.length === 0) {
    return (
      <div className="login-wrap">
        <div className="login-card">
          <div className="login-brand">{t('app.name')}</div>
          <p className="login-info" role="status">{t('auth.pending_access')}</p>
          <button type="button" className="logout-btn" onClick={onLogout}>{t('nav.logout')}</button>
        </div>
      </div>
    );
  }
  return <Workspace grants={grants} onLogout={onLogout} />;
}

function Workspace({ grants, onLogout }: { grants: string[]; onLogout: () => void }) {
  const { t } = useT();
  const [chosen, setTab] = useState<Tab>('dashboard');
  // Menü yalnızca izin verilen sekmeleri gösterir; seçili sekme izinli değilse ilk izinli sekmeye düşer.
  const visibleSections = NAV_SECTIONS
    .map((section) => ({ ...section, tabs: section.tabs.filter((k) => can(grants, TAB_PERMISSION[k])) }))
    .filter((section) => section.tabs.length > 0);
  const allowedTabs = visibleSections.flatMap((section) => section.tabs);
  const tab: Tab = allowedTabs.includes(chosen) || allowedTabs.length === 0 ? chosen : allowedTabs[0];
  const NAV = visibleSections;
  const [error, setError] = useState<string | null>(null);
  // Açık/kapalı durumu: kullanıcı ne seçtiyse o; seçmediyse aktif sekmenin grubu açık.
  const [openGroups, setOpenGroups] = useState<Record<string, boolean>>({});
  const isGroupOpen = (key: string, tabs: Tab[]) => openGroups[key] ?? tabs.includes(tab);

  return (
    <div className="shell">
      <aside className="sidebar">
        <div className="brand">{t('app.name')}</div>
        {NAV.map((section) => {
          const open = section.label ? isGroupOpen(section.key, section.tabs) : true;
          return (
            <div key={section.key} className="nav-section">
              {section.label && (
                <button type="button" className={`nav-group-toggle${open ? ' open' : ''}`}
                  aria-expanded={open} aria-controls={`nav-${section.key}`}
                  onClick={() => setOpenGroups({ ...openGroups, [section.key]: !open })}>
                  {section.icon && <Icon name={section.icon} />}
                  <span className="nav-group-label">{t(section.label)}</span>
                  <span className="nav-chevron" aria-hidden="true">›</span>
                </button>
              )}
              <div id={`nav-${section.key}`} className="nav-items" hidden={section.label ? !open : false}>
                  {section.tabs.map((key) => (
                    <button key={key} className={tab === key ? 'nav active' : 'nav'}
                      aria-current={tab === key ? 'page' : undefined} onClick={() => setTab(key)}>
                      <Icon name={TAB_ICON[key]} />
                      <span>{t(TAB_LABEL[key])}</span>
                    </button>
                  ))}
              </div>
            </div>
          );
        })}
      </aside>
      <main className="content">
        <header className="topbar">
          <Notifications onError={setError} />
          <LanguageSelect className="lang-select light" />
          <button type="button" className="logout-btn" onClick={onLogout}>{t('nav.logout')}</button>
        </header>
        {error && (
          <button type="button" className="error" role="alert" onClick={() => setError(null)}>{error}</button>
        )}
        {tab === 'dashboard' && <Dashboard onError={setError} />}
        {tab === 'invoices' && <Invoices onError={setError} />}
        {tab === 'customers' && <Customers onError={setError} />}
        {tab === 'quotes' && <QuotesPage onError={setError} />}
        {tab === 'cash' && <CashPage onError={setError} />}
        {tab === 'templates' && <TemplatesPage onError={setError} />}
        {tab === 'sales-report' && <SalesReportPage onError={setError} />}
        {tab === 'collections-report' && <CollectionsReportPage onError={setError} />}
        {tab === 'income-report' && <IncomeExpenseReportPage onError={setError} />}
        {tab === 'reports' && <Reports onError={setError} />}
        {tab === 'settings' && <Settings onError={setError} />}
        {(STOCK_TABS as Tab[]).includes(tab) && (
          <StockScreen key={tab} page={tab as StockPage} onError={setError} />
        )}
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
          <BarChart
            data={weekly}
            colors={['var(--neg)']}
            legend={[t('dashboard.legend_expected')]}
            fmt={money}
            ariaLabel={t('dashboard.panel_collections')}
            width={1000}
          />
        </div>

        <div className="card">
          <div className="card-head"><h2>{t('dashboard.panel_monthly')}</h2></div>
          <BarChart
            data={monthly}
            colors={['#2F5DA8', 'var(--pos)']}
            legend={[t('dashboard.legend_invoiced'), t('dashboard.legend_collected')]}
            fmt={money}
            ariaLabel={t('dashboard.panel_monthly')}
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

/** Rounded-corner grouped bar chart drawn in SVG. Values are scaled to the largest bar. */
function BarChart({ data, colors, legend, fmt, ariaLabel, width = 640 }: {
  data: Bucket[]; colors: string[]; legend: string[]; fmt: (n: number) => string; ariaLabel: string; width?: number;
}) {
  const W = width, H = 220, pad = { l: 8, r: 8, t: 12, b: 30 };
  const max = Math.max(1, ...data.flatMap((d) => d.series));
  const innerW = W - pad.l - pad.r;
  const innerH = H - pad.t - pad.b;
  const group = innerW / data.length;
  const barW = Math.min(22, (group * 0.7) / colors.length);
  return (
    <figure className="chart">
      <div className="chart-scroll">
      <svg viewBox={`0 0 ${W} ${H}`} role="img" aria-label={ariaLabel}>
        {data.map((d, i) => {
          const cx = pad.l + i * group + group / 2;
          const x0 = cx - (barW * colors.length) / 2;
          return (
            <g key={i}>
              {d.series.map((v, s) => {
                const h = (v / max) * innerH;
                return (
                  <rect key={s} x={x0 + s * barW} y={pad.t + innerH - h} width={barW - 3}
                    height={Math.max(h, 0)} rx={7} fill={colors[s]}>
                    <title>{`${d.label}: ${fmt(v)}`}</title>
                  </rect>
                );
              })}
              <text x={cx} y={H - 9} textAnchor="middle" className="axis">{d.label}</text>
            </g>
          );
        })}
      </svg>
      </div>
      <figcaption className="legend">
        {legend.map((l, i) => (
          <span key={l}><i style={{ background: colors[i] }} />{l}</span>
        ))}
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

const CUSTOMER_FIELDS = [
  { key: 'name', label: 'customers.field_name' },
  { key: 'email', label: 'customers.field_email' },
  { key: 'shipState', label: 'customers.field_ship_state' },
  { key: 'shipCity', label: 'customers.field_ship_city' },
  { key: 'shipZip', label: 'customers.field_ship_zip' },
  { key: 'exemptionCertificate', label: 'customers.field_exemption' },
] as const;

function Customers({ onError }: Props) {
  const { t } = useT();
  const fail = useFail(onError);
  const [customers, setCustomers] = useState<Customer[]>([]);
  const [form, setForm] = useState({ name: '', email: '', shipState: '', shipCity: '', shipZip: '', exemptionCertificate: '' });

  const reload = () => api.customers().then(setCustomers).catch(fail);
  useEffect(() => { reload(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  return (
    <section>
      <h1>{t('customers.title')}</h1>
      <div className="form">
        {CUSTOMER_FIELDS.map((f) => (
          <label key={f.key}>{t(f.label)}
            <input value={form[f.key]} onChange={(e) => setForm({ ...form, [f.key]: e.target.value })} />
          </label>
        ))}
        <button className="primary" disabled={!form.name} onClick={() =>
          api.createCustomer(form).then(() => { setForm({ ...form, name: '' }); reload(); }).catch(fail)}>
          {t('customers.add')}
        </button>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('customers.col_name')}</th>
            <th>{t('customers.col_email')}</th>
            <th>{t('customers.col_ship_state')}</th>
            <th>{t('customers.col_exempt')}</th>
          </tr>
        </thead>
        <tbody>
          {customers.map((c) => (
            <tr key={c.id}>
              <td>{c.name}</td>
              <td>{c.email}</td>
              <td>{c.shipState ?? t('common.none')}</td>
              <td>{c.exemptionCertificate ? t('common.on_file') : t('common.none')}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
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
