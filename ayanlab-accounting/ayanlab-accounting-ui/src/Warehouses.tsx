import { FormEvent, useEffect, useRef, useState } from 'react';
import {
  api, PlaceDetails, PlaceSuggestion, Product, StockMovementRow, Warehouse, WarehouseDetail, WarehouseInput,
  WarehouseType,
} from './api';
import { can } from './auth';
import { formatAmount, formatUsDate } from './money';
import { useT } from './i18n/locale';
import { US_STATES } from './usStates';

type Props = { onError: (msg: string) => void; grants: string[] | null };
type View = { kind: 'list' } | { kind: 'new' } | { kind: 'detail'; id: number } | { kind: 'edit'; id: number };

export const WAREHOUSE_TYPES: WarehouseType[] = ['OWN', 'WAREHOUSE_ONLY', 'THIRD_PARTY', 'TRANSIT'];

/** "1 Market St, Floor 2, Los Angeles, CA 90001" — adres satırları boşsa atlanır. */
export function formatWarehouseAddress(w: Pick<Warehouse, 'address' | 'addressLine2' | 'city' | 'stateCode' | 'postalCode'>): string {
  const cityLine = [w.city, [w.stateCode, w.postalCode].filter(Boolean).join(' ')].filter(Boolean).join(', ');
  return [w.address, w.addressLine2, cityLine].filter((x) => x && x.trim()).join(', ');
}

export function WarehousesPage({ onError, grants }: Props) {
  const [view, setView] = useState<View>({ kind: 'list' });
  if (view.kind === 'new') {
    return <WarehouseForm grants={grants} onError={onError}
      onDone={(id) => setView(id ? { kind: 'detail', id } : { kind: 'list' })} />;
  }
  if (view.kind === 'edit') {
    return <WarehouseForm grants={grants} onError={onError} warehouseId={view.id}
      onDone={(id) => setView(id ? { kind: 'detail', id } : { kind: 'list' })} />;
  }
  if (view.kind === 'detail') {
    return <WarehouseDetailView id={view.id} grants={grants} onError={onError}
      onBack={() => setView({ kind: 'list' })} onEdit={() => setView({ kind: 'edit', id: view.id })} />;
  }
  return <WarehouseList grants={grants} onError={onError}
    onOpen={(id) => setView({ kind: 'detail', id })} onNew={() => setView({ kind: 'new' })} />;
}

// ---------- Liste ----------

function WarehouseList({ grants, onError, onOpen, onNew }: Props & { onOpen: (id: number) => void; onNew: () => void }) {
  const { t, money } = useT();
  const [rows, setRows] = useState<Warehouse[]>([]);
  const [q, setQ] = useState('');
  useEffect(() => {
    api.warehouses().then(setRows).catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const needle = q.trim().toLowerCase();
  const shown = needle
    ? rows.filter((w) => [w.displayName, w.name, formatWarehouseAddress(w)].join(' ').toLowerCase().includes(needle))
    : rows;

  return (
    <section>
      <div className="page-head">
        <h1>{t('wh.title')}</h1>
        {can(grants, 'accounting:stock:create') && (
          <button className="primary" type="button" onClick={onNew}>{t('wh.add')}</button>
        )}
      </div>
      <input className="search-input" type="search" placeholder={t('wh.search')} value={q}
        onChange={(e) => setQ(e.target.value)} aria-label={t('wh.search')} />
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('wh.col_name')}</th>
            <th>{t('wh.col_address')}</th>
            <th className="num">{t('wh.col_products')}</th>
            <th className="num">{t('wh.col_units')}</th>
            <th className="num">{t('wh.col_value')}</th>
          </tr>
        </thead>
        <tbody>
          {shown.map((w) => (
            <tr key={w.id} className="clickable" onClick={() => onOpen(w.id)}>
              <td>
                <strong>{w.displayName || w.name}</strong>
                <div className="muted">{w.code} · {t(`wh.type_${w.warehouseType}`)}</div>
                {w.defaultWarehouse && <span className="badge">{t('wh.default_badge')}</span>}
                {!w.active && <span className="badge muted">{t('wh.inactive_badge')}</span>}
              </td>
              <td>{formatWarehouseAddress(w) || t('common.none')}</td>
              <td className="num">{w.productCount ?? 0}</td>
              <td className="num">{w.units ?? 0}</td>
              <td className="num">{money(w.saleValue ?? 0)}</td>
            </tr>
          ))}
          {shown.length === 0 && (
            <tr><td colSpan={5} className="empty">{rows.length === 0 ? t('wh.empty') : t('wh.no_match')}</td></tr>
          )}
        </tbody>
      </table></div>
    </section>
  );
}

// ---------- Detay ----------

function WarehouseDetailView({ id, grants, onError, onBack, onEdit }: Props & { id: number; onBack: () => void; onEdit: () => void }) {
  const { t, money } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [w, setW] = useState<WarehouseDetail | null>(null);
  const [tab, setTab] = useState<'products' | 'history'>('products');
  const [history, setHistory] = useState<StockMovementRow[] | null>(null);
  const [products, setProducts] = useState<Product[]>([]);

  useEffect(() => {
    api.warehouse(id).then(setW).catch(fail);
    api.products().then(setProducts).catch(fail);
  }, [id]); // eslint-disable-line react-hooks/exhaustive-deps

  useEffect(() => {
    if (tab === 'history' && history === null) {
      api.warehouseMovements(id).then(setHistory).catch(fail);
    }
  }, [tab, id]); // eslint-disable-line react-hooks/exhaustive-deps

  if (!w) return <section><p>{t('common.loading')}</p></section>;
  const nameOf = (pid: number) => products.find((p) => p.id === pid)?.name ?? `#${pid}`;

  return (
    <section>
      <div className="page-head">
        <button type="button" onClick={onBack}>{t('wh.back')}</button>
        <h1>{w.displayName || w.name}{w.defaultWarehouse && <span className="badge">{t('wh.default_badge')}</span>}</h1>
        {can(grants, 'accounting:stock:update') && <button type="button" onClick={onEdit}>{t('wh.edit')}</button>}
      </div>

      <div className="detail-block">
        <h3>{t('wh.address_heading')}</h3>
        <p>{formatWarehouseAddress(w) || t('wh.no_address')}</p>
        <p className="muted">
          {w.code} · {t(`wh.type_${w.warehouseType}`)}
          {w.contactName && <> · {w.contactName}</>}
          {w.contactPhone && <> · {w.contactPhone}</>}
          {w.allowNegativeStock && <> · {t('wh.negative_allowed')}</>}
        </p>
        {w.description && <p className="muted">{w.description}</p>}
      </div>

      <div className="tabs" role="tablist">
        <button type="button" role="tab" aria-selected={tab === 'products'}
          className={tab === 'products' ? 'tab active' : 'tab'} onClick={() => setTab('products')}>
          {t('wh.tab_products')}
        </button>
        <button type="button" role="tab" aria-selected={tab === 'history'}
          className={tab === 'history' ? 'tab active' : 'tab'} onClick={() => setTab('history')}>
          {t('wh.tab_history')}
        </button>
      </div>

      {tab === 'products' && (
        <div className="table-wrap"><table>
          <thead>
            <tr>
              <th>{t('wh.col_product')}</th>
              <th className="num">{t('wh.col_on_hand')}</th>
              <th className="num">{t('wh.col_cost')}</th>
              <th className="num">{t('wh.col_sale')}</th>
            </tr>
          </thead>
          <tbody>
            {w.products.map((r) => (
              <tr key={r.productId}>
                <td>{r.name}</td>
                <td className="num">{r.onHand}</td>
                <td className="num">{money(r.purchasePrice)}</td>
                <td className="num">{money(r.unitPrice)}</td>
              </tr>
            ))}
            {w.products.length === 0 && <tr><td colSpan={4} className="empty">{t('wh.products_empty')}</td></tr>}
          </tbody>
        </table></div>
      )}

      {tab === 'history' && (
        <div className="table-wrap"><table>
          <thead>
            <tr>
              <th>{t('wh.col_date')}</th>
              <th>{t('wh.col_movement')}</th>
              <th>{t('wh.col_product')}</th>
              <th className="num">{t('wh.col_quantity')}</th>
              <th>{t('wh.col_reference')}</th>
            </tr>
          </thead>
          <tbody>
            {(history ?? []).map((m) => (
              <tr key={m.id}>
                <td>{formatUsDate(m.movedAt)}</td>
                <td>{m.movementType}</td>
                <td>{nameOf(m.productId)}</td>
                <td className="num">{m.quantity}</td>
                <td>{m.reference ?? '—'}</td>
              </tr>
            ))}
            {history !== null && history.length === 0 && (
              <tr><td colSpan={5} className="empty">{t('wh.history_empty')}</td></tr>
            )}
          </tbody>
        </table></div>
      )}
    </section>
  );
}

// ---------- Form (yeni / düzenle) ----------

type FormState = {
  code: string; warehouseType: WarehouseType; contactName: string; contactPhone: string; allowNegativeStock: boolean;
  name: string; displayName: string; address: string; addressLine2: string; city: string;
  stateCode: string; postalCode: string; countryCode: string; placeId: string;
  latitude?: number; longitude?: number; description: string; defaultWarehouse: boolean; active: boolean;
};
const emptyForm = (): FormState => ({
  code: '', warehouseType: 'OWN', contactName: '', contactPhone: '', allowNegativeStock: false,
  name: '', displayName: '', address: '', addressLine2: '', city: '', stateCode: '', postalCode: '',
  countryCode: 'US', placeId: '', description: '', defaultWarehouse: false, active: true,
});

function WarehouseForm({ grants, onError, warehouseId, onDone }: Props & { warehouseId?: number; onDone: (id?: number) => void }) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [form, setForm] = useState<FormState>(emptyForm());
  const [loaded, setLoaded] = useState(warehouseId === undefined);
  const [saving, setSaving] = useState(false);
  const set = (patch: Partial<FormState>) => setForm((f) => ({ ...f, ...patch }));

  useEffect(() => {
    if (warehouseId === undefined) return;
    api.warehouse(warehouseId).then((w) => {
      setForm({
        code: w.code ?? '', warehouseType: w.warehouseType ?? 'OWN', contactName: w.contactName ?? '',
        contactPhone: w.contactPhone ?? '', allowNegativeStock: !!w.allowNegativeStock,
        name: w.name, displayName: w.displayName ?? '', address: w.address ?? '', addressLine2: w.addressLine2 ?? '',
        city: w.city ?? '', stateCode: w.stateCode ?? '', postalCode: w.postalCode ?? '', countryCode: w.countryCode || 'US',
        placeId: w.placeId ?? '', latitude: w.latitude ?? undefined, longitude: w.longitude ?? undefined,
        description: w.description ?? '', defaultWarehouse: w.defaultWarehouse, active: w.active,
      });
      setLoaded(true);
    }).catch(fail);
  }, [warehouseId]); // eslint-disable-line react-hooks/exhaustive-deps

  // Google'dan seçilen adres: adres satırı 1, şehir, eyalet ve posta kodu otomatik dolar; satır 2 elle girilir.
  const applyPlace = (d: PlaceDetails) => {
    set({
      address: d.addressLine1 || d.formattedAddress || '',
      city: d.city || '',
      stateCode: d.state || '',
      postalCode: d.postalCode || '',
      countryCode: d.countryCode || 'US',
      placeId: d.placeId || '',
      latitude: d.latitude ?? undefined,
      longitude: d.longitude ?? undefined,
    });
  };

  const save = (e: FormEvent) => {
    e.preventDefault();
    const body: WarehouseInput = {
      name: form.name.trim(),
      code: form.code.trim() || undefined,
      warehouseType: form.warehouseType,
      contactName: form.contactName.trim() || undefined,
      contactPhone: form.contactPhone.trim() || undefined,
      allowNegativeStock: form.allowNegativeStock,
      displayName: form.displayName.trim() || undefined,
      address: form.address.trim() || undefined,
      addressLine2: form.addressLine2.trim() || undefined,
      city: form.city.trim() || undefined,
      stateCode: form.stateCode || undefined,
      postalCode: form.postalCode.trim() || undefined,
      countryCode: form.countryCode || 'US',
      foreignAddress: false,
      latitude: form.latitude,
      longitude: form.longitude,
      placeId: form.placeId || undefined,
      description: form.description.trim() || undefined,
      defaultWarehouse: form.defaultWarehouse,
      active: form.active,
    };
    setSaving(true);
    const call = warehouseId === undefined ? api.createWarehouse(body) : api.updateWarehouse(warehouseId, body);
    call.then((w) => onDone(w.id)).catch(fail).finally(() => setSaving(false));
  };

  const canWrite = warehouseId === undefined
    ? can(grants, 'accounting:stock:create')
    : can(grants, 'accounting:stock:update');

  return (
    <section>
      <div className="page-head">
        <button type="button" onClick={() => onDone(warehouseId)}>{t('wh.cancel')}</button>
        <h1>{warehouseId === undefined ? t('wh.new_title') : t('wh.edit_title')}</h1>
      </div>
      {!loaded ? <p>{t('common.loading')}</p> : (
        <form className="form" onSubmit={save}>
          <div className="form-wide"><h3>{t('wh.section_info')}</h3></div>
          <label>{t('wh.field_name')}
            <input required value={form.name} onChange={(e) => set({ name: e.target.value })} />
          </label>
          <label>{t('wh.field_code')}
            <input maxLength={20} value={form.code} placeholder="WH-001" onChange={(e) => set({ code: e.target.value })} />
            <small className="muted">{t('wh.field_code_hint')}</small>
          </label>
          <label>{t('wh.field_type')}
            <select value={form.warehouseType} onChange={(e) => set({ warehouseType: e.target.value as WarehouseType })}>
              {WAREHOUSE_TYPES.map((x) => <option key={x} value={x}>{t(`wh.type_${x}`)}</option>)}
            </select>
          </label>
          <label>{t('wh.field_contact_name')}
            <input value={form.contactName} onChange={(e) => set({ contactName: e.target.value })} />
          </label>
          <label>{t('wh.field_contact_phone')}
            <input value={form.contactPhone} onChange={(e) => set({ contactPhone: e.target.value })} />
          </label>
          <label>{t('wh.field_display_name')}
            <input value={form.displayName} placeholder={form.name} onChange={(e) => set({ displayName: e.target.value })} />
            <small className="muted">{t('wh.field_display_hint')}</small>
          </label>

          <div className="form-wide"><h3>{t('wh.section_address')}</h3></div>
          <div className="form-wide">
            <AddressSearch onError={onError} onPick={applyPlace} />
          </div>
          <label className="form-wide">{t('wh.field_address1')}
            <input value={form.address} onChange={(e) => set({ address: e.target.value })} />
          </label>
          <label>{t('wh.field_address2')}
            <input value={form.addressLine2} onChange={(e) => set({ addressLine2: e.target.value })} />
            <small className="muted">{t('wh.field_address2_hint')}</small>
          </label>
          <label>{t('wh.field_city')}
            <input value={form.city} onChange={(e) => set({ city: e.target.value })} />
          </label>
          <label>{t('wh.field_state')}
            <select value={form.stateCode} onChange={(e) => set({ stateCode: e.target.value })}>
              <option value="">{t('common.select')}</option>
              {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.name}</option>)}
            </select>
          </label>
          <label>{t('wh.field_zip')}
            <input inputMode="numeric" value={form.postalCode} onChange={(e) => set({ postalCode: e.target.value })} />
          </label>

          <div className="form-wide"><h3>{t('wh.section_more')}</h3></div>
          <label className="form-wide">{t('wh.field_description')}
            <textarea rows={3} value={form.description} onChange={(e) => set({ description: e.target.value })} />
          </label>
          <label className="checkbox">
            <input type="checkbox" checked={form.allowNegativeStock}
              onChange={(e) => set({ allowNegativeStock: e.target.checked })} />
            {t('wh.field_negative')}
          </label>
          <label className="checkbox">
            <input type="checkbox" checked={form.defaultWarehouse} onChange={(e) => set({ defaultWarehouse: e.target.checked })} />
            {t('wh.field_default')}
          </label>
          {warehouseId !== undefined && (
            <label className="checkbox">
              <input type="checkbox" checked={form.active} onChange={(e) => set({ active: e.target.checked })} />
              {t('wh.field_active')}
            </label>
          )}

          <div className="form-wide actions">
            <button className="primary" type="submit" disabled={!canWrite || saving || !form.name.trim()}>
              {t('wh.save')}
            </button>
            <button type="button" onClick={() => onDone(warehouseId)}>{t('wh.cancel')}</button>
          </div>
        </form>
      )}
    </section>
  );
}

/** Google adres araması: 3 karakterden sonra en fazla 5 öneri; seçilince detay istenir. */
function AddressSearch({ onError, onPick }: { onError: (msg: string) => void; onPick: (d: PlaceDetails) => void }) {
  const { t } = useT();
  const [q, setQ] = useState('');
  const [items, setItems] = useState<PlaceSuggestion[]>([]);
  const [busy, setBusy] = useState(false);
  const skipFor = useRef<string | null>(null);

  useEffect(() => {
    const text = q.trim();
    if (skipFor.current === text) return; // seçimden sonra yazılan metin: yeniden arama yapma
    if (text.length < 3) { setItems([]); return; }
    let alive = true;
    const timer = setTimeout(() => {
      setBusy(true);
      api.placesAutocomplete(text)
        .then((list) => { if (alive) setItems(list.slice(0, 5)); })
        .catch((e) => { if (alive) onError(e instanceof Error ? e.message : t('common.unexpected_error')); })
        .finally(() => { if (alive) setBusy(false); });
    }, 300);
    return () => { alive = false; clearTimeout(timer); };
  }, [q]); // eslint-disable-line react-hooks/exhaustive-deps

  const pick = (s: PlaceSuggestion) => {
    setItems([]);
    api.placeDetails(s.placeId)
      .then((d) => {
        skipFor.current = (d.formattedAddress || s.description);
        setQ(d.formattedAddress || s.description);
        onPick(d);
      })
      .catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')));
  };

  return (
    <div className="address-search">
      <label>{t('wh.search_label')}
        <input value={q} placeholder={t('wh.search_placeholder')}
          onChange={(e) => { skipFor.current = null; setQ(e.target.value); }} />
      </label>
      <small className="muted">{busy ? t('common.loading') : t('wh.search_hint')}</small>
      {items.length > 0 && (
        <ul className="suggestions" role="listbox">
          {items.map((s) => (
            <li key={s.placeId}><button type="button" role="option" aria-selected={false} onClick={() => pick(s)}>
              {s.description}
            </button></li>
          ))}
        </ul>
      )}
    </div>
  );
}
