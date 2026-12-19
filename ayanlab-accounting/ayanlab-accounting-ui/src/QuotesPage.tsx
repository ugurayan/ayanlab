import { useEffect, useState } from 'react';
import { api, Customer, Product, Quote, QuoteInput } from './api';
import { useT } from './i18n/locale';

type Props = { onError: (msg: string) => void };
type Line = { productId: string; description: string; quantity: string; unitPrice: string; taxable: boolean };

const todayIso = () => new Date().toISOString().slice(0, 10);
const EMPTY_LINE: Line = { productId: '', description: '', quantity: '1', unitPrice: '', taxable: true };

/** Teklifler: liste, yeni teklif formu, gönder/kabul/reddet ve faturaya dönüştürme. */
export function QuotesPage({ onError }: Props) {
  const { t, money, date } = useT();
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
            <th>{t('quotes.col_total')}</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {quotes.map((q) => (
            <tr key={q.id}>
              <td>{q.number}{q.title ? ` · ${q.title}` : ''}</td>
              <td>{customers.find((c) => c.id === q.customerId)?.name ?? '—'}</td>
              <td>{date(q.issueDate)}</td>
              <td><span className={`badge ${q.status.toLowerCase()}`}>{t(`quotes.status_${q.status}`)}</span></td>
              <td>{money(q.total)}</td>
              <td className="actions">
                {q.status === 'DRAFT' && <button onClick={() => act(q, 'send')}>{t('quotes.send')}</button>}
                {q.status === 'SENT' && <>
                  <button onClick={() => act(q, 'accept')}>{t('quotes.accept')}</button>
                  <button onClick={() => act(q, 'reject')}>{t('quotes.reject')}</button>
                </>}
                {(q.status === 'SENT' || q.status === 'ACCEPTED') &&
                  <button className="primary" onClick={() => convert(q)}>{t('quotes.convert')}</button>}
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

function QuoteForm({ customers, products, onError, onDone, onCancel }: {
  customers: Customer[]; products: Product[]; onError: (m: string) => void; onDone: () => void; onCancel: () => void;
}) {
  const { t, money } = useT();
  const [customerId, setCustomerId] = useState('');
  const [title, setTitle] = useState('');
  const [issueDate, setIssueDate] = useState(todayIso());
  const [validUntil, setValidUntil] = useState('');
  const [conditions, setConditions] = useState('');
  const [lines, setLines] = useState<Line[]>([{ ...EMPTY_LINE }]);

  const update = (i: number, patch: Partial<Line>) =>
    setLines(lines.map((l, idx) => (idx === i ? { ...l, ...patch } : l)));

  const pickProduct = (i: number, id: string) => {
    const p = products.find((x) => String(x.id) === id);
    update(i, { productId: id, unitPrice: p ? String(p.unitPrice) : '', taxable: p ? p.taxable : true });
  };

  const total = lines.reduce((sum, l) => sum + (Number(l.quantity) || 0) * (Number(l.unitPrice) || 0), 0);

  const save = () => {
    const body: QuoteInput = {
      customerId: Number(customerId),
      issueDate,
      validUntil: validUntil || undefined,
      title: title || undefined,
      conditions: conditions || undefined,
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

  return (
    <section>
      <h1>{t('quotes.form_title')}</h1>
      <div className="form">
        <label>{t('quotes.field_customer')}
          <select value={customerId} onChange={(e) => setCustomerId(e.target.value)}>
            <option value="">{t('common.select')}</option>
            {customers.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
          </select>
        </label>
        <label>{t('quotes.field_title')}<input value={title} onChange={(e) => setTitle(e.target.value)} /></label>
        <label>{t('quotes.field_issue_date')}<input type="date" value={issueDate} onChange={(e) => setIssueDate(e.target.value)} /></label>
        <label>{t('quotes.field_valid_until')}<input type="date" value={validUntil} onChange={(e) => setValidUntil(e.target.value)} /></label>
        <label>{t('quotes.field_conditions')}<textarea value={conditions} onChange={(e) => setConditions(e.target.value)} /></label>
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('quotes.col_product')}</th>
            <th>{t('quotes.col_description')}</th>
            <th>{t('quotes.col_qty')}</th>
            <th>{t('quotes.col_unit_price')}</th>
            <th>{t('quotes.col_taxable')}</th>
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
              <td><input type="number" min="0" step="0.001" value={l.quantity} onChange={(e) => update(i, { quantity: e.target.value })} /></td>
              <td><input type="number" min="0" step="0.01" value={l.unitPrice} onChange={(e) => update(i, { unitPrice: e.target.value })} /></td>
              <td><input type="checkbox" checked={l.taxable} onChange={(e) => update(i, { taxable: e.target.checked })} /></td>
              <td>{lines.length > 1 && <button onClick={() => setLines(lines.filter((_, idx) => idx !== i))}>{t('common.remove')}</button>}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
      <div className="row">
        <button onClick={() => setLines([...lines, { ...EMPTY_LINE }])}>{t('quotes.add_line')}</button>
        <strong>{t('quotes.total_estimate')}: {money(total)}</strong>
      </div>
      <div className="row">
        <button onClick={onCancel}>{t('common.cancel')}</button>
        <button className="primary" disabled={!customerId} onClick={save}>{t('quotes.save')}</button>
      </div>
    </section>
  );
}
