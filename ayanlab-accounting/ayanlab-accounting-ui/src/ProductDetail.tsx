import { useEffect, useState } from 'react';
import { api, Product, PriceHistoryRow, ProductPurchase, ProductSale, ProductStockRow } from './api';
import { useT } from './i18n/locale';

type Tab = 'stock' | 'prices' | 'sales' | 'purchases';

/** Ürün detayı: stok geçmişi, fiyat geçmişi, satışlar (fatura satırları), alışlar (tamamlanmış gelen irsaliyeler). */
export function ProductDetail({ product, onError }: { product: Product; onError: (msg: string) => void }) {
  const { t, money, date } = useT();
  const [tab, setTab] = useState<Tab>('stock');
  const [stock, setStock] = useState<ProductStockRow[]>([]);
  const [prices, setPrices] = useState<PriceHistoryRow[]>([]);
  const [sales, setSales] = useState<ProductSale[]>([]);
  const [purchases, setPurchases] = useState<ProductPurchase[]>([]);
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));

  useEffect(() => {
    setTab('stock');
    api.productStockHistory(product.id).then(setStock).catch(fail);
    api.productPriceHistory(product.id).then(setPrices).catch(fail);
    api.productSales(product.id).then(setSales).catch(fail);
    api.productPurchases(product.id).then(setPurchases).catch(fail);
  }, [product.id]); // eslint-disable-line react-hooks/exhaustive-deps

  const tabs: [Tab, string][] = [
    ['stock', 'pd.tab_stock'], ['prices', 'pd.tab_prices'], ['sales', 'pd.tab_sales'], ['purchases', 'pd.tab_purchases'],
  ];

  return (
    <div className="card">
      <div className="card-head"><h2>{product.name} <small className="muted">{product.sku ?? ''}</small></h2></div>
      <div className="chip-row" role="tablist">
        {tabs.map(([key, label]) => (
          <button key={key} role="tab" aria-selected={tab === key} className={`chip${tab === key ? ' active' : ''}`} onClick={() => setTab(key)}>
            {t(label)}
          </button>
        ))}
      </div>

      {tab === 'stock' && (
        <div className="table-wrap"><table>
          <thead><tr><th>{t('pd.when')}</th><th>{t('pd.warehouse')}</th><th>{t('pd.type')}</th><th>{t('pd.quantity')}</th><th>{t('pd.reference')}</th></tr></thead>
          <tbody>
            {stock.map((r, i) => (
              <tr key={i}><td>{date(r.movedAt)}</td><td>{r.warehouse}</td><td>{r.type}</td><td className="num">{r.quantity}</td><td>{r.reference || '—'}</td></tr>
            ))}
            {stock.length === 0 && <tr><td colSpan={5} className="empty">{t('pd.empty')}</td></tr>}
          </tbody>
        </table></div>
      )}

      {tab === 'prices' && (
        <div className="table-wrap"><table>
          <thead><tr><th>{t('pd.when')}</th><th>{t('products.col_unit_price')}</th><th>{t('stock.field_purchase_price')}</th><th>{t('pd.by')}</th></tr></thead>
          <tbody>
            {prices.map((p, i) => (
              <tr key={i}><td>{date(p.changedAt)}</td><td className="num">{money(p.unitPrice)}</td><td className="num">{money(p.purchasePrice)}</td><td>{p.actor}</td></tr>
            ))}
            {prices.length === 0 && <tr><td colSpan={4} className="empty">{t('pd.empty')}</td></tr>}
          </tbody>
        </table></div>
      )}

      {tab === 'sales' && (
        <div className="table-wrap"><table>
          <thead><tr><th>{t('pd.invoice')}</th><th>{t('pd.when')}</th><th>{t('pd.quantity')}</th><th>{t('pd.unit_price')}</th><th>{t('pd.amount')}</th></tr></thead>
          <tbody>
            {sales.map((s) => (
              <tr key={`${s.invoiceId}-${s.invoiceNumber}-${s.quantity}-${s.amount}`}>
                <td>{s.invoiceNumber}</td><td>{date(s.issueDate)}</td><td className="num">{s.quantity}</td>
                <td className="num">{money(s.unitPrice)}</td><td className="num">{money(s.amount)}</td>
              </tr>
            ))}
            {sales.length === 0 && <tr><td colSpan={5} className="empty">{t('pd.empty')}</td></tr>}
          </tbody>
        </table></div>
      )}

      {tab === 'purchases' && (
        <div className="table-wrap"><table>
          <thead><tr><th>{t('pd.delivery_note')}</th><th>{t('pd.when')}</th><th>{t('pd.counterparty')}</th><th>{t('pd.quantity')}</th></tr></thead>
          <tbody>
            {purchases.map((p) => (
              <tr key={p.deliveryNoteId}><td>{p.number}</td><td>{p.issueDate ? date(p.issueDate) : '—'}</td><td>{p.counterparty || '—'}</td><td className="num">{p.quantity}</td></tr>
            ))}
            {purchases.length === 0 && <tr><td colSpan={4} className="empty">{t('pd.empty')}</td></tr>}
          </tbody>
        </table></div>
      )}
    </div>
  );
}
