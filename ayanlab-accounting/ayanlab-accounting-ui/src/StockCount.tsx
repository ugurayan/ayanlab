import { useEffect, useState } from 'react';
import { api, StockCountRow, Warehouse } from './api';
import { useT } from './i18n/locale';

type Props = { onError: (msg: string) => void };

/** Fiziksel sayım: ürün × depo tablosu. Sayılan miktar kaydedilince fark ADJUSTMENT stok hareketi olur. */
export function StockCountPage({ onError }: Props) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [warehouses, setWarehouses] = useState<Warehouse[]>([]);
  const [warehouseId, setWarehouseId] = useState<number | null>(null);
  const [rows, setRows] = useState<StockCountRow[]>([]);
  const [counted, setCounted] = useState<Record<number, string>>({});
  const [note, setNote] = useState('');
  const [result, setResult] = useState<string | null>(null);

  useEffect(() => {
    api.warehouses().then((w) => {
      setWarehouses(w);
      const def = w.find((x) => x.defaultWarehouse) ?? w[0];
      if (def) setWarehouseId(def.id);
    }).catch(fail);
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  useEffect(() => {
    if (warehouseId === null) return;
    setResult(null);
    api.stockCountGrid(warehouseId).then((r) => {
      setRows(r);
      setCounted(Object.fromEntries(r.map((x) => [x.productId, String(x.systemQuantity)])));
    }).catch(fail);
  }, [warehouseId]); // eslint-disable-line react-hooks/exhaustive-deps

  const diff = (r: StockCountRow) => {
    const c = counted[r.productId];
    return c === undefined || c === '' ? 0 : Number(c) - r.systemQuantity;
  };

  const save = () => {
    if (warehouseId === null) return;
    const lines = rows.map((r) => ({ productId: r.productId, countedQuantity: Number(counted[r.productId] ?? r.systemQuantity) }));
    api.applyStockCount({ warehouseId, note, lines }).then((res) => {
      setResult(t('sc.saved', { lines: res.adjustedLines, net: res.netChange }));
      setNote('');
      api.stockCountGrid(warehouseId).then((r) => {
        setRows(r);
        setCounted(Object.fromEntries(r.map((x) => [x.productId, String(x.systemQuantity)])));
      });
    }).catch(fail);
  };

  return (
    <section>
      <div className="page-head">
        <h1>{t('sc.title')}</h1>
        <label>{t('sc.warehouse')}
          <select value={warehouseId ?? ''} onChange={(e) => setWarehouseId(Number(e.target.value))}>
            {warehouses.map((w) => <option key={w.id} value={w.id}>{w.displayName || w.name}</option>)}
          </select>
        </label>
      </div>
      <div className="row">
        <input className="grow" placeholder={t('sc.note')} value={note} onChange={(e) => setNote(e.target.value)} />
        <button className="primary" onClick={save} disabled={rows.length === 0}>{t('sc.save')}</button>
      </div>
      {result && <div className="notice" role="status">{result}</div>}
      <div className="table-wrap"><table>
        <thead>
          <tr><th>{t('stock.col_sku')}</th><th>{t('products.col_name')}</th><th>{t('sc.system')}</th><th>{t('sc.counted')}</th><th>{t('sc.difference')}</th></tr>
        </thead>
        <tbody>
          {rows.map((r) => {
            const d = diff(r);
            return (
              <tr key={r.productId}>
                <td>{r.sku || '—'}</td>
                <td>{r.name}</td>
                <td className="num">{r.systemQuantity}</td>
                <td>
                  <input type="number" min="0" step="0.001" aria-label={t('sc.counted')} value={counted[r.productId] ?? ''}
                    onChange={(e) => setCounted({ ...counted, [r.productId]: e.target.value })} />
                </td>
                <td className={`num${d < 0 ? ' neg' : d > 0 ? ' pos' : ''}`}>{d > 0 ? `+${d}` : d}</td>
              </tr>
            );
          })}
          {rows.length === 0 && <tr><td colSpan={5} className="empty">{t('sc.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}
