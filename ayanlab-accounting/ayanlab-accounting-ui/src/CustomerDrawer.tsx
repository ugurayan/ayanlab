import { useEffect, useState, type ReactNode } from 'react';
import { createPortal } from 'react-dom';
import { api, Customer, CustomerInput, CustomerType, RateType } from './api';
import { useT } from './i18n/locale';
import { CURRENCIES, formatTaxId, formatUsPhone } from './money';
import { US_STATES } from './usStates';

type Props = {
  /** Açılışta doldurulacak ad (arama kutusunda yazılan metin). */
  initialName?: string;
  /** Verilirse düzenleme modu: alanlar bu müşteriyle dolar ve kayıt PUT ile yapılır. */
  customer?: Customer;
  /** Salt okunur görüntüleme. */
  readOnly?: boolean;
  onSaved: (customer: Customer) => void;
  onClose: () => void;
  onError: (msg: string) => void;
};

type Draft = {
  customerType: CustomerType;
  taxId: string;
  companyName: string;
  name: string;
  phone: string;
  email: string;
  addressLine1: string;
  foreignAddress: boolean;
  zip: string;
  city: string;
  state: string;
  county: string;
  exemptionCertificate: string;
  currencyCode: string;
  rateType: RateType;
};

/** Sağdan açılan "Müşteri bilgileri ekle" paneli. Tüzel kişi (işletme) ve gerçek kişi için alanlar değişir. */
export function CustomerDrawer({ initialName = '', customer, readOnly = false, onSaved, onClose, onError }: Props) {
  // Panel açıkken sayfa kaydırmasını kilitle: kaydırma çubuğu sağ boşluğu kaydırmasın.
  useEffect(() => {
    const prev = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    return () => { document.body.style.overflow = prev; };
  }, []);
  const { t } = useT();
  const [saving, setSaving] = useState(false);
  const [draft, setDraft] = useState<Draft>(() => customer ? {
    customerType: customer.customerType, taxId: formatTaxId(customer.taxId, customer.customerType),
    companyName: customer.companyName ?? '', name: customer.name, phone: customer.phone ?? '', email: customer.email ?? '',
    addressLine1: customer.addressLine1 ?? '', foreignAddress: customer.foreignAddress, zip: customer.shipZip ?? '',
    city: customer.shipCity ?? '', state: customer.shipState ?? '', county: customer.localityCode ?? '',
    exemptionCertificate: customer.exemptionCertificate ?? '', currencyCode: customer.currencyCode, rateType: customer.rateType,
  } : {
    customerType: 'BUSINESS', taxId: '', companyName: '', name: initialName, phone: '', email: '',
    addressLine1: '', foreignAddress: false, zip: '', city: '', state: '', county: '',
    exemptionCertificate: '', currencyCode: 'USD', rateType: 'SELL',
  });

  const set = <K extends keyof Draft>(key: K, value: Draft[K]) => setDraft((d) => ({ ...d, [key]: value }));
  const isBusiness = draft.customerType === 'BUSINESS';
  const taxDigits = draft.taxId.replace(/\D/g, '');
  const taxValid = taxDigits === '' || taxDigits.length === 9;
  const canSave = draft.name.trim() !== '' && (!isBusiness || draft.companyName.trim() !== '') && taxValid && !saving;

  const save = () => {
    const body: Partial<CustomerInput> = {
      name: draft.name.trim(),
      customerType: draft.customerType,
      companyName: isBusiness ? draft.companyName.trim() : undefined,
      taxId: taxDigits || undefined,
      email: draft.email.trim() || undefined,
      phone: draft.phone.trim() || undefined,
      addressLine1: draft.addressLine1.trim() || undefined,
      foreignAddress: draft.foreignAddress,
      shipZip: draft.zip.trim() || undefined,
      shipCity: draft.city.trim() || undefined,
      shipState: draft.foreignAddress ? undefined : draft.state || undefined,
      localityCode: draft.county.trim() || undefined,
      exemptionCertificate: draft.exemptionCertificate.trim() || undefined,
      currencyCode: draft.currencyCode,
      rateType: draft.rateType,
    };
    setSaving(true);
    const request = customer ? api.updateCustomer(customer.id, body) : api.createCustomer(body);
    request
      .then((c) => onSaved(c))
      .catch((e) => onError(e instanceof Error ? e.message : t('common.unexpected_error')))
      .finally(() => setSaving(false));
  };

  // document.body'ye portal: yazı ölçeği (zoom) ve animasyon konumlandırmasını atlar.
  return createPortal(
    <div className="drawer-overlay" onClick={onClose}>
      <aside className="drawer" role="dialog" aria-modal="true" aria-labelledby="drawer-title"
        onClick={(e) => e.stopPropagation()}>
        <header className="drawer-head">
          <h2 id="drawer-title">{readOnly ? t('customers.view_title') : customer ? t('customers.edit_title') : t('customer_drawer.title')}</h2>
          <button className="icon-btn" onClick={onClose} aria-label={t('common.cancel')}>×</button>
        </header>

        <fieldset className="drawer-body drawer-fields" disabled={readOnly}>
          <Row label={t('customer_drawer.type')}>
            <div className="seg" role="radiogroup">
              <button type="button" role="radio" aria-checked={isBusiness} className={isBusiness ? 'on' : ''}
                onClick={() => set('customerType', 'BUSINESS')}>{t('customer_drawer.type_business')}</button>
              <button type="button" role="radio" aria-checked={!isBusiness} className={!isBusiness ? 'on' : ''}
                onClick={() => set('customerType', 'INDIVIDUAL')}>{t('customer_drawer.type_individual')}</button>
            </div>
            <p className="note">{t(isBusiness ? 'customer_drawer.type_business_note' : 'customer_drawer.type_individual_note')}</p>
          </Row>

          <Row label={isBusiness ? t('customer_drawer.tax_id_ein') : t('customer_drawer.tax_id_ssn')}>
            <input value={draft.taxId} inputMode="numeric" placeholder={isBusiness ? '12-3456789' : '123-45-6789'}
              aria-invalid={!taxValid} onChange={(e) => set('taxId', e.target.value)} />
            {!taxValid && <p className="note danger">{t('customer_drawer.tax_id_invalid')}</p>}
          </Row>

          {isBusiness && (
            <Row label={t('customer_drawer.company_name')}>
              <input value={draft.companyName} onChange={(e) => set('companyName', e.target.value)} />
            </Row>
          )}

          <Row label={isBusiness ? t('customer_drawer.short_name') : t('customer_drawer.full_name')}>
            <input value={draft.name} onChange={(e) => set('name', e.target.value)} />
          </Row>

          <Row label={t('customer_drawer.phone')}>
            <input value={draft.phone} inputMode="tel" placeholder="(555) 123-4567"
              onChange={(e) => set('phone', e.target.value)} onBlur={() => set('phone', formatUsPhone(draft.phone))} />
          </Row>

          <Row label={t('customer_drawer.email')}>
            <input type="email" value={draft.email} onChange={(e) => set('email', e.target.value)} />
          </Row>

          <Row label={t('customer_drawer.address')}>
            <textarea rows={2} value={draft.addressLine1} onChange={(e) => set('addressLine1', e.target.value)} />
            <label className="check-line">
              <input type="checkbox" checked={draft.foreignAddress}
                onChange={(e) => set('foreignAddress', e.target.checked)} />
              {t('customer_drawer.foreign_address')}
            </label>
          </Row>

          <Row label={t('customer_drawer.zip')}>
            <input value={draft.zip} inputMode="numeric" maxLength={10} onChange={(e) => set('zip', e.target.value)} />
          </Row>

          <Row label={t('customer_drawer.city')}>
            <input value={draft.city} onChange={(e) => set('city', e.target.value)} />
          </Row>

          <Row label={t('customer_drawer.state_county')}>
            <div className="split">
              <select value={draft.state} disabled={draft.foreignAddress} onChange={(e) => set('state', e.target.value)}
                aria-label={t('customer_drawer.state')}>
                <option value="">{t('common.select')}</option>
                {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.name} ({s.code})</option>)}
              </select>
              <input value={draft.county} placeholder={t('customer_drawer.county')}
                aria-label={t('customer_drawer.county')} onChange={(e) => set('county', e.target.value)} />
            </div>
          </Row>

          <Row label={t('customer_drawer.exemption')}>
            <input value={draft.exemptionCertificate} onChange={(e) => set('exemptionCertificate', e.target.value)} />
          </Row>

          <Row label={t('customer_drawer.currency')}>
            <select value={draft.currencyCode} onChange={(e) => set('currencyCode', e.target.value)}>
              {CURRENCIES.map((c) => <option key={c.code} value={c.code}>{c.code} — {c.name}</option>)}
            </select>
          </Row>

          <Row label={t('customer_drawer.rate_type')}>
            <div className="seg" role="radiogroup">
              <button type="button" role="radio" aria-checked={draft.rateType === 'BUY'}
                className={draft.rateType === 'BUY' ? 'on' : ''} onClick={() => set('rateType', 'BUY')}>
                {t('customer_drawer.rate_buy')}</button>
              <button type="button" role="radio" aria-checked={draft.rateType === 'SELL'}
                className={draft.rateType === 'SELL' ? 'on' : ''} onClick={() => set('rateType', 'SELL')}>
                {t('customer_drawer.rate_sell')}</button>
            </div>
          </Row>
        </fieldset>

        <footer className="drawer-foot">
          {readOnly ? (
            <button onClick={onClose}>{t('common.close')}</button>
          ) : (
            <>
              <button onClick={onClose}>{t('common.cancel')}</button>
              <button className="primary" disabled={!canSave} onClick={save}>{t('customer_drawer.ok')}</button>
            </>
          )}
        </footer>
      </aside>
    </div>,
    document.body,
  );
}

function Row({ label, children }: { label: string; children: ReactNode }) {
  return (
    <div className="drawer-row">
      <label className="drawer-label">{label}</label>
      <div className="drawer-field">{children}</div>
    </div>
  );
}
