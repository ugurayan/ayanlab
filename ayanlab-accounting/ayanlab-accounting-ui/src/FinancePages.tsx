import { FormEvent, useEffect, useMemo, useState } from 'react';
import {
  api, CashAccount, CheckItem, Employee, Expense, ExpenseInput, ExpenseStatus, Supplier, SupplierContact, SupplierInput,
  EmployeeInput, CashTxn, CheckInput,
} from './api';
import { useT } from './i18n/locale';
import { US_STATES } from './usStates';

type Props = { onError: (msg: string) => void };

const todayIso = () => new Date().toISOString().slice(0, 10);
const PAYMENT_METHODS = ['CHECK', 'ACH', 'CARD', 'CASH', 'WIRE', 'OTHER'];

/** Ortak: hata ve hatasız kullanım için küçük yardımcılar. */
function useFail(onError: Props['onError']) {
  const { t } = useT();
  return (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
}

function StatusBadge({ status, label }: { status: string; label: string }) {
  return <span className={`badge status-${status.toLowerCase().replace(/_/g, '-')}`}>{label}</span>;
}

// ---------- Tedarikçiler ----------

const SUPPLIER_EMPTY: SupplierInput = {
  name: '', companyName: '', supplierType: 'BUSINESS', taxId: '', email: '', phone: '', fax: '', addressLine1: '',
  city: '', stateCode: '', postalCode: '', routingNumber: '', accountNumber: '', currencyCode: 'USD', rateType: 'BUY',
  openingBalance: 0, contacts: [],
};

/** Tedarikçi listesi, arama, yeni/düzenleme formu (yetkili kişiler, EIN/SSN, banka bilgisi, fiyat listesi, para birimi). */
export function SuppliersPage({ onError }: Props) {
  const { t, money } = useT();
  const fail = useFail(onError);
  const [rows, setRows] = useState<Supplier[]>([]);
  const [q, setQ] = useState('');
  const [editing, setEditing] = useState<number | null>(null);
  const [form, setForm] = useState<SupplierInput>(SUPPLIER_EMPTY);

  const load = () => api.suppliers(q).then(setRows).catch(fail);
  useEffect(() => { const h = setTimeout(load, 250); return () => clearTimeout(h); }, [q]); // eslint-disable-line react-hooks/exhaustive-deps

  const set = <K extends keyof SupplierInput>(key: K, value: SupplierInput[K]) => setForm((f) => ({ ...f, [key]: value }));
  const setContact = (i: number, patch: Partial<SupplierContact>) =>
    set('contacts', form.contacts.map((c, idx) => (idx === i ? { ...c, ...patch } : c)));

  const edit = (s: Supplier) => {
    setEditing(s.id);
    api.supplier(s.id).then((full) => setForm({
      name: full.name, companyName: full.companyName, supplierType: full.supplierType, taxId: full.taxId,
      email: full.email, phone: full.phone, fax: full.fax, addressLine1: full.addressLine1, city: full.city,
      stateCode: full.stateCode, postalCode: full.postalCode, routingNumber: full.routingNumber,
      accountNumber: full.accountNumber, currencyCode: full.currencyCode, rateType: full.rateType,
      openingBalance: full.openingBalance, contacts: full.contacts ?? [],
    })).catch(fail);
  };

  const save = (e: FormEvent) => {
    e.preventDefault();
    const call = editing ? api.updateSupplier(editing, form) : api.createSupplier(form);
    call.then(() => { setEditing(null); setForm(SUPPLIER_EMPTY); load(); }).catch(fail);
  };

  return (
    <section>
      <div className="page-head">
        <h1>{t('sup.title')}</h1>
        <input className="search" placeholder={t('sup.search')} value={q} onChange={(e) => setQ(e.target.value)} />
      </div>
      <form className="form" onSubmit={save}>
        <h2 className="form-title">{editing ? t('sup.edit') : t('sup.new')}</h2>
        <label>{t('sup.name')}<input required value={form.name} onChange={(e) => set('name', e.target.value)} /></label>
        <label>{t('sup.company_name')}<input value={form.companyName} onChange={(e) => set('companyName', e.target.value)} /></label>
        <label>{t('sup.type')}
          <select value={form.supplierType} onChange={(e) => set('supplierType', e.target.value as SupplierInput['supplierType'])}>
            <option value="BUSINESS">{t('sup.type_business')}</option>
            <option value="INDIVIDUAL">{t('sup.type_individual')}</option>
          </select>
        </label>
        <label>{form.supplierType === 'BUSINESS' ? t('sup.ein') : t('sup.ssn')}
          <input inputMode="numeric" placeholder={form.supplierType === 'BUSINESS' ? '12-3456789' : '123-45-6789'}
            value={form.taxId} onChange={(e) => set('taxId', e.target.value)} />
        </label>
        <label>{t('sup.email')}<input type="email" value={form.email} onChange={(e) => set('email', e.target.value)} /></label>
        <label>{t('sup.phone')}<input value={form.phone} onChange={(e) => set('phone', e.target.value)} /></label>
        <label>{t('sup.fax')}<input value={form.fax} onChange={(e) => set('fax', e.target.value)} /></label>
        <label className="form-wide">{t('sup.address')}<input value={form.addressLine1} onChange={(e) => set('addressLine1', e.target.value)} /></label>
        <label>{t('sup.city')}<input value={form.city} onChange={(e) => set('city', e.target.value)} /></label>
        <label>{t('sup.state')}
          <select value={form.stateCode} onChange={(e) => set('stateCode', e.target.value)}>
            <option value="">—</option>
            {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.code} · {s.name}</option>)}
          </select>
        </label>
        <label>{t('sup.zip')}<input value={form.postalCode} onChange={(e) => set('postalCode', e.target.value)} /></label>
        <label>{t('sup.routing')}<input inputMode="numeric" maxLength={9} value={form.routingNumber} onChange={(e) => set('routingNumber', e.target.value)} /></label>
        <label>{t('sup.account')}<input value={form.accountNumber} onChange={(e) => set('accountNumber', e.target.value)} /></label>
        <label>{t('sup.currency')}<input maxLength={3} value={form.currencyCode} onChange={(e) => set('currencyCode', e.target.value.toUpperCase())} /></label>
        <label>{t('sup.price_list')}
          <select value={form.rateType} onChange={(e) => set('rateType', e.target.value as SupplierInput['rateType'])}>
            <option value="BUY">{t('sup.price_list_buy')}</option>
            <option value="SELL">{t('sup.price_list_sell')}</option>
          </select>
        </label>
        <label>{t('sup.opening_balance')}<input type="number" step="0.01" value={form.openingBalance}
          onChange={(e) => set('openingBalance', Number(e.target.value))} /></label>

        <div className="form-wide">
          <h3 className="sub-title">{t('sup.contacts')}</h3>
          {form.contacts.map((c, i) => (
            <div className="row" key={i}>
              <input placeholder={t('sup.contact_name')} value={c.name} onChange={(e) => setContact(i, { name: e.target.value })} />
              <input placeholder={t('sup.email')} value={c.email} onChange={(e) => setContact(i, { email: e.target.value })} />
              <input placeholder={t('sup.phone')} value={c.phone} onChange={(e) => setContact(i, { phone: e.target.value })} />
              <button type="button" onClick={() => set('contacts', form.contacts.filter((_, idx) => idx !== i))}>{t('common.remove')}</button>
            </div>
          ))}
          <button type="button" onClick={() => set('contacts', [...form.contacts, { name: '', email: '', phone: '', notes: '' }])}>
            {t('sup.add_contact')}
          </button>
        </div>
        <div className="form-wide row">
          <button className="primary" type="submit">{t('common.save')}</button>
          {editing && <button type="button" onClick={() => { setEditing(null); setForm(SUPPLIER_EMPTY); }}>{t('common.cancel')}</button>}
        </div>
      </form>

      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('sup.name')}</th><th>{t('sup.type')}</th><th>{t('sup.ein')}</th><th>{t('sup.phone')}</th>
            <th>{t('sup.city')}</th><th>{t('sup.currency')}</th><th>{t('sup.opening_balance')}</th><th></th>
          </tr>
        </thead>
        <tbody>
          {rows.map((s) => (
            <tr key={s.id}>
              <td>{s.name}{s.companyName ? <small className="muted"> · {s.companyName}</small> : null}</td>
              <td>{s.supplierType === 'BUSINESS' ? t('sup.type_business') : t('sup.type_individual')}</td>
              <td>{s.taxIdMasked || '—'}</td>
              <td>{s.phone || '—'}</td>
              <td>{[s.city, s.stateCode].filter(Boolean).join(', ') || '—'}</td>
              <td>{s.currencyCode}</td>
              <td className="num">{money(s.openingBalance)}</td>
              <td><button onClick={() => edit(s)}>{t('common.edit')}</button></td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={8} className="empty">{t('sup.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

// ---------- Çalışanlar ----------

const EMPLOYEE_EMPTY: EmployeeInput = { fullName: '', email: '', ssn: '', routingNumber: '', accountNumber: '', category: '', active: true };

/** Çalışan listesi ve formu. SSN yalnızca son 4 hane olarak saklanır ve gösterilir. */
export function EmployeesPage({ onError }: Props) {
  const { t } = useT();
  const fail = useFail(onError);
  const [rows, setRows] = useState<Employee[]>([]);
  const [editing, setEditing] = useState<number | null>(null);
  const [form, setForm] = useState<EmployeeInput>(EMPLOYEE_EMPTY);

  const load = () => api.employees().then(setRows).catch(fail);
  useEffect(() => { load(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const set = <K extends keyof EmployeeInput>(key: K, value: EmployeeInput[K]) => setForm((f) => ({ ...f, [key]: value }));

  const edit = (e: Employee) => {
    setEditing(e.id);
    // SSN ve hesap numarası tam değer olarak geri gelmez; boş bırakılırsa mevcut değer korunur.
    setForm({ fullName: e.fullName, email: e.email, ssn: '', routingNumber: e.routingNumber, accountNumber: '',
      category: e.category, active: e.active });
  };

  const save = (ev: FormEvent) => {
    ev.preventDefault();
    const call = editing ? api.updateEmployee(editing, form) : api.createEmployee(form);
    call.then(() => { setEditing(null); setForm(EMPLOYEE_EMPTY); load(); }).catch(fail);
  };

  return (
    <section>
      <h1>{t('emp.title')}</h1>
      <form className="form" onSubmit={save}>
        <h2 className="form-title">{editing ? t('emp.edit') : t('emp.new')}</h2>
        <label>{t('emp.full_name')}<input required value={form.fullName} onChange={(e) => set('fullName', e.target.value)} /></label>
        <label>{t('emp.email')}<input type="email" value={form.email} onChange={(e) => set('email', e.target.value)} /></label>
        <label>{t('emp.ssn')}
          <input inputMode="numeric" placeholder="123-45-6789" value={form.ssn ?? ''} onChange={(e) => set('ssn', e.target.value)} />
          <small className="muted">{t('emp.ssn_hint')}</small>
        </label>
        <label>{t('emp.routing')}<input inputMode="numeric" maxLength={9} value={form.routingNumber} onChange={(e) => set('routingNumber', e.target.value)} /></label>
        <label>{t('emp.account')}<input value={form.accountNumber} onChange={(e) => set('accountNumber', e.target.value)} /></label>
        <label>{t('emp.category')}<input value={form.category} onChange={(e) => set('category', e.target.value)} /></label>
        <label className="check"><input type="checkbox" checked={form.active !== false} onChange={(e) => set('active', e.target.checked)} />{t('emp.active')}</label>
        <div className="form-wide row">
          <button className="primary" type="submit">{t('common.save')}</button>
          {editing && <button type="button" onClick={() => { setEditing(null); setForm(EMPLOYEE_EMPTY); }}>{t('common.cancel')}</button>}
        </div>
      </form>
      <div className="table-wrap"><table>
        <thead><tr><th>{t('emp.full_name')}</th><th>{t('emp.ssn')}</th><th>{t('emp.email')}</th><th>{t('emp.category')}</th><th>{t('emp.account')}</th><th></th></tr></thead>
        <tbody>
          {rows.map((e) => (
            <tr key={e.id}>
              <td>{e.fullName}{!e.active && <small className="muted"> · {t('emp.inactive')}</small>}</td>
              <td>{e.ssnMasked || '—'}</td>
              <td>{e.email || '—'}</td>
              <td>{e.category || '—'}</td>
              <td>{e.accountNumber || '—'}</td>
              <td><button onClick={() => edit(e)}>{t('common.edit')}</button></td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={6} className="empty">{t('emp.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

// ---------- Giderler ----------

const EXPENSE_EMPTY = {
  title: '', supplierId: '', employeeId: '', category: '', tags: '', expenseDate: todayIso(), dueDate: '',
  taxRatePercent: '0', totalIncludingTax: '', paymentStatus: 'UNPAID' as ExpenseStatus,
  payAccountId: '', payMethod: 'CHECK', payDate: todayIso(),
};

/** Giderler: liste, durum filtresi, yeni/düzenleme (tutar KDV dahil), ödeme kaydı ve gider detayı. */
export function ExpensesPage({ onError }: Props) {
  const { t, money, date } = useT();
  const fail = useFail(onError);
  const [rows, setRows] = useState<Expense[]>([]);
  const [suppliers, setSuppliers] = useState<Supplier[]>([]);
  const [employees, setEmployees] = useState<Employee[]>([]);
  const [accounts, setAccounts] = useState<CashAccount[]>([]);
  const [filter, setFilter] = useState<'' | ExpenseStatus>('');
  const [editing, setEditing] = useState<number | null>(null);
  const [selected, setSelected] = useState<Expense | null>(null);
  const [form, setForm] = useState(EXPENSE_EMPTY);
  const [payment, setPayment] = useState({ amount: '', paidOn: todayIso(), method: 'CHECK', accountId: '' });

  const load = () => api.expenses(filter || undefined).then(setRows).catch(fail);
  useEffect(() => { load(); }, [filter]); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => {
    Promise.all([api.suppliers(), api.employees(), api.cashAccounts()])
      .then(([s, e, a]) => { setSuppliers(s); setEmployees(e); setAccounts(a); }).catch(fail);
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const set = <K extends keyof typeof EXPENSE_EMPTY>(key: K, value: (typeof EXPENSE_EMPTY)[K]) =>
    setForm((f) => ({ ...f, [key]: value }));

  const preview = useMemo(() => {
    const total = Number(form.totalIncludingTax) || 0;
    const rate = Number(form.taxRatePercent) || 0;
    const subtotal = rate > 0 ? Math.round((total / (1 + rate / 100)) * 100) / 100 : total;
    return { subtotal, tax: Math.round((total - subtotal) * 100) / 100 };
  }, [form.totalIncludingTax, form.taxRatePercent]);

  const body = (): ExpenseInput => ({
    title: form.title.trim(),
    supplierId: form.supplierId ? Number(form.supplierId) : null,
    employeeId: form.employeeId ? Number(form.employeeId) : null,
    category: form.category,
    tags: form.tags,
    expenseDate: form.expenseDate,
    dueDate: form.dueDate || null,
    taxRatePercent: Number(form.taxRatePercent) || 0,
    totalIncludingTax: Number(form.totalIncludingTax) || 0,
    paymentStatus: form.paymentStatus,
    payment: form.paymentStatus === 'PAID'
      ? { amount: Number(form.totalIncludingTax) || 0, paidOn: form.payDate, method: form.payMethod,
        accountId: form.payAccountId ? Number(form.payAccountId) : null }
      : null,
  });

  const save = (e: FormEvent) => {
    e.preventDefault();
    const call = editing ? api.updateExpense(editing, body()) : api.createExpense(body());
    call.then((saved) => { setEditing(null); setForm(EXPENSE_EMPTY); setSelected(saved); load(); }).catch(fail);
  };

  const edit = (x: Expense) => {
    setEditing(x.id);
    setForm({
      ...EXPENSE_EMPTY, title: x.title, supplierId: x.supplierId ? String(x.supplierId) : '',
      employeeId: x.employeeId ? String(x.employeeId) : '', category: x.category, tags: x.tags,
      expenseDate: x.expenseDate, dueDate: x.dueDate ?? '', taxRatePercent: String(x.taxRatePercent),
      totalIncludingTax: String(x.total), paymentStatus: x.paymentStatus,
    });
  };

  const pay = (e: FormEvent) => {
    e.preventDefault();
    if (!selected) return;
    api.payExpense(selected.id, {
      amount: Number(payment.amount), paidOn: payment.paidOn, method: payment.method,
      accountId: payment.accountId ? Number(payment.accountId) : null,
    }).then((updated) => {
      setSelected(updated);
      setPayment({ amount: '', paidOn: todayIso(), method: 'CHECK', accountId: '' });
      load();
    }).catch(fail);
  };

  const statusLabel = (s: string) => t(`exp.status_${s.toLowerCase()}`);
  const payeeName = (x: Expense) => {
    if (x.supplierId) return suppliers.find((s) => s.id === x.supplierId)?.name ?? '—';
    if (x.employeeId) return employees.find((em) => em.id === x.employeeId)?.fullName ?? '—';
    return '—';
  };

  return (
    <section>
      <div className="page-head">
        <h1>{t('exp.title')}</h1>
        <div className="chip-row" role="group" aria-label={t('exp.filter')}>
          {(['', 'UNPAID', 'PAID', 'EMPLOYEE_PAID'] as const).map((s) => (
            <button key={s || 'ALL'} className={`chip${filter === s ? ' active' : ''}`} onClick={() => setFilter(s)}>
              {s ? statusLabel(s) : t('exp.filter_all')}
            </button>
          ))}
        </div>
      </div>

      <form className="form" onSubmit={save}>
        <h2 className="form-title">{editing ? t('exp.edit') : t('exp.new')}</h2>
        <label className="form-wide">{t('exp.title_field')}<input required value={form.title} onChange={(e) => set('title', e.target.value)} /></label>
        <label>{t('exp.supplier')}
          <select value={form.supplierId} onChange={(e) => { set('supplierId', e.target.value); if (e.target.value) set('employeeId', ''); }}>
            <option value="">—</option>
            {suppliers.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
          </select>
        </label>
        <label>{t('exp.employee')}
          <select value={form.employeeId} onChange={(e) => { set('employeeId', e.target.value); if (e.target.value) set('supplierId', ''); }}>
            <option value="">—</option>
            {employees.map((em) => <option key={em.id} value={em.id}>{em.fullName}</option>)}
          </select>
        </label>
        <label>{t('exp.category')}<input value={form.category} onChange={(e) => set('category', e.target.value)} /></label>
        <label>{t('exp.tags')}<input value={form.tags} onChange={(e) => set('tags', e.target.value)} /></label>
        <label>{t('exp.date')}<input type="date" required value={form.expenseDate} onChange={(e) => set('expenseDate', e.target.value)} /></label>
        <label>{t('exp.due_date')}<input type="date" value={form.dueDate} onChange={(e) => set('dueDate', e.target.value)} /></label>
        <label>{t('exp.total_with_tax')}<input type="number" step="0.01" min="0" required value={form.totalIncludingTax}
          onChange={(e) => set('totalIncludingTax', e.target.value)} /></label>
        <label>{t('exp.tax_rate')}<input type="number" step="0.0001" min="0" max="100" value={form.taxRatePercent}
          onChange={(e) => set('taxRatePercent', e.target.value)} /></label>
        <div className="form-wide preview" role="status">
          {t('exp.preview', { subtotal: money(preview.subtotal), tax: money(preview.tax) })}
        </div>
        <label>{t('exp.payment_status')}
          <select value={form.paymentStatus} onChange={(e) => set('paymentStatus', e.target.value as ExpenseStatus)}>
            <option value="UNPAID">{statusLabel('UNPAID')}</option>
            <option value="PAID">{statusLabel('PAID')}</option>
            <option value="EMPLOYEE_PAID">{statusLabel('EMPLOYEE_PAID')}</option>
          </select>
        </label>
        {form.paymentStatus === 'PAID' && (
          <>
            <label>{t('exp.pay_account')}
              <select value={form.payAccountId} onChange={(e) => set('payAccountId', e.target.value)}>
                <option value="">—</option>
                {accounts.map((a) => <option key={a.id} value={a.id}>{a.name}</option>)}
              </select>
            </label>
            <label>{t('exp.pay_method')}
              <select value={form.payMethod} onChange={(e) => set('payMethod', e.target.value)}>
                {PAYMENT_METHODS.map((m) => <option key={m} value={m}>{m}</option>)}
              </select>
            </label>
            <label>{t('exp.pay_date')}<input type="date" value={form.payDate} onChange={(e) => set('payDate', e.target.value)} /></label>
          </>
        )}
        <div className="form-wide row">
          <button className="primary" type="submit">{t('common.save')}</button>
          {editing && <button type="button" onClick={() => { setEditing(null); setForm(EXPENSE_EMPTY); }}>{t('common.cancel')}</button>}
        </div>
      </form>

      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('exp.number')}</th><th>{t('exp.date')}</th><th>{t('exp.due_date')}</th><th>{t('exp.title_field')}</th>
            <th>{t('exp.payee')}</th><th>{t('exp.category')}</th><th>{t('exp.total')}</th><th>{t('exp.open')}</th><th>{t('exp.status')}</th><th></th>
          </tr>
        </thead>
        <tbody>
          {rows.map((x) => (
            <tr key={x.id} className={selected?.id === x.id ? 'row-selected' : ''}>
              <td>{x.number}</td>
              <td>{date(x.expenseDate)}</td>
              <td>{x.dueDate ? date(x.dueDate) : '—'}</td>
              <td><button className="link" onClick={() => setSelected(x)}>{x.title}</button></td>
              <td>{payeeName(x)}</td>
              <td>{x.category || '—'}</td>
              <td className="num">{money(x.total)}</td>
              <td className="num">{money(x.amountDue)}</td>
              <td><StatusBadge status={x.paymentStatus} label={statusLabel(x.paymentStatus)} /></td>
              <td><button onClick={() => edit(x)}>{t('common.edit')}</button></td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={10} className="empty">{t('exp.empty')}</td></tr>}
        </tbody>
      </table></div>

      {selected && (
        <div className="card">
          <div className="card-head">
            <h2>{selected.title} <small className="muted">{selected.number}</small></h2>
            <StatusBadge status={selected.paymentStatus} label={statusLabel(selected.paymentStatus)} />
          </div>
          <div className="kpis">
            <div className="kpi"><span>{t('exp.subtotal')}</span><strong>{money(selected.subtotal)}</strong></div>
            <div className="kpi"><span>{t('exp.tax')}</span><strong>{money(selected.taxAmount)}</strong></div>
            <div className="kpi"><span>{t('exp.total')}</span><strong>{money(selected.total)}</strong></div>
            <div className="kpi"><span>{t('exp.open')}</span><strong>{money(selected.amountDue)}</strong></div>
          </div>
          <h3 className="sub-title">{t('exp.payments')}</h3>
          <ul className="plain-list">
            {(selected.payments ?? []).map((p, i) => (
              <li key={i}>{date(p.paidOn)} · {money(p.amount)} · {p.method}</li>
            ))}
            {(selected.payments ?? []).length === 0 && <li className="muted">{t('exp.no_payments')}</li>}
          </ul>
          {selected.paymentStatus !== 'PAID' && selected.amountDue > 0 && (
            <form className="form" onSubmit={pay}>
              <label>{t('exp.pay_amount')}<input type="number" step="0.01" min="0.01" required value={payment.amount}
                placeholder={String(selected.amountDue)} onChange={(e) => setPayment({ ...payment, amount: e.target.value })} /></label>
              <label>{t('exp.pay_date')}<input type="date" value={payment.paidOn} onChange={(e) => setPayment({ ...payment, paidOn: e.target.value })} /></label>
              <label>{t('exp.pay_method')}
                <select value={payment.method} onChange={(e) => setPayment({ ...payment, method: e.target.value })}>
                  {PAYMENT_METHODS.map((m) => <option key={m} value={m}>{m}</option>)}
                </select>
              </label>
              <label>{t('exp.pay_account')}
                <select value={payment.accountId} onChange={(e) => setPayment({ ...payment, accountId: e.target.value })}>
                  <option value="">—</option>
                  {accounts.map((a) => <option key={a.id} value={a.id}>{a.name}</option>)}
                </select>
              </label>
              <button className="primary" type="submit">{t('exp.record_payment')}</button>
            </form>
          )}
        </div>
      )}
    </section>
  );
}

// ---------- Çekler ----------

const CHECK_EMPTY: CheckInput = { direction: 'RECEIVED', checkNumber: '', bankName: '', partyName: '', amount: 0, dueDate: todayIso(), accountId: null };

/** Alınan / verilen çekler. Tahsil (CLEARED) kasa veya bankaya yazılır; karşılıksız (BOUNCED) yazılmaz. */
export function ChecksPage({ onError }: Props) {
  const { t, money, date } = useT();
  const fail = useFail(onError);
  const [direction, setDirection] = useState<'RECEIVED' | 'ISSUED'>('RECEIVED');
  const [rows, setRows] = useState<CheckItem[]>([]);
  const [accounts, setAccounts] = useState<CashAccount[]>([]);
  const [form, setForm] = useState<CheckInput>(CHECK_EMPTY);
  const [settleAccount, setSettleAccount] = useState<Record<number, string>>({});

  const load = () => api.checks(direction).then(setRows).catch(fail);
  useEffect(() => { load(); }, [direction]); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => { api.cashAccounts().then(setAccounts).catch(fail); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const save = (e: FormEvent) => {
    e.preventDefault();
    api.createCheck({ ...form, direction, accountId: form.accountId || null })
      .then(() => { setForm({ ...CHECK_EMPTY, direction }); load(); }).catch(fail);
  };

  const settle = (c: CheckItem, status: 'CLEARED' | 'BOUNCED') => {
    const accountId = settleAccount[c.id] ? Number(settleAccount[c.id]) : c.accountId ?? undefined;
    if (status === 'CLEARED' && !accountId) {
      fail(new Error(t('chk.choose_account')));
      return;
    }
    api.settleCheck(c.id, { status, clearedOn: todayIso(), accountId }).then(load).catch(fail);
  };

  const statusLabel = (s: string) => t(`chk.status_${s.toLowerCase()}`);

  return (
    <section>
      <div className="page-head">
        <h1>{t('chk.title')}</h1>
        <div className="chip-row" role="group" aria-label={t('chk.direction')}>
          {(['RECEIVED', 'ISSUED'] as const).map((d) => (
            <button key={d} className={`chip${direction === d ? ' active' : ''}`} onClick={() => { setDirection(d); setForm({ ...CHECK_EMPTY, direction: d }); }}>
              {t(`chk.dir_${d.toLowerCase()}`)}
            </button>
          ))}
        </div>
      </div>
      <form className="form" onSubmit={save}>
        <label>{t('chk.number')}<input required value={form.checkNumber} onChange={(e) => setForm({ ...form, checkNumber: e.target.value })} /></label>
        <label>{t('chk.bank')}<input value={form.bankName} onChange={(e) => setForm({ ...form, bankName: e.target.value })} /></label>
        <label>{direction === 'RECEIVED' ? t('chk.from') : t('chk.to')}<input value={form.partyName} onChange={(e) => setForm({ ...form, partyName: e.target.value })} /></label>
        <label>{t('chk.amount')}<input type="number" step="0.01" min="0.01" required value={form.amount || ''} onChange={(e) => setForm({ ...form, amount: Number(e.target.value) })} /></label>
        <label>{t('chk.due_date')}<input type="date" required value={form.dueDate} onChange={(e) => setForm({ ...form, dueDate: e.target.value })} /></label>
        <label>{t('chk.account')}
          <select value={form.accountId ?? ''} onChange={(e) => setForm({ ...form, accountId: e.target.value ? Number(e.target.value) : null })}>
            <option value="">—</option>
            {accounts.map((a) => <option key={a.id} value={a.id}>{a.name}</option>)}
          </select>
        </label>
        <button className="primary" type="submit">{t('chk.add')}</button>
      </form>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('chk.number')}</th><th>{direction === 'RECEIVED' ? t('chk.from') : t('chk.to')}</th><th>{t('chk.bank')}</th>
            <th>{t('chk.due_date')}</th><th>{t('chk.amount')}</th><th>{t('chk.status')}</th><th>{t('chk.actions')}</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((c) => (
            <tr key={c.id}>
              <td>{c.checkNumber}</td>
              <td>{c.partyName || '—'}</td>
              <td>{c.bankName || '—'}</td>
              <td>{date(c.dueDate)}</td>
              <td className="num">{money(c.amount)}</td>
              <td><StatusBadge status={c.status} label={statusLabel(c.status)} />
                {c.clearedOn && <small className="muted"> {date(c.clearedOn)}</small>}</td>
              <td>
                {c.status === 'PENDING' && (
                  <div className="row">
                    <select aria-label={t('chk.account')} value={settleAccount[c.id] ?? String(c.accountId ?? '')}
                      onChange={(e) => setSettleAccount({ ...settleAccount, [c.id]: e.target.value })}>
                      <option value="">—</option>
                      {accounts.map((a) => <option key={a.id} value={a.id}>{a.name}</option>)}
                    </select>
                    <button className="primary" onClick={() => settle(c, 'CLEARED')}>{t('chk.clear')}</button>
                    <button onClick={() => settle(c, 'BOUNCED')}>{t('chk.bounce')}</button>
                  </div>
                )}
              </td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={7} className="empty">{t('chk.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

// ---------- Kasa ve bankalar: manuel hareketler (CashPage içinde kullanılır) ----------

/** Seçilen hesabın manuel giriş/çıkış hareketleri ve yeni hareket formu. */
export function CashMovements({ accounts, onChanged, onError }: { accounts: CashAccount[]; onChanged: () => void; onError: Props['onError'] }) {
  const { t, money, date } = useT();
  const fail = useFail(onError);
  const [accountId, setAccountId] = useState<number | null>(null);
  const [rows, setRows] = useState<CashTxn[]>([]);
  const [form, setForm] = useState({ direction: 'IN' as 'IN' | 'OUT', amount: '', txnDate: todayIso(), description: '' });

  useEffect(() => {
    if (accountId === null && accounts.length > 0) setAccountId(accounts[0].id);
  }, [accounts, accountId]);

  const load = () => {
    if (accountId === null) return;
    api.cashTransactions(accountId).then(setRows).catch(fail);
  };
  useEffect(() => { load(); }, [accountId]); // eslint-disable-line react-hooks/exhaustive-deps

  const save = (e: FormEvent) => {
    e.preventDefault();
    if (accountId === null) return;
    api.addCashTransaction(accountId, { direction: form.direction, amount: Number(form.amount), txnDate: form.txnDate, description: form.description })
      .then(() => { setForm({ ...form, amount: '', description: '' }); load(); onChanged(); }).catch(fail);
  };

  if (accounts.length === 0) return null;
  return (
    <div className="card">
      <div className="card-head"><h2>{t('cash.movements_title')}</h2></div>
      <form className="form" onSubmit={save}>
        <label>{t('cash.account')}
          <select value={accountId ?? ''} onChange={(e) => setAccountId(Number(e.target.value))}>
            {accounts.map((a) => <option key={a.id} value={a.id}>{a.name}</option>)}
          </select>
        </label>
        <label>{t('cash.direction')}
          <select value={form.direction} onChange={(e) => setForm({ ...form, direction: e.target.value as 'IN' | 'OUT' })}>
            <option value="IN">{t('cash.dir_in')}</option>
            <option value="OUT">{t('cash.dir_out')}</option>
          </select>
        </label>
        <label>{t('cash.amount')}<input type="number" step="0.01" min="0.01" required value={form.amount} onChange={(e) => setForm({ ...form, amount: e.target.value })} /></label>
        <label>{t('cash.date')}<input type="date" required value={form.txnDate} onChange={(e) => setForm({ ...form, txnDate: e.target.value })} /></label>
        <label className="form-wide">{t('cash.description')}<input value={form.description} onChange={(e) => setForm({ ...form, description: e.target.value })} /></label>
        <button className="primary" type="submit">{t('cash.add_movement')}</button>
      </form>
      <div className="table-wrap"><table>
        <thead><tr><th>{t('cash.date')}</th><th>{t('cash.direction')}</th><th>{t('cash.description')}</th><th>{t('cash.amount')}</th></tr></thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.id}>
              <td>{date(r.txnDate)}</td>
              <td><StatusBadge status={r.direction === 'IN' ? 'cleared' : 'bounced'} label={r.direction === 'IN' ? t('cash.dir_in') : t('cash.dir_out')} /></td>
              <td>{r.description || '—'}</td>
              <td className="num">{money(r.amount)}</td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={4} className="empty">{t('cash.no_movements')}</td></tr>}
        </tbody>
      </table></div>
    </div>
  );
}
