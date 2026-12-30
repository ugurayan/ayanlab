import { useEffect, useState } from 'react';
import { api, CashAccount, CashReport } from './api';
import { useT } from './i18n/locale';
import { CashMovements } from './FinancePages';

type Props = { onError: (msg: string) => void };

const todayIso = () => new Date().toISOString().slice(0, 10);
const daysAgoIso = (n: number) => new Date(Date.now() - n * 86400000).toISOString().slice(0, 10);
const yearStartIso = () => `${new Date().getFullYear()}-01-01`;
const monthStartIso = () => `${new Date().toISOString().slice(0, 7)}-01`;

type Period = 'day' | 'week' | 'month' | 'year';

const EMPTY: Omit<CashAccount, 'id' | 'active'> = {
  name: '', accountType: 'CASH', currency: 'USD', openingBalance: 0, openingBalanceDate: todayIso(),
};

/** Kasa ve bankalar: hesap listesi, yeni hesap formu ve dönem bazlı nakit raporu. */
export function CashPage({ onError }: Props) {
  const { t, money, date } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [accounts, setAccounts] = useState<CashAccount[]>([]);
  const [form, setForm] = useState(EMPTY);
  const [period, setPeriod] = useState<Period>('month');
  const [from, setFrom] = useState(monthStartIso());
  const [to, setTo] = useState(todayIso());
  const [report, setReport] = useState<CashReport | null>(null);

  const loadAccounts = () => api.cashAccounts().then(setAccounts).catch(fail);
  const loadReport = (f = from, tt = to) => api.cashReport(f, tt).then(setReport).catch(fail);

  useEffect(() => { loadAccounts(); }, []); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => { loadReport(); }, [from, to]); // eslint-disable-line react-hooks/exhaustive-deps

  const choosePeriod = (p: Period) => {
    setPeriod(p);
    setTo(todayIso());
    setFrom(p === 'day' ? todayIso() : p === 'week' ? daysAgoIso(6) : p === 'month' ? monthStartIso() : yearStartIso());
  };

  const save = () => api.createCashAccount(form)
    .then(() => { setForm({ ...EMPTY, accountType: form.accountType }); loadAccounts(); loadReport(); })
    .catch(fail);

  const toggleActive = (a: CashAccount) => api.updateCashAccount(a.id, {
    name: a.name, accountType: a.accountType, currency: a.currency, openingBalance: a.openingBalance,
    openingBalanceDate: a.openingBalanceDate, active: !a.active,
  }).then(loadAccounts).catch(fail);

  const periods: [Period, string][] = [['day', 'cash.period_day'], ['week', 'cash.period_week'],
    ['month', 'cash.period_month'], ['year', 'cash.period_year']];

  return (
    <section>
      <h1>{t('cash.title')}</h1>

      <h2>{t('cash.report_title')}</h2>
      <div className="row">
        {periods.map(([key, label]) => (
          <button key={key} className={period === key ? 'primary' : ''} onClick={() => choosePeriod(key)}>
            {t(label)}
          </button>
        ))}
        <label>{t('reports.from')}<input type="date" value={from} onChange={(e) => { setPeriod('month'); setFrom(e.target.value); }} /></label>
        <label>{t('reports.to')}<input type="date" value={to} onChange={(e) => { setPeriod('month'); setTo(e.target.value); }} /></label>
      </div>
      <div className="kpis">
        <div className="kpi"><span>{t('cash.total_inflow')}</span><strong>{money(report?.totalInflow ?? 0)}</strong></div>
        <div className="kpi"><span>{t('cash.total_balance')}</span><strong>{money(report?.totalBalance ?? 0)}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('cash.col_name')}</th>
            <th>{t('cash.col_type')}</th>
            <th>{t('cash.col_inflow')}</th>
            <th>{t('cash.col_balance')}</th>
          </tr>
        </thead>
        <tbody>
          {(report?.rows ?? []).map((r) => (
            <tr key={r.id}>
              <td>{r.name}</td>
              <td>{t(r.accountType === 'BANK' ? 'cash.type_bank' : 'cash.type_cash')}</td>
              <td>{money(r.inflow)}</td>
              <td>{money(r.balance)}</td>
            </tr>
          ))}
          {(report?.rows ?? []).length === 0 && <tr><td colSpan={4}>{t('cash.report_empty')}</td></tr>}
        </tbody>
      </table></div>

      <h2>{t('cash.accounts_title')}</h2>
      <div className="form">
        <label>{t('cash.field_name')}<input value={form.name}
          onChange={(e) => setForm({ ...form, name: e.target.value })} /></label>
        <label>{t('cash.field_type')}
          <select value={form.accountType} onChange={(e) => setForm({ ...form, accountType: e.target.value as 'CASH' | 'BANK' })}>
            <option value="CASH">{t('cash.type_cash')}</option>
            <option value="BANK">{t('cash.type_bank')}</option>
          </select>
        </label>
        <label>{t('cash.field_currency')}<input maxLength={3} value={form.currency}
          onChange={(e) => setForm({ ...form, currency: e.target.value.toUpperCase() })} /></label>
        <label>{t('cash.field_opening_balance')}<input type="number" step="0.01" value={form.openingBalance}
          onChange={(e) => setForm({ ...form, openingBalance: Number(e.target.value) })} /></label>
        <label>{t('cash.field_opening_date')}<input type="date" value={form.openingBalanceDate}
          onChange={(e) => setForm({ ...form, openingBalanceDate: e.target.value })} /></label>
        <button className="primary" disabled={!form.name} onClick={save}>{t('cash.add')}</button>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('cash.col_name')}</th>
            <th>{t('cash.col_type')}</th>
            <th>{t('cash.col_currency')}</th>
            <th>{t('cash.col_opening')}</th>
            <th>{t('cash.col_opening_date')}</th>
            <th>{t('cash.col_active')}</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {accounts.map((a) => (
            <tr key={a.id}>
              <td>{a.name}</td>
              <td>{t(a.accountType === 'BANK' ? 'cash.type_bank' : 'cash.type_cash')}</td>
              <td>{a.currency}</td>
              <td>{money(a.openingBalance)}</td>
              <td>{date(a.openingBalanceDate)}</td>
              <td>{a.active ? t('common.yes') : t('common.no')}</td>
              <td><button onClick={() => toggleActive(a)}>{a.active ? t('cash.deactivate') : t('cash.activate')}</button></td>
            </tr>
          ))}
          {accounts.length === 0 && <tr><td colSpan={7}>{t('cash.empty')}</td></tr>}
        </tbody>
      </table></div>
          <CashMovements accounts={accounts} onChanged={loadReport} onError={onError} />
    </section>
  );
}
