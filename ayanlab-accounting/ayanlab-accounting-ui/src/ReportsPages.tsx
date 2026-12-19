import { useEffect, useState } from 'react';
import { api, CollectionsReport, IncomeExpenseReport, SalesReport } from './api';
import { useT } from './i18n/locale';

type Props = { onError: (msg: string) => void };

const todayIso = () => new Date().toISOString().slice(0, 10);
const daysAgoIso = (n: number) => new Date(Date.now() - n * 86400000).toISOString().slice(0, 10);
const yearStartIso = () => `${new Date().getFullYear()}-01-01`;
const monthStartIso = () => `${new Date().toISOString().slice(0, 7)}-01`;

/** Ortak dönem seçici: GÜN / HAFTA / AY / YIL ve elle tarih aralığı. */
function PeriodBar({ from, to, setFrom, setTo }: {
  from: string; to: string; setFrom: (v: string) => void; setTo: (v: string) => void;
}) {
  const { t } = useT();
  const choose = (kind: 'day' | 'week' | 'month' | 'year') => {
    setTo(todayIso());
    setFrom(kind === 'day' ? todayIso() : kind === 'week' ? daysAgoIso(6) : kind === 'month' ? monthStartIso() : yearStartIso());
  };
  return (
    <div className="row">
      <button onClick={() => choose('day')}>{t('cash.period_day')}</button>
      <button onClick={() => choose('week')}>{t('cash.period_week')}</button>
      <button onClick={() => choose('month')}>{t('cash.period_month')}</button>
      <button onClick={() => choose('year')}>{t('cash.period_year')}</button>
      <label>{t('reports.from')}<input type="date" value={from} onChange={(e) => setFrom(e.target.value)} /></label>
      <label>{t('reports.to')}<input type="date" value={to} onChange={(e) => setTo(e.target.value)} /></label>
    </div>
  );
}

/** Satış raporu: dönemdeki faturalar, vergiler dahil / hariç geçişi. */
export function SalesReportPage({ onError }: Props) {
  const { t, money, date } = useT();
  const [from, setFrom] = useState(monthStartIso());
  const [to, setTo] = useState(todayIso());
  const [includeTax, setIncludeTax] = useState(true);
  const [report, setReport] = useState<SalesReport | null>(null);

  useEffect(() => {
    api.salesReport(from, to).then(setReport)
      .catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps

  const amount = (subtotal: number, total: number) => (includeTax ? total : subtotal);
  return (
    <section>
      <h1>{t('sales_report.title')}</h1>
      <PeriodBar from={from} to={to} setFrom={setFrom} setTo={setTo} />
      <div className="row">
        <button className={includeTax ? 'primary' : ''} onClick={() => setIncludeTax(true)}>{t('sales_report.with_tax')}</button>
        <button className={!includeTax ? 'primary' : ''} onClick={() => setIncludeTax(false)}>{t('sales_report.without_tax')}</button>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('invoices.col_number')}</th>
            <th>{t('invoices.col_date')}</th>
            <th>{t('quotes.col_customer')}</th>
            <th>{t('invoices.col_status')}</th>
            <th>{t('sales_report.col_amount')}</th>
          </tr>
        </thead>
        <tbody>
          {(report?.rows ?? []).map((r) => (
            <tr key={r.id}>
              <td>{r.number}</td>
              <td>{date(r.issueDate)}</td>
              <td>{r.customer}</td>
              <td><span className={`badge ${r.status.toLowerCase()}`}>{t(`status.${r.status}`)}</span></td>
              <td>{money(amount(r.subtotal, r.total))}</td>
            </tr>
          ))}
          {(report?.rows ?? []).length === 0 && <tr><td colSpan={5}>{t('sales_report.empty')}</td></tr>}
        </tbody>
        {report && (
          <tfoot>
            <tr>
              <th colSpan={4}>{t('sales_report.total')}</th>
              <th>{money(includeTax ? report.totals.total : report.totals.subtotal)}</th>
            </tr>
          </tfoot>
        )}
      </table></div>
    </section>
  );
}

/** Tahsilat raporu: vadesine göre yaşlandırılmış ödenmemiş bakiyeler. */
export function CollectionsReportPage({ onError }: Props) {
  const { t, money } = useT();
  const [from, setFrom] = useState(yearStartIso());
  const [to, setTo] = useState(todayIso());
  const [report, setReport] = useState<CollectionsReport | null>(null);

  useEffect(() => {
    api.collectionsReport(from, to).then(setReport)
      .catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps

  const label = (key: string) => t(`collections.bucket_${key}`);
  return (
    <section>
      <h1>{t('collections.title')}</h1>
      <PeriodBar from={from} to={to} setFrom={setFrom} setTo={setTo} />
      <div className="kpis">
        <div className="kpi"><span>{t('collections.unplanned')}</span><strong>{money(report?.unplanned ?? 0)}</strong></div>
        <div className="kpi"><span>{t('collections.overdue')}</span><strong>{money(report?.overdue ?? 0)}</strong></div>
        <div className="kpi"><span>{t('collections.collected')}</span><strong>{money(report?.collected ?? 0)}</strong></div>
        <div className="kpi"><span>{t('collections.avg_overdue')}</span><strong>{report?.averageOverdueDays ?? 0} {t('collections.days')}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('collections.col_bucket')}</th>
            <th>{t('collections.col_count')}</th>
            <th>{t('collections.col_amount')}</th>
          </tr>
        </thead>
        <tbody>
          {(report?.buckets ?? []).map((b) => (
            <tr key={b.key}>
              <td>{label(b.key)}</td>
              <td>{b.count}</td>
              <td>{money(b.amount)}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
    </section>
  );
}

/** Gelir-gider raporu: gelir ve tahsilat; gider modülü henüz olmadığı için gider açıkça belirtilir. */
export function IncomeExpenseReportPage({ onError }: Props) {
  const { t, money } = useT();
  const [from, setFrom] = useState(monthStartIso());
  const [to, setTo] = useState(todayIso());
  const [report, setReport] = useState<IncomeExpenseReport | null>(null);

  useEffect(() => {
    api.incomeExpenseReport(from, to).then(setReport)
      .catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps

  return (
    <section>
      <h1>{t('income_report.title')}</h1>
      <PeriodBar from={from} to={to} setFrom={setFrom} setTo={setTo} />
      <div className="kpis">
        <div className="kpi"><span>{t('income_report.income')}</span><strong>{money(report?.income ?? 0)}</strong></div>
        <div className="kpi"><span>{t('income_report.collected')}</span><strong>{money(report?.collected ?? 0)}</strong></div>
        <div className="kpi"><span>{t('income_report.expenses')}</span><strong>{report?.expensesAvailable ? money(report.expenses) : '—'}</strong></div>
      </div>
      {!report?.expensesAvailable && <p className="note">{t('income_report.no_expense_module')}</p>}
    </section>
  );
}
