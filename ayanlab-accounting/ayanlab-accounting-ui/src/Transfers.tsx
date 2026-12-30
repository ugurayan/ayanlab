import { FormEvent, useEffect, useState } from 'react';
import {
  api, Product, StockTransfer, TransferInput, TransferStatus, Warehouse,
} from './api';
import { can } from './auth';
import { formatUsDate } from './money';
import { useT } from './i18n/locale';
import { formatWarehouseAddress } from './Warehouses';

type Props = { onError: (msg: string) => void; grants: string[] | null };
type ListView = { kind: 'list' } | { kind: 'new' } | { kind: 'detail'; id: number } | { kind: 'edit'; id: number };

const STATUSES: TransferStatus[] = ['IN_PROGRESS', 'CHANGES_REQUESTED', 'APPROVED', 'COMPLETED', 'REJECTED'];
const todayIso = () => new Date().toISOString().slice(0, 10);

type LineRow = { productId: string; quantity: string };

export function TransfersPage({ onError, grants }: Props) {
  const [view, setView] = useState<ListView>({ kind: 'list' });
  const back = (id?: number) => setView(id ? { kind: 'detail', id } : { kind: 'list' });
  if (view.kind === 'new') return <TransferForm grants={grants} onError={onError} onDone={back} />;
  if (view.kind === 'edit') return <TransferForm grants={grants} onError={onError} transferId={view.id} onDone={back} />;
  if (view.kind === 'detail') {
    return <TransferDetailView id={view.id} grants={grants} onError={onError}
      onBack={() => setView({ kind: 'list' })} onEdit={() => setView({ kind: 'edit', id: view.id })} />;
  }
  return <TransferList grants={grants} onError={onError} mode="all"
    onOpen={(id) => setView({ kind: 'detail', id })} onNew={() => setView({ kind: 'new' })} />;
}

/** Onay ekranı: onay yetkisi olanlar için; varsayılan olarak onay bekleyen transferler listelenir. */
export function TransferApprovalsPage({ onError, grants }: Props) {
  const [openId, setOpenId] = useState<number | null>(null);
  if (openId !== null) {
    return <TransferDetailView id={openId} grants={grants} onError={onError} onBack={() => setOpenId(null)} />;
  }
  return <TransferList grants={grants} onError={onError} mode="approvals" onOpen={setOpenId} />;
}

// ---------- Liste ----------

function TransferList({ grants, onError, mode, onOpen, onNew }: Props & {
  mode: 'all' | 'approvals'; onOpen: (id: number) => void; onNew?: () => void;
}) {
  const { t } = useT();
  const [rows, setRows] = useState<StockTransfer[]>([]);
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [filter, setFilter] = useState<TransferStatus | 'ALL'>(mode === 'approvals' ? 'IN_PROGRESS' : 'ALL');
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));

  useEffect(() => {
    api.warehouses().then(setWarehouses).catch(fail);
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  useEffect(() => {
    api.transfers(filter === 'ALL' ? undefined : filter).then(setRows).catch(fail);
  }, [filter]); // eslint-disable-line react-hooks/exhaustive-deps

  const nameOf = (id: number) => warehouses.find((w) => w.id === id)?.displayName || `#${id}`;
  const filters: (TransferStatus | 'ALL')[] = mode === 'approvals' ? STATUSES : ['ALL', ...STATUSES];

  return (
    <section>
      <div className="page-head">
        <h1>{mode === 'approvals' ? t('tr.approvals_title') : t('stock.transfers_title')}</h1>
        {mode === 'all' && onNew && can(grants, 'accounting:stock_transfers:create') && (
          <button className="primary" type="button" onClick={onNew}>{t('tr.new')}</button>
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
            <th>{t('tr.col_title')}</th>
            <th>{t('stock.col_date')}</th>
            <th>{t('stock.col_from')}</th>
            <th>{t('stock.col_to')}</th>
            <th>{t('tr.col_status')}</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.id} className="clickable" onClick={() => onOpen(r.id)}>
              <td>{r.number}</td>
              <td>{r.title || '—'}</td>
              <td>{formatUsDate(r.issueDate)}</td>
              <td>{nameOf(r.fromWarehouseId)}</td>
              <td>{nameOf(r.toWarehouseId)}</td>
              <td><StatusBadge status={r.status} /></td>
            </tr>
          ))}
          {rows.length === 0 && <tr><td colSpan={6} className="empty">{t('tr.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}

export function StatusBadge({ status }: { status: TransferStatus }) {
  const { t } = useT();
  return <span className={`badge status-${status.toLowerCase().replace('_', '-')}`}>{t(`tr.status_${status}`)}</span>;
}

// ---------- Yeni / düzenle ----------

function TransferForm({ grants, onError, transferId, onDone }: Props & { transferId?: number; onDone: (id?: number) => void }) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [loaded, setLoaded] = useState(transferId === undefined);
  const [saving, setSaving] = useState(false);
  const [form, setForm] = useState({
    title: '', from: '', to: '', deliveredBy: '', receivedBy: '', issueDate: todayIso(), shipAt: '',
    lines: [{ productId: '', quantity: '1' }] as LineRow[],
  });
  const set = (patch: Partial<typeof form>) => setForm((f) => ({ ...f, ...patch }));

  useEffect(() => {
    api.warehouses().then(setWarehouses).catch(fail);
    api.products().then(setProducts).catch(fail);
    if (transferId !== undefined) {
      api.transfer(transferId).then((tr) => {
        setForm({
          title: tr.title ?? '', from: String(tr.fromWarehouseId), to: String(tr.toWarehouseId),
          deliveredBy: tr.deliveredBy ?? '', receivedBy: tr.receivedBy ?? '', issueDate: tr.issueDate,
          shipAt: tr.shipAt ? tr.shipAt.slice(0, 16) : '',
          lines: (tr.lines ?? []).map((l) => ({ productId: String(l.productId), quantity: String(l.quantity) })),
        });
        setLoaded(true);
      }).catch(fail);
    }
  }, [transferId]); // eslint-disable-line react-hooks/exhaustive-deps

  const lines = form.lines
    .filter((l) => l.productId)
    .map((l) => ({ productId: Number(l.productId), quantity: Number(l.quantity) }));
  const canSave = !!form.from && !!form.to && form.from !== form.to && lines.length > 0
    && lines.every((l) => l.quantity > 0);

  const save = (e: FormEvent) => {
    e.preventDefault();
    const body: TransferInput = {
      title: form.title.trim() || undefined,
      fromWarehouseId: Number(form.from),
      toWarehouseId: Number(form.to),
      deliveredBy: form.deliveredBy.trim() || undefined,
      receivedBy: form.receivedBy.trim() || undefined,
      issueDate: form.issueDate,
      shipAt: form.shipAt || undefined,
      lines,
    };
    setSaving(true);
    const call = transferId === undefined ? api.createTransfer(body) : api.updateTransfer(transferId, body);
    call.then((tr) => onDone(tr.id)).catch(fail).finally(() => setSaving(false));
  };

  const updateLine = (i: number, patch: Partial<LineRow>) =>
    set({ lines: form.lines.map((l, idx) => (idx === i ? { ...l, ...patch } : l)) });

  const canWrite = transferId === undefined
    ? can(grants, 'accounting:stock_transfers:create')
    : can(grants, 'accounting:stock_transfers:update');

  return (
    <section>
      <div className="page-head">
        <button type="button" onClick={() => onDone(transferId)}>{t('tr.back')}</button>
        <h1>{transferId === undefined ? t('tr.new_title') : t('tr.edit_title')}</h1>
      </div>
      {!loaded ? <p>{t('common.loading')}</p> : (
        <form className="form" onSubmit={save}>
          <label className="form-wide">{t('tr.field_title')}
            <input value={form.title} onChange={(e) => set({ title: e.target.value })} />
          </label>
          <WarehouseSelect label={t('stock.field_from_warehouse')} value={form.from} warehouses={warehouses}
            placeholder={t('stock.choose_warehouse')} onChange={(v) => set({ from: v })} />
          <WarehouseSelect label={t('stock.field_to_warehouse')} value={form.to} warehouses={warehouses}
            placeholder={t('stock.choose_warehouse')} onChange={(v) => set({ to: v })} />
          <label>{t('stock.field_delivered_by')}
            <input value={form.deliveredBy} onChange={(e) => set({ deliveredBy: e.target.value })} />
          </label>
          <label>{t('stock.field_received_by')}
            <input value={form.receivedBy} onChange={(e) => set({ receivedBy: e.target.value })} />
          </label>
          <label>{t('tr.field_issue_date')}
            <input type="date" value={form.issueDate} onChange={(e) => set({ issueDate: e.target.value })} />
          </label>
          <label>{t('tr.field_ship_at')}
            <input type="datetime-local" value={form.shipAt} onChange={(e) => set({ shipAt: e.target.value })} />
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
                        onChange={(e) => updateLine(i, { productId: e.target.value })}>
                        <option value="">{t('stock.choose_product')}</option>
                        {products.map((p) => <option key={p.id} value={p.id}>{p.name}</option>)}
                      </select>
                    </td>
                    <td>
                      <input aria-label={t('stock.col_quantity')} type="number" min="0" step="0.001" value={l.quantity}
                        onChange={(e) => updateLine(i, { quantity: e.target.value })} />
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
              {transferId === undefined ? t('tr.save_new') : t('tr.save_edit')}
            </button>
            <button type="button" onClick={() => onDone(transferId)}>{t('tr.back')}</button>
          </div>
        </form>
      )}
    </section>
  );
}

function WarehouseSelect({ label, value, warehouses, placeholder, onChange }: {
  label: string; value: string; warehouses: Warehouse[]; placeholder: string; onChange: (v: string) => void;
}) {
  return (
    <label>{label}
      <select value={value} onChange={(e) => onChange(e.target.value)}>
        <option value="">{placeholder}</option>
        {warehouses.map((w) => <option key={w.id} value={w.id}>{w.displayName || w.name}</option>)}
      </select>
    </label>
  );
}

// ---------- Detay, onay işlemleri, yazdırma ----------

export function TransferDetailView({ id, grants, onError, onBack, onEdit }: Props & {
  id: number; onBack: () => void; onEdit?: () => void;
}) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [tr, setTr] = useState<StockTransfer | null>(null);
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [note, setNote] = useState('');
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    api.transfer(id).then(setTr).catch(fail);
    api.warehouses().then(setWarehouses).catch(fail);
    api.products().then(setProducts).catch(fail);
  }, [id]); // eslint-disable-line react-hooks/exhaustive-deps

  if (!tr) return <section><p>{t('common.loading')}</p></section>;
  const warehouseOf = (wid: number) => warehouses.find((w) => w.id === wid);
  const nameOf = (wid: number) => warehouseOf(wid)?.displayName || `#${wid}`;
  const productName = (pid: number) => products.find((p) => p.id === pid)?.name ?? `#${pid}`;

  const act = (action: 'approve' | 'reject' | 'request-changes' | 'complete') => {
    if ((action === 'reject' || action === 'request-changes') && !note.trim()) {
      onError(t(action === 'reject' ? 'tr.note_required_reject' : 'tr.note_required_changes'));
      return;
    }
    setBusy(true);
    api.transferAction(id, action, note.trim() || undefined)
      .then((updated) => { setTr(updated); setNote(''); })
      .catch(fail)
      .finally(() => setBusy(false));
  };

  const canApprove = can(grants, 'accounting:stock_transfers:approve');
  const canComplete = can(grants, 'accounting:stock_transfers:manage');
  const canEdit = can(grants, 'accounting:stock_transfers:update') && onEdit !== undefined
    && (tr.status === 'IN_PROGRESS' || tr.status === 'CHANGES_REQUESTED');
  const isDecidable = tr.status === 'IN_PROGRESS';

  return (
    <section>
      <div className="page-head no-print">
        <button type="button" onClick={onBack}>{t('tr.back')}</button>
        <h1>{tr.number} {tr.title && <span className="muted">· {tr.title}</span>}</h1>
        <StatusBadge status={tr.status} />
        <button type="button" onClick={() => window.print()}>{t('tr.print')}</button>
        {canEdit && <button type="button" onClick={onEdit}>{t('tr.edit')}</button>}
      </div>

      <div className="no-print">
        {tr.statusNote && (
          <p className="status-note"><strong>{t('tr.last_note')}:</strong> {tr.statusNote}</p>
        )}
        {tr.status === 'CHANGES_REQUESTED' && <p className="muted">{t('tr.resubmit_hint')}</p>}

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
        {tr.status === 'APPROVED' && canComplete && (
          <div className="decision-bar">
            <p className="muted">{t('tr.complete_hint')}</p>
            <button className="primary" type="button" disabled={busy} onClick={() => act('complete')}>{t('tr.complete')}</button>
          </div>
        )}
      </div>

      <TransferPrintArea tr={tr} nameOf={nameOf} addressOf={(wid) => {
        const w = warehouseOf(wid);
        return w ? formatWarehouseAddress(w) : '';
      }} productName={productName} />

      <div className="detail-block no-print">
        <h3>{t('tr.events_heading')}</h3>
        <ol className="timeline">
          {(tr.events ?? []).map((e, i) => (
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

/** Yazdırılabilir transfer fişi. Ekranda gizlenir, yazdırmada tek sayfa olarak çıkar. */
function TransferPrintArea({ tr, nameOf, addressOf, productName }: {
  tr: StockTransfer; nameOf: (id: number) => string; addressOf: (id: number) => string; productName: (id: number) => string;
}) {
  const { t } = useT();
  return (
    <div className="print-area">
      <h2>{t('tr.slip_title')}</h2>
      <table className="print-meta"><tbody>
        <tr><th>{t('stock.col_number')}</th><td>{tr.number}</td><th>{t('stock.col_date')}</th><td>{formatUsDate(tr.issueDate)}</td></tr>
        <tr><th>{t('tr.field_title')}</th><td>{tr.title || '—'}</td><th>{t('tr.field_ship_at')}</th><td>{tr.shipAt ? formatUsDate(tr.shipAt) : '—'}</td></tr>
        <tr><th>{t('stock.field_from_warehouse')}</th><td>{nameOf(tr.fromWarehouseId)}<br /><small>{addressOf(tr.fromWarehouseId)}</small></td>
          <th>{t('stock.field_to_warehouse')}</th><td>{nameOf(tr.toWarehouseId)}<br /><small>{addressOf(tr.toWarehouseId)}</small></td></tr>
        <tr><th>{t('tr.col_status')}</th><td>{t(`tr.status_${tr.status}`)}</td>
          <th>{t('tr.approved_by')}</th><td>{tr.approvedAt ? formatUsDate(tr.approvedAt) : '—'}</td></tr>
      </tbody></table>
      <table className="print-lines"><thead>
        <tr><th>{t('stock.col_product')}</th><th className="num">{t('stock.col_quantity')}</th></tr>
      </thead><tbody>
        {(tr.lines ?? []).map((l) => (
          <tr key={l.productId}><td>{productName(l.productId)}</td><td className="num">{l.quantity}</td></tr>
        ))}
      </tbody></table>
      <div className="print-sign">
        <div>{t('stock.field_delivered_by')}: {tr.deliveredBy || '________________'}</div>
        <div>{t('stock.field_received_by')}: {tr.receivedBy || '________________'}</div>
      </div>
    </div>
  );
}
