import { useEffect, useMemo, useRef, useState } from 'react';
import { api, Customer, Product, Quote, QuoteInput } from './api';
import { CustomerDrawer } from './CustomerDrawer';
import { useT } from './i18n/locale';
import { addDaysIso, CURRENCIES, formatAmount, formatTaxId, formatUsDate } from './money';

type Props = { onError: (msg: string) => void };
type Line = { productId: string; description: string; quantity: string; unitPrice: string; taxable: boolean };

const todayIso = () => new Date().toISOString().slice(0, 10);
const EMPTY_LINE: Line = { productId: '', description: '', quantity: '1', unitPrice: '', taxable: true };
const TERM_DAYS = [0, 7, 14, 30, 60] as const;
const MIN_SEARCH = 3;

/** Teklifler: liste, ABD biçimli yeni teklif formu (müşteri araması, para birimi, vade), gönder/kabul/reddet ve faturaya dönüştürme. */
export function QuotesPage({ onError }: Props) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [quotes, setQuotes] = useState<Quote[]>([]);
  const [customers, setCustomers] = useState<Customer[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [creating, setCreating] = useState(false);

  const reload = () => api.quotes().then(setQuotes).catch(fail);
  useEffect(() => {
    reload();
    api.customers().then(setCustomers).catch(fail);
    api.products().then(setProducts).catch(fail);
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  if (creating) {
    return (
      <QuoteForm customers={customers} products={products} onError={onError}
        onCustomerCreated={(c) => setCustomers((list) => [...list, c])}
        onDone={() => { setCreating(false); reload(); }} onCancel={() => setCreating(false)} />
    );
  }

  const act = (q: Quote, action: 'send' | 'accept' | 'reject') => api.quoteAction(q.id, action).then(reload).catch(fail);
  const convert = (q: Quote) => api.convertQuote(q.id).then(reload).catch(fail);

  return (
    <section>
      <div className="row between">
        <h1>{t('quotes.title')}</h1>
        <button className="primary" onClick={() => setCreating(true)}>{t('quotes.new')}</button>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('quotes.col_number')}</th>
            <th>{t('quotes.col_customer')}</th>
            <th>{t('quotes.col_date')}</th>
            <th>{t('quotes.col_status')}</th>
            <th className="num">{t('quotes.col_total')}</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {quotes.map((q) => (
            <tr key={q.id}>
              <td>{q.number}{q.title ? ` · ${q.title}` : ''}</td>
              <td>{customers.find((c) => c.id === q.customerId)?.name ?? '—'}</td>
              <td>{formatUsDate(q.issueDate)}</td>
              <td><span className={`badge ${q.status.toLowerCase()}`}>{t(`quotes.status_${q.status}`)}</span></td>
              <td className="num">
                {formatAmount(q.total, q.currencyCode)}
                {q.currencyCode !== 'USD' && <div className="note">≈ {formatAmount(q.totalUsd, 'USD')}</div>}
              </td>
              <td className="actions">
                {q.status === 'DRAFT' && <button onClick={() => act(q, 'send')}>{t('quotes.send')}</button>}
                {q.status === 'SENT' && <>
                  <button onClick={() => act(q, 'accept')}>{t('quotes.accept')}</button>
                  <button onClick={() => act(q, 'reject')}>{t('quotes.reject')}</button>
                </>}
                {(q.status === 'SENT' || q.status === 'ACCEPTED') && q.currencyCode === 'USD' &&
                  <button className="primary" onClick={() => convert(q)}>{t('quotes.convert')}</button>}
                {(q.status === 'SENT' || q.status === 'ACCEPTED') && q.currencyCode !== 'USD' &&
                  <span className="note">{t('quotes.convert_usd_only')}</span>}
                {q.status === 'CONVERTED' && <span>{t('quotes.converted_note')}</span>}
              </td>
            </tr>
          ))}
          {quotes.length === 0 && <tr><td colSpan={6}>{t('quotes.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

function QuoteForm({ customers, products, onError, onCustomerCreated, onDone, onCancel }: {
  customers: Customer[]; products: Product[]; onError: (m: string) => void;
  onCustomerCreated: (c: Customer) => void; onDone: () => void; onCancel: () => void;
}) {
  const { t } = useT();
  const [customer, setCustomer] = useState<Customer | null>(null);
  const [query, setQuery] = useState('');
  const [matches, setMatches] = useState<Customer[]>([]);
  const [searching, setSearching] = useState(false);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [drawerName, setDrawerName] = useState('');
  const promptedFor = useRef<string | null>(null);

  const [title, setTitle] = useState('');
  const [issueDate, setIssueDate] = useState(todayIso());
  const [validUntil, setValidUntil] = useState(addDaysIso(todayIso(), 30));
  const [termDays, setTermDays] = useState<number | null>(30);
  const [conditions, setConditions] = useState('');
  const [currency, setCurrency] = useState('USD');
  const [rate, setRate] = useState('');
  const [showFx, setShowFx] = useState(false);
  const [lines, setLines] = useState<Line[]>([{ ...EMPTY_LINE }]);

  // Müşteri araması: en az 3 harf; sonuç yoksa sağdan yeni müşteri paneli açılır.
  useEffect(() => {
    const q = query.trim();
    if (customer || q.length < MIN_SEARCH) {
      setMatches([]);
      setSearching(false);
      return;
    }
    let active = true;
    setSearching(true);
    const handle = setTimeout(() => {
      api.customers(q).then((rows) => {
        if (!active) return;
        setMatches(rows);
        setSearching(false);
        if (rows.length === 0 && promptedFor.current !== q.toLowerCase()) {
          promptedFor.current = q.toLowerCase();
          setDrawerName(q);
          setDrawerOpen(true);
        }
      }).catch((e) => { if (active) { setSearching(false); onError(e instanceof Error ? e.message : String(e)); } });
    }, 250);
    return () => { active = false; clearTimeout(handle); };
  }, [query, customer]); // eslint-disable-line react-hooks/exhaustive-deps

  const pickCustomer = (c: Customer) => {
    setCustomer(c);
    setQuery(c.name);
    setMatches([]);
    setCurrency(c.currencyCode || 'USD');
    setRate('');
  };

  const clearCustomer = () => {
    setCustomer(null);
    setQuery('');
    promptedFor.current = null;
  };

  const onSavedNew = (c: Customer) => {
    onCustomerCreated(c);
    setDrawerOpen(false);
    pickCustomer(c);
  };

  const setIssue = (iso: string) => {
    setIssueDate(iso);
    if (termDays !== null) setValidUntil(addDaysIso(iso, termDays));
  };
  const applyTerm = (days: number) => {
    setTermDays(days);
    setValidUntil(addDaysIso(issueDate, days));
  };

  const update = (i: number, patch: Partial<Line>) =>
    setLines(lines.map((l, idx) => (idx === i ? { ...l, ...patch } : l)));

  const pickProduct = (i: number, id: string) => {
    const p = products.find((x) => String(x.id) === id);
    update(i, { productId: id, description: p ? p.name : '', unitPrice: p ? String(p.unitPrice) : '', taxable: p ? p.taxable : true });
  };

  const subtotal = useMemo(
    () => lines.reduce((sum, l) => sum + (Number(l.quantity) || 0) * (Number(l.unitPrice) || 0), 0),
    [lines]);
  const rateNum = Number(rate);
  const rateValid = currency === 'USD' || rateNum > 0;
  const canSave = !!customer && rateValid && lines.some((l) => Number(l.quantity) > 0);

  const save = () => {
    const body: QuoteInput = {
      customerId: customer!.id,
      issueDate,
      validUntil: validUntil || undefined,
      title: title || undefined,
      conditions: conditions || undefined,
      currencyCode: currency,
      exchangeRate: currency === 'USD' ? undefined : rateNum,
      lines: lines.map((l) => ({
        productId: l.productId ? Number(l.productId) : undefined,
        description: l.description || undefined,
        quantity: Number(l.quantity),
        unitPrice: l.unitPrice === '' ? undefined : Number(l.unitPrice),
        taxable: l.taxable,
      })),
    };
    api.createQuote(body).then(onDone).catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  };

  const showSearch = !customer;
  const noMatch = showSearch && query.trim().length >= MIN_SEARCH && !searching && matches.length === 0;

  return (
    <section className="quote-form">
      <div className="row between quote-head">
        <h1>{t('quotes.title')} <span className="crumb">› {t('quotes.form_title')}</span></h1>
        <div className="row">
          <button onClick={onCancel}>{t('common.cancel')}</button>
          <button className="primary" disabled={!canSave} onClick={save}>{t('quotes.save')}</button>
        </div>
      </div>

      <div className="card quote-card">
        <div className="quote-row">
          <label className="field-label">{t('quotes.field_title')}</label>
          <input className="wide" value={title} placeholder={t('quote_form.name_placeholder')}
            onChange={(e) => setTitle(e.target.value)} />
        </div>

        <div className="quote-row">
          <label className="field-label">{t('quote_form.customer')}</label>
          <div className="combo">
            {showSearch ? (
              <>
                <input className="wide" value={query} placeholder={t('quote_form.customer_placeholder')}
                  onChange={(e) => setQuery(e.target.value)} aria-autocomplete="list" />
                {query.trim().length >= MIN_SEARCH && matches.length > 0 && (
                  <ul className="combo-list" role="listbox">
                    {matches.map((c) => (
                      <li key={c.id}>
                        <button type="button" role="option" aria-selected={false} onClick={() => pickCustomer(c)}>
                          <strong>{c.name}</strong>
                          <span className="muted">
                            {c.companyName && c.companyName !== c.name ? ` · ${c.companyName}` : ''}
                            {c.taxId ? ` · ${formatTaxId(c.taxId, c.customerType)}` : ''}
                            {c.shipState ? ` · ${c.shipState}` : ''}
                          </span>
                        </button>
                      </li>
                    ))}
                  </ul>
                )}
                <p className="note">
                  {noMatch ? t('quote_form.no_match') : query.trim().length > 0 && query.trim().length < MIN_SEARCH
                    ? t('quote_form.type_more') : t('quote_form.customer_hint')}
                </p>
              </>
            ) : (
              <div className="selected-customer">
                <div>
                  <strong>{customer!.name}</strong>
                  <div className="note">
                    {customer!.customerType === 'BUSINESS' ? t('customer_drawer.type_business') : t('customer_drawer.type_individual')}
                    {customer!.taxId ? ` · ${formatTaxId(customer!.taxId, customer!.customerType)}` : ''}
                    {customer!.shipState ? ` · ${customer!.shipState}` : ''}
                  </div>
                </div>
                <div className="row">
                  <span className="chip">{customer!.currencyCode} · {t(customer!.rateType === 'BUY' ? 'customer_drawer.rate_buy' : 'customer_drawer.rate_sell')}</span>
                  <button onClick={clearCustomer}>{t('quote_form.change_customer')}</button>
                </div>
              </div>
            )}
          </div>
        </div>

        {showSearch && (
          <div className="quote-row">
            <span />
            <button onClick={() => { setDrawerName(query.trim()); setDrawerOpen(true); }}>
              + {t('quote_form.add_new_customer')}
            </button>
          </div>
        )}
      </div>

      <div className="card quote-card">
        <div className="quote-row">
          <label className="field-label">{t('quotes.field_issue_date')}</label>
          <input type="date" value={issueDate} onChange={(e) => setIssue(e.target.value)} />
        </div>

        <div className="quote-row">
          <label className="field-label">{t('quote_form.terms')}</label>
          <div className="seg" role="radiogroup">
            {TERM_DAYS.map((d) => (
              <button key={d} type="button" role="radio" aria-checked={termDays === d}
                className={termDays === d ? 'on' : ''} onClick={() => applyTerm(d)}>
                {d === 0 ? t('quote_form.term_same_day') : t('quote_form.term_days', { days: d })}
              </button>
            ))}
          </div>
        </div>

        <div className="quote-row">
          <label className="field-label">{t('quotes.field_valid_until')}</label>
          <input type="date" value={validUntil} onChange={(e) => { setValidUntil(e.target.value); setTermDays(null); }} />
        </div>

        <div className="quote-row">
          <label className="field-label">{t('quote_form.currency')}</label>
          <div className="stack">
            <div className="row">
              <span className="chip strong">{currency}</span>
              <button type="button" onClick={() => setShowFx((v) => !v)}>{t('quote_form.change_currency')}</button>
            </div>
            {showFx && (
              <div className="row fx">
                <select value={currency} aria-label={t('quote_form.currency')}
                  onChange={(e) => { setCurrency(e.target.value); if (e.target.value === 'USD') setRate(''); }}>
                  {CURRENCIES.map((c) => <option key={c.code} value={c.code}>{c.code} — {c.name}</option>)}
                </select>
                {currency !== 'USD' && (
                  <label className="inline-field">
                    {t('quote_form.exchange_rate', { code: currency })}
                    <input type="number" min="0" step="0.000001" value={rate} placeholder="1.0000"
                      aria-invalid={!rateValid} onChange={(e) => setRate(e.target.value)} />
                  </label>
                )}
              </div>
            )}
            {currency !== 'USD' && !rateValid && <p className="note danger">{t('quote_form.need_rate')}</p>}
          </div>
        </div>

        <div className="quote-row">
          <label className="field-label">{t('quotes.field_conditions')}</label>
          <textarea rows={3} value={conditions} placeholder={t('quote_form.conditions_placeholder')}
            onChange={(e) => setConditions(e.target.value)} />
        </div>
      </div>

      <div className="card quote-card lines-card">
        <div className="table-wrap"><table>
          <thead>
            <tr>
              <th>{t('quotes.col_product')}</th>
              <th>{t('quotes.col_description')}</th>
              <th className="num">{t('quotes.col_qty')}</th>
              <th className="num">{t('quotes.col_unit_price')}</th>
              <th>{t('quotes.col_taxable')}</th>
              <th className="num">{t('quote_form.col_amount')}</th>
              <th />
            </tr>
          </thead>
          <tbody>
            {lines.map((l, i) => (
              <tr key={i}>
                <td>
                  <select value={l.productId} onChange={(e) => pickProduct(i, e.target.value)}>
                    <option value="">{t('common.none')}</option>
                    {products.map((p) => <option key={p.id} value={p.id}>{p.name}</option>)}
                  </select>
                </td>
                <td><input value={l.description} onChange={(e) => update(i, { description: e.target.value })} /></td>
                <td><input className="num-input" type="number" min="0" step="0.001" value={l.quantity}
                  onChange={(e) => update(i, { quantity: e.target.value })} /></td>
                <td><input className="num-input" type="number" min="0" step="0.01" value={l.unitPrice}
                  onChange={(e) => update(i, { unitPrice: e.target.value })} /></td>
                <td><input type="checkbox" checked={l.taxable} onChange={(e) => update(i, { taxable: e.target.checked })} /></td>
                <td className="num">{formatAmount((Number(l.quantity) || 0) * (Number(l.unitPrice) || 0), currency)}</td>
                <td>{lines.length > 1 && <button onClick={() => setLines(lines.filter((_, idx) => idx !== i))}>{t('common.remove')}</button>}</td>
              </tr>
            ))}
          </tbody>
        </table></div>
        <div className="row">
          <button onClick={() => setLines([...lines, { ...EMPTY_LINE }])}>+ {t('quotes.add_line')}</button>
        </div>
      </div>

      <div className="totals-wrap">
        <div className="card totals-card">
          <div className="total-line"><span>{t('quote_form.subtotal')}</span><span>{formatAmount(subtotal, currency)}</span></div>
          <div className="total-line muted"><span>{t('quote_form.tax_note')}</span><span>—</span></div>
          <div className="total-line grand"><span>{t('quotes.total_estimate')}</span><span>{formatAmount(subtotal, currency)}</span></div>
          {currency !== 'USD' && rateValid && rateNum > 0 && (
            <div className="total-line muted"><span>{t('quote_form.usd_equivalent')}</span><span>{formatAmount(subtotal * rateNum, 'USD')}</span></div>
          )}
        </div>
      </div>

      {drawerOpen && (
        <CustomerDrawer
          initialName={drawerName}
          onSaved={onSavedNew}
          onClose={() => setDrawerOpen(false)}
          onError={onError}
        />
      )}
    </section>
  );
}
