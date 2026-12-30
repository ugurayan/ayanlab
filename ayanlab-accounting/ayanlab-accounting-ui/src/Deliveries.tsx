import { FormEvent, useEffect, useState } from 'react';
import {
  api, Customer, DeliveryNote, DeliveryNoteInput, Product, TransferStatus, Warehouse,
} from './api';
import { can } from './auth';
import { formatUsDate } from './money';
import { useT } from './i18n/locale';
import { StatusBadge } from './Transfers';

type Props = { onError: (msg: string) => void; grants: string[] | null };
type Direction = 'OUT' | 'IN';
type Line = { productId: string; quantity: string };
type ListView =
  | { kind: 'list' } | { kind: 'new' } | { kind: 'detail'; id: number } | { kind: 'edit'; id: number };

const STATUSES: TransferStatus[] = ['IN_PROGRESS', 'CHANGES_REQUESTED', 'APPROVED', 'COMPLETED', 'REJECTED'];
const METHODS = ['CARRIER', 'COURIER'];
const todayIso = () => new Date().toISOString().slice(0, 10);

export function DeliveriesScreen({ direction, onError, grants }: Props & { direction: Direction }) {
  const [view, setView] = useState<ListView>({ kind: 'list' });
  const back = (id?: number) => setView(id ? { kind: 'detail', id } : { kind: 'list' });
  if (view.kind === 'new') {
    return <DeliveryForm direction={direction} grants={grants} onError={onError} onDone={back} />;
  }
  if (view.kind === 'edit') {
    return <DeliveryForm direction={direction} grants={grants} onError={onError} noteId={view.id} onDone={back} />;
  }
  if (view.kind === 'detail') {
    return <DeliveryDetail id={view.id} grants={grants} onError={onError}
      onBack={() => setView({ kind: 'list' })} onEdit={() => setView({ kind: 'edit', id: view.id })} />;
  }
  return <DeliveryList direction={direction} grants={grants} onError={onError} mode="all"
    onOpen={(id) => setView({ kind: 'detail', id })} onNew={() => setView({ kind: 'new' })} />;
}

/** İrsaliye onay ekranı: giden ve gelen irsaliyeler, varsayılan olarak onay bekleyenler. */
export function DeliveryApprovalsPage({ onError, grants }: Props) {
  const [openId, setOpenId] = useState<number | null>(null);
  if (openId !== null) {
    return <DeliveryDetail id={openId} grants={grants} onError={onError} onBack={() => setOpenId(null)} />;
  }
  return <DeliveryList direction={undefined} grants={grants} onError={onError} mode="approvals" onOpen={setOpenId} />;
}

// ---------- Liste ----------

function DeliveryList({ direction, grants, onError, mode, onOpen, onNew }: Props & {
  direction?: Direction; mode: 'all' | 'approvals'; onOpen: (id: number) => void; onNew?: () => void;
}) {
  const { t } = useT();
  const [rows, setRows] = useState<DeliveryNote[]>([]);
  const [filter, setFilter] = useState<TransferStatus | 'ALL'>(mode === 'approvals' ? 'IN_PROGRESS' : 'ALL');
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));

  useEffect(() => {
    api.deliveryNotes(direction, filter === 'ALL' ? undefined : filter).then(setRows).catch(fail);
  }, [direction, filter]); // eslint-disable-line react-hooks/exhaustive-deps

  const isOut = direction === 'OUT';
  const title = mode === 'approvals'
    ? t('dl.approvals_title')
    : t(isOut ? 'stock.deliveries_out_title' : 'stock.deliveries_in_title');
  const createPerm = can(grants, 'accounting:stock_deliveries:create');
  const filters: (TransferStatus | 'ALL')[] = mode === 'approvals' ? STATUSES : ['ALL', ...STATUSES];

  return (
    <section>
      <div className="page-head">
        <h1>{title}</h1>
        {mode === 'all' && onNew && createPerm && (
          <button className="primary" type="button" onClick={onNew}>
            {t(isOut ? 'dl.new_out' : 'dl.new_in')}
          </button>
        )}
      </div>
      <div className="chips" role="group" aria-label={t('tr.filter_label')}>
        {filters.map((s) => (
          <button key={s} type="button" className={filter === s ? 'chip active' : 'chip'} onClick={() => setFilter(s)}>
            {s === 'ALL' ? t('tr.filter_all') : t(`tr.status_${s}`)}
          </button>
        ))}
      </div>
      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('stock.col_number')}</th>
            {mode === 'approvals' && <th>{t('dl.col_direction')}</th>}
            <th>{t('stock.col_date')}</th>
            <th>{t(isOut || mode === 'approvals' ? 'stock.field_counterparty_out' : 'stock.field_counterparty_in')}</th>
            <th>{t('stock.field_delivery_method')}</th>
            <th>{t('tr.col_status')}</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((n) => (
            <tr key={n.id} className="clickable" onClick={() => onOpen(n.id)}>
              <td>{n.number}</td>
              {mode === 'approvals' && <td>{t(n.direction === 'OUT' ? 'dl.dir_out' : 'dl.dir_in')}</td>}
              <td>{formatUsDate(n.issueDate)}</td>
              <td>{n.counterparty || '—'}</td>
              <td>{t(`stock.method_${n.deliveryMethod.toLowerCase()}`)}</td>
              <td><StatusBadge status={n.status} /></td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={6} className="empty">{t('tr.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

// ---------- Yeni / düzenle ----------

function DeliveryForm({ direction, grants, onError, noteId, onDone }: Props & {
  direction: Direction; noteId?: number; onDone: (id?: number) => void;
}) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const isOut = direction === 'OUT';
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [customers, setCustomers] = useState<Customer[]>([]);
  const [loaded, setLoaded] = useState(noteId === undefined);
  const [saving, setSaving] = useState(false);
  const [form, setForm] = useState({
    warehouseId: '', customerId: '', counterparty: '', title: '', shipAddress: '', shipCity: '',
    shipZip: '', shipState: '', deliveryMethod: 'CARRIER', driverName: '', vehiclePlate: '',
    issueDate: todayIso(), lines: [{ productId: '', quantity: '1' }] as Line[],
  });
  const set = (patch: Partial<typeof form>) => setForm((f) => ({ ...f, ...patch }));

  useEffect(() => {
    api.warehouses().then(setWarehouses).catch(fail);
    api.products().then(setProducts).catch(fail);
    if (isOut) api.customers().then(setCustomers).catch(fail);
    if (noteId !== undefined) {
      api.deliveryNote(noteId).then((n) => {
        setForm({
          warehouseId: String(n.warehouseId), customerId: n.customerId ? String(n.customerId) : '',
          counterparty: n.counterparty ?? '', title: n.title ?? '', shipAddress: n.shipAddress ?? '',
          shipCity: n.shipCity ?? '', shipZip: n.shipZip ?? '', shipState: n.shipState ?? '',
          deliveryMethod: n.deliveryMethod, driverName: n.driverName ?? '', vehiclePlate: n.vehiclePlate ?? '',
          issueDate: n.issueDate,
          lines: (n.lines ?? []).map((l) => ({ productId: String(l.productId), quantity: String(l.quantity) })),
        });
        setLoaded(true);
      }).catch(fail);
    }
  }, [noteId]); // eslint-disable-line react-hooks/exhaustive-deps

  const lines = form.lines.filter((l) => l.productId)
    .map((l) => ({ productId: Number(l.productId), quantity: Number(l.quantity) }));
  const canSave = !!form.warehouseId && lines.length > 0 && lines.every((l) => l.quantity > 0);

  const save = (e: FormEvent) => {
    e.preventDefault();
    const body: DeliveryNoteInput = {
      direction,
      warehouseId: Number(form.warehouseId),
      customerId: isOut && form.customerId ? Number(form.customerId) : undefined,
      counterparty: form.counterparty.trim() || undefined,
      title: form.title.trim() || undefined,
      shipAddress: form.shipAddress.trim() || undefined,
      shipCity: form.shipCity.trim() || undefined,
      shipZip: form.shipZip.trim() || undefined,
      shipState: form.shipState.trim() || undefined,
      deliveryMethod: form.deliveryMethod,
      driverName: form.driverName.trim() || undefined,
      vehiclePlate: form.vehiclePlate.trim() || undefined,
      issueDate: form.issueDate,
      lines,
    };
    setSaving(true);
    const call = noteId === undefined ? api.createDeliveryNote(body) : api.updateDeliveryNote(noteId, body);
    call.then((n) => onDone(n.id)).catch(fail).finally(() => setSaving(false));
  };

  const canWrite = noteId === undefined
    ? can(grants, 'accounting:stock_deliveries:create')
    : can(grants, 'accounting:stock_deliveries:update');

  return (
    <section>
      <div className="page-head">
        <button type="button" onClick={() => onDone(noteId)}>{t('tr.back')}</button>
        <h1>{t(isOut ? 'dl.form_out' : 'dl.form_in')}</h1>
      </div>
      {!loaded ? <p>{t('common.loading')}</p> : (
        <form className="form" onSubmit={save}>
          <label>{t(isOut ? 'stock.field_ship_from' : 'stock.field_receive_into')}
            <select value={form.warehouseId} onChange={(e) => set({ warehouseId: e.target.value })}>
              <option value="">{t('stock.choose_warehouse')}</option>
              {warehouses.map((w) => <option key={w.id} value={w.id}>{w.displayName || w.name}</option>)}
            </select>
          </label>
          {isOut && (
            <label>{t('stock.field_customer')}
              <select value={form.customerId} onChange={(e) => set({ customerId: e.target.value })}>
                <option value="">{t('stock.choose_customer')}</option>
                {customers.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
              </select>
            </label>
          )}
          <label>{t(isOut ? 'stock.field_counterparty_out' : 'stock.field_counterparty_in')}
            <input value={form.counterparty} onChange={(e) => set({ counterparty: e.target.value })} />
          </label>
          <label>{t('stock.field_title')}
            <input value={form.title} onChange={(e) => set({ title: e.target.value })} />
          </label>
          <label>{t('stock.field_ship_address')}
            <input value={form.shipAddress} onChange={(e) => set({ shipAddress: e.target.value })} />
          </label>
          <label>{t('stock.field_city')}
            <input value={form.shipCity} onChange={(e) => set({ shipCity: e.target.value })} />
          </label>
          <label>{t('stock.field_zip')}
            <input value={form.shipZip} onChange={(e) => set({ shipZip: e.target.value })} />
          </label>
          <label>{t('stock.field_state')}
            <input maxLength={2} value={form.shipState} onChange={(e) => set({ shipState: e.target.value })} />
          </label>
          <label>{t('stock.field_delivery_method')}
            <select value={form.deliveryMethod} onChange={(e) => set({ deliveryMethod: e.target.value })}>
              {METHODS.map((m) => <option key={m} value={m}>{t(`stock.method_${m.toLowerCase()}`)}</option>)}
            </select>
          </label>
          <label>{t('stock.field_driver')}
            <input value={form.driverName} onChange={(e) => set({ driverName: e.target.value })} />
          </label>
          <label>{t('stock.field_vehicle_plate')}
            <input value={form.vehiclePlate} onChange={(e) => set({ vehiclePlate: e.target.value })} />
          </label>
          <label>{t('stock.field_issue_date')}
            <input type="date" value={form.issueDate} onChange={(e) => set({ issueDate: e.target.value })} />
          </label>

          <div className="form-wide">
            <div className="table-wrap"><table>
              <thead>
                <tr>
                  <th>{t('stock.col_product')}</th>
                  <th className="num">{t('stock.col_quantity')}</th>
                  <th><span className="visually-hidden">{t('common.remove')}</span></th>
                </tr>
              </thead>
              <tbody>
                {form.lines.map((l, i) => (
                  <tr key={i}>
                    <td>
                      <select aria-label={t('stock.col_product')} value={l.productId}
                        onChange={(e) => set({ lines: form.lines.map((x, idx) => idx === i ? { ...x, productId: e.target.value } : x) })}>
                        <option value="">{t('stock.choose_product')}</option>
                        {products.map((p) => <option key={p.id} value={p.id}>{p.name}</option>)}
                      </select>
                    </td>
                    <td>
                      <input aria-label={t('stock.col_quantity')} type="number" min="0" step="0.001" value={l.quantity}
                        onChange={(e) => set({ lines: form.lines.map((x, idx) => idx === i ? { ...x, quantity: e.target.value } : x) })} />
                    </td>
                    <td>
                      <button type="button" disabled={form.lines.length === 1}
                        onClick={() => set({ lines: form.lines.filter((_, idx) => idx !== i) })}>
                        {t('common.remove')}
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table></div>
            <button type="button" onClick={() => set({ lines: [...form.lines, { productId: '', quantity: '1' }] })}>
              {t('stock.add_line')}
            </button>
          </div>

          <div className="form-wide actions">
            <button className="primary" type="submit" disabled={!canWrite || !canSave || saving}>
              {noteId === undefined ? t('dl.save_new') : t('dl.save_edit')}
            </button>
            <button type="button" onClick={() => onDone(noteId)}>{t('tr.back')}</button>
          </div>
        </form>
      )}
    </section>
  );
}

// ---------- Detay ve onay işlemleri ----------

function DeliveryDetail({ id, grants, onError, onBack, onEdit }: Props & { id: number; onBack: () => void; onEdit?: () => void }) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [n, setN] = useState<DeliveryNote | null>(null);
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [note, setNote] = useState('');
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    api.deliveryNote(id).then(setN).catch(fail);
    api.warehouses().then(setWarehouses).catch(fail);
    api.products().then(setProducts).catch(fail);
  }, [id]); // eslint-disable-line react-hooks/exhaustive-deps

  if (!n) return <section><p>{t('common.loading')}</p></section>;
  const warehouseName = warehouses.find((w) => w.id === n.warehouseId);
  const productName = (pid: number) => products.find((p) => p.id === pid)?.name ?? `#${pid}`;

  const act = (action: 'approve' | 'reject' | 'request-changes' | 'complete') => {
    if ((action === 'reject' || action === 'request-changes') && !note.trim()) {
      onError(t(action === 'reject' ? 'tr.note_required_reject' : 'tr.note_required_changes'));
      return;
    }
    setBusy(true);
    api.deliveryAction(id, action, note.trim() || undefined)
      .then((updated) => { setN(updated); setNote(''); })
      .catch(fail)
      .finally(() => setBusy(false));
  };

  const isDecidable = n.status === 'IN_PROGRESS';
  const canApprove = can(grants, 'accounting:stock_deliveries:approve');
  const canComplete = can(grants, 'accounting:stock_deliveries:manage');
  const canEdit = onEdit !== undefined && can(grants, 'accounting:stock_deliveries:update')
    && (n.status === 'IN_PROGRESS' || n.status === 'CHANGES_REQUESTED');

  return (
    <section>
      <div className="page-head no-print">
        <button type="button" onClick={onBack}>{t('tr.back')}</button>
        <h1>{n.number} {n.title && <span className="muted">· {n.title}</span>}</h1>
        <StatusBadge status={n.status} />
        <button type="button" onClick={() => window.print()}>{t('tr.print')}</button>
        {canEdit && <button type="button" onClick={onEdit}>{t('tr.edit')}</button>}
      </div>

      <div className="no-print">
        {n.statusNote && <p className="status-note"><strong>{t('tr.last_note')}:</strong> {n.statusNote}</p>}
        {n.status === 'CHANGES_REQUESTED' && <p className="muted">{t('tr.resubmit_hint')}</p>}
        {n.status === 'COMPLETED' && <p className="muted">{t('dl.completed_hint')}</p>}

        {isDecidable && canApprove && (
          <div className="decision-bar">
            <label className="form-wide">{t('tr.note_label')}
              <textarea rows={2} value={note} onChange={(e) => setNote(e.target.value)} />
            </label>
            <button className="primary" type="button" disabled={busy} onClick={() => act('approve')}>{t('tr.approve')}</button>
            <button type="button" disabled={busy} onClick={() => act('request-changes')}>{t('tr.request_changes')}</button>
            <button type="button" disabled={busy} onClick={() => act('reject')}>{t('tr.reject')}</button>
          </div>
        )}
        {n.status === 'APPROVED' && canComplete && (
          <div className="decision-bar">
            <p className="muted">{t(n.direction === 'OUT' ? 'dl.complete_hint_out' : 'dl.complete_hint_in')}</p>
            <button className="primary" type="button" disabled={busy} onClick={() => act('complete')}>
              {t(n.direction === 'OUT' ? 'dl.complete_out' : 'dl.complete_in')}
            </button>
          </div>
        )}
      </div>

      <div className="print-area">
        <h2>{t('dl.slip_title')}</h2>
        <table className="print-meta"><tbody>
          <tr><th>{t('stock.col_number')}</th><td>{n.number}</td><th>{t('stock.col_date')}</th><td>{formatUsDate(n.issueDate)}</td></tr>
          <tr><th>{t('stock.field_ship_from')}</th><td>{warehouseName?.displayName || warehouseName?.name || '—'}</td>
            <th>{t('stock.field_counterparty_out')}</th><td>{n.counterparty || '—'}</td></tr>
          <tr><th>{t('stock.field_delivery_method')}</th><td>{t(`stock.method_${n.deliveryMethod.toLowerCase()}`)}</td>
            <th>{t('tr.col_status')}</th><td>{t(`tr.status_${n.status}`)}</td></tr>
        </tbody></table>
        <table className="print-lines"><thead>
          <tr><th>{t('stock.col_product')}</th><th className="num">{t('stock.col_quantity')}</th></tr>
        </thead><tbody>
          {(n.lines ?? []).map((l) => (
            <tr key={l.productId}><td>{productName(l.productId)}</td><td className="num">{l.quantity}</td></tr>
          ))}
        </tbody></table>
        <div className="print-sign">
          <div>{t('dl.sign_sender')}</div>
          <div>{t('dl.sign_receiver')}</div>
        </div>
      </div>

      <div className="detail-block no-print">
        <h3>{t('tr.events_heading')}</h3>
        <ol className="timeline">
          {(n.events ?? []).map((e, i) => (
            <li key={i}>
              <strong>{t(`tr.event_${e.action}`)}</strong> · {formatUsDate(e.createdAt)}
              {e.actor && <span className="muted"> · {e.actor}</span>}
              {e.note && <div className="muted">{e.note}</div>}
            </li>
          ))}
        </ol>
      </div>
    </section>
  );
}
