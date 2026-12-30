import { FormEvent, useEffect, useState } from 'react';
import {
  api, Customer, DeliveryNote, PriceList, Product, ProductInput, StockMovementRow,
  StockReport, StockTransfer, Warehouse,
} from './api';
import { useT } from './i18n/locale';
import { WarehousesPage } from './Warehouses';
import { TransferApprovalsPage, TransfersPage } from './Transfers';
import { DeliveriesScreen, DeliveryApprovalsPage } from './Deliveries';
import { ProductDetail } from './ProductDetail';

export type StockPage =
  | 'products' | 'warehouses' | 'transfers' | 'transfer-approvals' | 'deliveries-out' | 'deliveries-in' | 'delivery-approvals'
  | 'price-lists' | 'movements' | 'stock-report';

type Props = { onError: (msg: string) => void };
type Line = { productId: string; quantity: string };

const UNITS = ['Each', 'Box', 'Pair', 'Pound', 'Kilogram', 'Liter', 'Hour'];
const METHODS = ['CARRIER', 'COURIER'];

const todayIso = () => new Date().toISOString().slice(0, 10);
const emptyLine = (): Line => ({ productId: '', quantity: '1' });
const optNum = (v: string) => (v.trim() === '' ? undefined : Number(v));
const optText = (v: string) => (v.trim() === '' ? undefined : v.trim());
const toStockLines = (lines: Line[]) =>
  lines.filter((l) => l.productId).map((l) => ({ productId: Number(l.productId), quantity: Number(l.quantity) }));

function useFailStock(onError: Props['onError']) {
  const { t } = useT();
  return (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
}

export function StockScreen({ page, onError, grants }: Props & { page: StockPage; grants: string[] | null }) {
  switch (page) {
    case 'products': return <ProductsPage onError={onError} />;
    case 'warehouses': return <WarehousesPage onError={onError} grants={grants} />;
    case 'transfers': return <TransfersPage onError={onError} grants={grants} />;
    case 'transfer-approvals': return <TransferApprovalsPage onError={onError} grants={grants} />;
    case 'deliveries-out': return <DeliveriesScreen direction="OUT" onError={onError} grants={grants} />;
    case 'deliveries-in': return <DeliveriesScreen direction="IN" onError={onError} grants={grants} />;
    case 'delivery-approvals': return <DeliveryApprovalsPage onError={onError} grants={grants} />;
    case 'price-lists': return <PriceListsPage onError={onError} />;
    case 'movements': return <MovementsPage onError={onError} />;
    case 'stock-report': return <ReportPage onError={onError} />;
  }
}

function WarehouseSelect({ label, value, warehouses, placeholder, onChange }: {
  label: string; value: string; warehouses: Warehouse[]; placeholder: string; onChange: (v: string) => void;
}) {
  return (
    <label>{label}
      <select value={value} onChange={(e) => onChange(e.target.value)}>
        <option value="">{placeholder}</option>
        {warehouses.map((w) => <option key={w.id} value={w.id}>{w.name}</option>)}
      </select>
    </label>
  );
}

function LinesEditor({ lines, products, onChange }: { lines: Line[]; products: Product[]; onChange: (l: Line[]) => void }) {
  const { t } = useT();
  const update = (i: number, patch: Partial<Line>) =>
    onChange(lines.map((l, idx) => (idx === i ? { ...l, ...patch } : l)));
  return (
    <div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('stock.col_product')}</th>
            <th>{t('stock.col_quantity')}</th>
            <th><span className="visually-hidden">{t('common.remove')}</span></th>
          </tr>
        </thead>
        <tbody>
          {lines.map((l, i) => (
            <tr key={i}>
              <td>
                <select aria-label={t('stock.col_product')} value={l.productId}
                  onChange={(e) => update(i, { productId: e.target.value })}>
                  <option value="">{t('stock.choose_product')}</option>
                  {products.map((p) => <option key={p.id} value={p.id}>{p.name}</option>)}
                </select>
              </td>
              <td>
                <input aria-label={t('stock.col_quantity')} type="number" min="0" step="0.001" value={l.quantity}
                  onChange={(e) => update(i, { quantity: e.target.value })} />
              </td>
              <td>
                <button type="button" disabled={lines.length === 1}
                  onClick={() => onChange(lines.filter((_, idx) => idx !== i))}>
                  {t('common.remove')}
                </button>
              </td>
            </tr>
          ))}
        </tbody>
      </table></div>
      <button type="button" onClick={() => onChange([...lines, emptyLine()])}>{t('stock.add_line')}</button>
    </div>
  );
}

// ---------- Hizmet ve Ürünler ----------

function ProductsPage({ onError }: Props) {
  const { t, money } = useT();
  const fail = useFailStock(onError);
  const [products, setProducts] = useState<Product[]>([]);
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [form, setForm] = useState({
    name: '', sku: '', barcode: '', category: '', unit: 'Each', unitPrice: '0', purchasePrice: '0',
    taxable: true, trackStock: true, openingStock: '', openingWarehouseId: '', criticalStock: '', criticalAlert: false,
  });
  const set = <K extends keyof typeof form>(key: K, value: (typeof form)[K]) =>
    setForm((f) => ({ ...f, [key]: value }));

  const [detail, setDetail] = useState<Product | null>(null);
  const reload = () => Promise.all([api.products(), api.warehouses()])
    .then(([p, w]) => { setProducts(p); setWarehouses(w); }).catch(fail);
  useEffect(() => { reload(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const save = (e: FormEvent) => {
    e.preventDefault();
    const body: ProductInput = {
      name: form.name.trim(),
      sku: optText(form.sku),
      barcode: optText(form.barcode),
      category: optText(form.category),
      unit: form.unit,
      unitPrice: Number(form.unitPrice),
      purchasePrice: Number(form.purchasePrice),
      taxable: form.taxable,
      trackStock: form.trackStock,
      criticalStock: form.trackStock ? optNum(form.criticalStock) : undefined,
      criticalAlert: form.trackStock && form.criticalAlert,
      openingStock: form.trackStock ? optNum(form.openingStock) : undefined,
      openingWarehouseId: optNum(form.openingWarehouseId),
    };
    api.createProduct(body)
      .then(() => {
        setForm((f) => ({ ...f, name: '', sku: '', barcode: '', openingStock: '', criticalStock: '' }));
        reload();
      })
      .catch(fail);
  };

  return (
    <section>
      <h1>{t('stock.products_title')}</h1>
      <form className="form" onSubmit={save}>
        <label>{t('products.field_name')}<input value={form.name} onChange={(e) => set('name', e.target.value)} /></label>
        <label>{t('stock.field_sku')}<input value={form.sku} onChange={(e) => set('sku', e.target.value)} /></label>
        <label>{t('stock.field_barcode')}<input value={form.barcode} onChange={(e) => set('barcode', e.target.value)} /></label>
        <label>{t('stock.field_category')}<input value={form.category} onChange={(e) => set('category', e.target.value)} /></label>
        <label>{t('stock.field_unit')}
          <select value={form.unit} onChange={(e) => set('unit', e.target.value)}>
            {UNITS.map((u) => <option key={u} value={u}>{t(`stock.unit_${u.toLowerCase()}`)}</option>)}
          </select>
        </label>
        <label>{t('products.field_unit_price')}<input type="number" step="0.01" min="0" value={form.unitPrice}
          onChange={(e) => set('unitPrice', e.target.value)} /></label>
        <label>{t('stock.field_purchase_price')}<input type="number" step="0.01" min="0" value={form.purchasePrice}
          onChange={(e) => set('purchasePrice', e.target.value)} /></label>
        <label className="check"><input type="checkbox" checked={form.taxable}
          onChange={(e) => set('taxable', e.target.checked)} /> {t('products.field_taxable')}</label>
        <label className="check"><input type="checkbox" checked={form.trackStock}
          onChange={(e) => set('trackStock', e.target.checked)} /> {t('stock.field_track')}</label>
        {form.trackStock && (
          <>
            <label>{t('stock.field_opening_stock')}<input type="number" min="0" step="0.001" value={form.openingStock}
              onChange={(e) => set('openingStock', e.target.value)} /></label>
            <WarehouseSelect label={t('stock.field_opening_warehouse')} value={form.openingWarehouseId}
              warehouses={warehouses} placeholder={t('stock.choose_warehouse')}
              onChange={(v) => set('openingWarehouseId', v)} />
            <label>{t('stock.field_critical')}<input type="number" min="0" step="0.001" value={form.criticalStock}
              onChange={(e) => set('criticalStock', e.target.value)} /></label>
            <label className="check"><input type="checkbox" checked={form.criticalAlert}
              onChange={(e) => set('criticalAlert', e.target.checked)} /> {t('stock.field_critical_alert')}</label>
          </>
        )}
        <button className="primary" type="submit" disabled={!form.name.trim()}>{t('products.add')}</button>
      </form>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('products.col_name')}</th>
            <th>{t('stock.col_sku')}</th>
            <th>{t('stock.field_category')}</th>
            <th>{t('stock.field_unit')}</th>
            <th>{t('products.col_unit_price')}</th>
            <th>{t('stock.field_purchase_price')}</th>
            <th>{t('products.col_taxable')}</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
          {products.map((p) => (
            <tr key={p.id}>
              <td>{p.name}</td>
              <td>{p.sku ?? '—'}</td>
              <td>{p.category ?? '—'}</td>
              <td>{t(`stock.unit_${p.unit.toLowerCase()}`)}</td>
              <td>{money(p.unitPrice)}</td>
              <td>{money(p.purchasePrice)}</td>
              <td>{p.taxable ? t('common.yes') : t('common.no')}</td>
              <td><button onClick={() => setDetail(detail?.id === p.id ? null : p)}>{t('pd.open')}</button></td>
            </tr>
          ))}
        </tbody>
      </table></div>
      {detail && <ProductDetail key={detail.id} product={detail} onError={onError} />}
    </section>
  );
}

// ---------- Depolar ----------

// ---------- Fiyat listeleri ----------

function PriceListsPage({ onError }: Props) {
  const { t } = useT();
  const fail = useFailStock(onError);
  const [rows, setRows] = useState<PriceList[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  // picked: productId -> per-product discount override ('' = use the bulk discount)
  const [form, setForm] = useState({
    name: '', scope: 'ALL', category: '', bulk: '0', picked: {} as Record<string, string>,
  });

  const reload = () => Promise.all([api.priceLists(), api.products()])
    .then(([pl, p]) => { setRows(pl); setProducts(p); }).catch(fail);
  useEffect(() => { reload(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const togglePick = (id: number) => setForm((f) => {
    const picked = { ...f.picked };
    if (String(id) in picked) delete picked[String(id)]; else picked[String(id)] = '';
    return { ...f, picked };
  });
  const setPickDiscount = (id: number, value: string) =>
    setForm((f) => ({ ...f, picked: { ...f.picked, [String(id)]: value } }));

  const selectedCount = Object.keys(form.picked).length;
  const canSave = !!form.name.trim()
    && (form.scope !== 'CATEGORY' || !!form.category.trim())
    && (form.scope !== 'SELECTED' || selectedCount > 0);

  const save = (e: FormEvent) => {
    e.preventDefault();
    const body: Record<string, unknown> = {
      name: form.name.trim(),
      scope: form.scope,
      bulkDiscountPercent: Number(form.bulk || 0),
    };
    if (form.scope === 'CATEGORY') body.category = form.category.trim();
    if (form.scope === 'SELECTED') {
      body.lines = Object.entries(form.picked).map(([id, d]) => ({
        productId: Number(id),
        discountPercent: d.trim() === '' ? null : Number(d),
      }));
    }
    api.createPriceList(body)
      .then(() => { setForm((f) => ({ ...f, name: '', picked: {} })); reload(); })
      .catch(fail);
  };

  return (
    <section>
      <h1>{t('stock.price_lists_title')}</h1>
      <form className="form" onSubmit={save}>
        <label>{t('stock.field_list_name')}<input value={form.name}
          onChange={(e) => setForm({ ...form, name: e.target.value })} /></label>
        <label>{t('stock.field_scope')}
          <select value={form.scope} onChange={(e) => setForm({ ...form, scope: e.target.value })}>
            <option value="ALL">{t('stock.scope_all')}</option>
            <option value="CATEGORY">{t('stock.scope_category')}</option>
            <option value="SELECTED">{t('stock.scope_selected')}</option>
          </select>
        </label>
        {form.scope === 'CATEGORY' && (
          <label>{t('stock.field_category')}<input value={form.category}
            onChange={(e) => setForm({ ...form, category: e.target.value })} /></label>
        )}
        <label>{t('stock.field_bulk_discount')}<input type="number" min="0" max="100" step="0.01" value={form.bulk}
          onChange={(e) => setForm({ ...form, bulk: e.target.value })} /></label>
        {form.scope === 'SELECTED' && (
          <div className="form-wide"><div className="table-wrap"><table>
            <thead><tr>
              <th><span className="visually-hidden">{t('stock.col_select')}</span></th>
              <th>{t('products.col_name')}</th>
              <th>{t('products.col_unit_price')}</th>
              <th>{t('stock.col_discount')}</th>
              <th>{t('stock.col_new_price')}</th>
            </tr></thead>
            <tbody>
              {products.map((p) => {
                const on = String(p.id) in form.picked;
                const discount = form.picked[String(p.id)] ?? '';
                const pct = discount === '' ? Number(form.bulk || 0) : Number(discount);
                return (
                  <tr key={p.id}>
                    <td><input type="checkbox" aria-label={p.name} checked={on} onChange={() => togglePick(p.id)} /></td>
                    <td>{p.name}</td>
                    <td>{p.unitPrice.toFixed(2)}</td>
                    <td>
                      <input type="number" min="0" max="100" step="0.01" disabled={!on}
                        aria-label={`${p.name} ${t('stock.col_discount')}`} value={discount}
                        placeholder={form.bulk || '0'}
                        onChange={(e) => setPickDiscount(p.id, e.target.value)} />
                    </td>
                    <td>{on ? (p.unitPrice * (100 - pct) / 100).toFixed(2) : '—'}</td>
                  </tr>
                );
              })}
            </tbody>
          </table></div></div>
        )}
        <button className="primary" type="submit" disabled={!canSave}>{t('stock.create_price_list')}</button>
      </form>
      <div className="table-wrap"><table>
        <thead><tr>
          <th>{t('stock.field_list_name')}</th>
          <th>{t('stock.field_scope')}</th>
          <th>{t('stock.field_category')}</th>
          <th>{t('stock.field_bulk_discount')}</th>
        </tr></thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.id}>
              <td>{r.name}</td>
              <td>{t(`stock.scope_${r.scope.toLowerCase()}`)}</td>
              <td>{r.category ?? '—'}</td>
              <td>{`${r.bulkDiscountPercent ?? 0}%`}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
    </section>
  );
}

// ---------- Stok geçmişi ----------

function MovementsPage({ onError }: Props) {
  const { t, date } = useT();
  const fail = useFailStock(onError);
  const [rows, setRows] = useState<StockMovementRow[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);

  useEffect(() => {
    Promise.all([api.movements(), api.products(), api.warehouses()])
      .then(([m, p, w]) => { setRows(m); setProducts(p); setWarehouses(w); })
      .catch(fail);
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const productName = (id: number) => products.find((p) => p.id === id)?.name ?? `#${id}`;
  const warehouseName = (id: number) => warehouses.find((w) => w.id === id)?.name ?? `#${id}`;

  return (
    <section>
      <h1>{t('stock.history_title')}</h1>
      {rows.length === 0 ? <p>{t('stock.history_empty')}</p> : (
        <div className="table-wrap"><table>
          <thead><tr>
            <th>{t('stock.col_date')}</th>
            <th>{t('stock.col_movement')}</th>
            <th>{t('stock.col_product')}</th>
            <th>{t('stock.col_warehouse')}</th>
            <th>{t('stock.col_quantity')}</th>
            <th>{t('stock.col_number')}</th>
            <th>{t('stock.col_counterparty')}</th>
          </tr></thead>
          <tbody>
            {rows.map((m) => (
              <tr key={m.id}>
                <td>{date(m.movedAt)}</td>
                <td>{t(`stock.type_${m.movementType.toLowerCase()}`)}</td>
                <td>{productName(m.productId)}</td>
                <td>{warehouseName(m.warehouseId)}</td>
                <td>{m.quantity > 0 ? `+${m.quantity}` : String(m.quantity)}</td>
                <td>{m.reference ?? '—'}</td>
                <td>{m.counterparty ?? '—'}</td>
              </tr>
            ))}
          </tbody>
        </table></div>
      )}
    </section>
  );
}

// ---------- Stoktaki ürünler raporu ----------

function ReportPage({ onError }: Props) {
  const { t, money } = useT();
  const fail = useFailStock(onError);
  const [report, setReport] = useState<StockReport | null>(null);

  useEffect(() => { api.stockReport().then(setReport).catch(fail); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  if (!report) {
    return <section><h1>{t('stock.report_title')}</h1></section>;
  }
  const rows = report.rows.filter((r) => r.onHand > 0);

  return (
    <section>
      <h1>{t('stock.report_title')}</h1>
      <div className="stock-totals">
        <div><span>{t('stock.total_sale_value')}</span><strong>{money(report.totals.saleValue)}</strong></div>
        <div><span>{t('stock.total_cost_value')}</span><strong>{money(report.totals.costValue)}</strong></div>
        <div><span>{t('stock.total_profit')}</span><strong>{money(report.totals.potentialProfit)}</strong></div>
      </div>
      <div className="table-wrap"><table>
        <thead><tr>
          <th>{t('stock.col_product_code')}</th>
          <th>{t('stock.col_on_hand')}</th>
          <th>{t('stock.field_purchase_price')}</th>
          <th>{t('products.col_unit_price')}</th>
          <th>{t('stock.col_cost_value')}</th>
          <th>{t('stock.col_sale_value')}</th>
          <th>{t('stock.col_profit')}</th>
        </tr></thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.productId}>
              <td>{r.sku ? `${r.name} (${r.sku})` : r.name}</td>
              <td>{`${r.onHand} ${t(`stock.unit_${r.unit.toLowerCase()}`)}`}</td>
              <td>{money(r.purchasePrice)}</td>
              <td>{money(r.unitPrice)}</td>
              <td>{money(r.costValue)}</td>
              <td>{money(r.saleValue)}</td>
              <td>{money(r.potentialProfit)}</td>
            </tr>
          ))}
        </tbody>
      </table></div>
    </section>
  );
}
