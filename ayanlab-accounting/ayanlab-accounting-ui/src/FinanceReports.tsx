import { useEffect, useState } from 'react';
import { api, CashBankReport, CashFlowReport, ExpenseReport, PaymentReport } from './api';
import { useT } from './i18n/locale';

type Props = { onError: (msg: string) => void };

const todayIso = () => new Date().toISOString().slice(0, 10);
const monthStartIso = () => `${new Date().toISOString().slice(0, 7)}-01`;

/** Ortak dönem seçici: başlangıç ve bitiş tarihi. */
function PeriodPicker({ from, to, onFrom, onTo }: { from: string; to: string; onFrom: (v: string) => void; onTo: (v: string) => void }) {
  const { t } = useT();
  return (
    <div className="row">
      <label>{t('reports.from')}<input type="date" value={from} onChange={(e) => onFrom(e.target.value)} /></label>
      <label>{t('reports.to')}<input type="date" value={to} onChange={(e) => onTo(e.target.value)} /></label>
    </div>
  );
}

/** Giderler raporu: kategori bazında toplam, ödenen ve açık tutar. */
export function ExpenseReportPage({ onError }: Props) {
  const { t, money } = useT();
  const [from, setFrom] = useState(monthStartIso());
  const [to, setTo] = useState(todayIso());
  const [report, setReport] = useState<ExpenseReport | null>(null);
  useEffect(() => {
    api.expenseReport(from, to).then(setReport).catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps
  return (
    <section>
      <h1>{t('rpt.expense_title')}</h1>
      <PeriodPicker from={from} to={to} onFrom={setFrom} onTo={setTo} />
      <div className="kpis">
        <div className="kpi"><span>{t('rpt.total')}</span><strong>{money(report?.total ?? 0)}</strong></div>
        <div className="kpi"><span>{t('rpt.open')}</span><strong>{money(report?.open ?? 0)}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead><tr><th>{t('rpt.category')}</th><th>{t('rpt.count')}</th><th>{t('exp.total')}</th><th>{t('rpt.paid')}</th><th>{t('exp.open')}</th></tr></thead>
        <tbody>
          {(report?.rows ?? []).map((r) => (
            <tr key={r.category}>
              <td>{r.category}</td><td>{r.count}</td><td className="num">{money(r.total)}</td>
              <td className="num">{money(r.paid)}</td><td className="num">{money(r.open)}</td>
            </tr>
          ))}
          {(report?.rows ?? []).length === 0 && <tr><td colSpan={5} className="empty">{t('rpt.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

/** Ödemeler raporu: gider ödemeleri yönteme göre. */
export function PaymentReportPage({ onError }: Props) {
  const { t, money } = useT();
  const [from, setFrom] = useState(monthStartIso());
  const [to, setTo] = useState(todayIso());
  const [report, setReport] = useState<PaymentReport | null>(null);
  useEffect(() => {
    api.paymentReport(from, to).then(setReport).catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps
  return (
    <section>
      <h1>{t('rpt.payment_title')}</h1>
      <PeriodPicker from={from} to={to} onFrom={setFrom} onTo={setTo} />
      <div className="kpis">
        <div className="kpi"><span>{t('rpt.total_paid')}</span><strong>{money(report?.total ?? 0)}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead><tr><th>{t('rpt.method')}</th><th>{t('rpt.count')}</th><th>{t('cash.amount')}</th></tr></thead>
        <tbody>
          {(report?.rows ?? []).map((r) => (
            <tr key={r.method}><td>{r.method}</td><td>{r.count}</td><td className="num">{money(r.amount)}</td></tr>
          ))}
          {(report?.rows ?? []).length === 0 && <tr><td colSpan={3} className="empty">{t('rpt.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

/** Kasa / banka raporu: hesap bazında giriş, çıkış, net ve dönem sonu bakiye. */
export function CashBankReportPage({ onError }: Props) {
  const { t, money } = useT();
  const [from, setFrom] = useState(monthStartIso());
  const [to, setTo] = useState(todayIso());
  const [report, setReport] = useState<CashBankReport | null>(null);
  useEffect(() => {
    api.cashBankReport(from, to).then(setReport).catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps
  return (
    <section>
      <h1>{t('rpt.cash_bank_title')}</h1>
      <PeriodPicker from={from} to={to} onFrom={setFrom} onTo={setTo} />
      <div className="kpis">
        <div className="kpi"><span>{t('rpt.inflow')}</span><strong>{money(report?.totalInflow ?? 0)}</strong></div>
        <div className="kpi"><span>{t('rpt.outflow')}</span><strong>{money(report?.totalOutflow ?? 0)}</strong></div>
        <div className="kpi"><span>{t('rpt.net')}</span><strong>{money(report?.netFlow ?? 0)}</strong></div>
        <div className="kpi"><span>{t('cash.total_balance')}</span><strong>{money(report?.totalBalance ?? 0)}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead><tr><th>{t('cash.col_name')}</th><th>{t('cash.col_type')}</th><th>{t('rpt.inflow')}</th><th>{t('rpt.outflow')}</th><th>{t('rpt.net')}</th><th>{t('cash.col_balance')}</th></tr></thead>
        <tbody>
          {(report?.rows ?? []).map((r) => (
            <tr key={r.id}>
              <td>{r.name}</td>
              <td>{r.accountType === 'BANK' ? t('cash.type_bank') : t('cash.type_cash')}</td>
              <td className="num">{money(r.inflow)}</td>
              <td className="num">{money(r.outflow)}</td>
              <td className="num">{money(r.net)}</td>
              <td className="num">{money(r.balance)}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
    </section>
  );
}

/** Nakit akışı: bugünkü bakiye, vadesi geçmiş tutarlar ve 12 haftalık / 12 aylık tahmin. */
export function CashFlowPage({ onError }: Props) {
  const { t, money } = useT();
  const [mode, setMode] = useState<'WEEKS' | 'MONTHS'>('WEEKS');
  const [report, setReport] = useState<CashFlowReport | null>(null);
  useEffect(() => {
    api.cashFlow(mode).then(setReport).catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, [mode]); // eslint-disable-line react-hooks/exhaustive-deps
  return (
    <section>
      <h1>{t('rpt.cash_flow_title')}</h1>
      <div className="chip-row" role="group" aria-label={t('rpt.cash_flow_mode')}>
        <button className={`chip${mode === 'WEEKS' ? ' active' : ''}`} onClick={() => setMode('WEEKS')}>{t('rpt.twelve_weeks')}</button>
        <button className={`chip${mode === 'MONTHS' ? ' active' : ''}`} onClick={() => setMode('MONTHS')}>{t('rpt.twelve_months')}</button>
      </div>
      <div className="kpis">
        <div className="kpi"><span>{t('rpt.today_balance')}</span><strong>{money(report?.todayBalance ?? 0)}</strong></div>
        <div className="kpi"><span>{t('rpt.overdue_receipts')}</span><strong>{money(report?.overdueReceipts ?? 0)}</strong></div>
        <div className="kpi"><span>{t('rpt.overdue_payments')}</span><strong>{money(report?.overduePayments ?? 0)}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead><tr><th>{t('rpt.period')}</th><th>{t('rpt.receipts')}</th><th>{t('rpt.payments')}</th><th>{t('rpt.closing')}</th></tr></thead>
        <tbody>
          {(report?.buckets ?? []).map((b) => (
            <tr key={b.start}>
              <td>{b.label}</td>
              <td className="num">{money(b.receipts)}</td>
              <td className="num">{money(b.payments)}</td>
              <td className={`num${b.closing < 0 ? ' neg' : ''}`}>{money(b.closing)}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
    </section>
  );
}
