/** ABD standartlarında para birimi ve tarih biçimi (teklif ekranı). */

export type CurrencyInfo = { code: string; name: string };

export const CURRENCIES: CurrencyInfo[] = [
  { code: 'USD', name: 'US Dollar' },
  { code: 'EUR', name: 'Euro' },
  { code: 'GBP', name: 'British Pound' },
  { code: 'CAD', name: 'Canadian Dollar' },
  { code: 'MXN', name: 'Mexican Peso' },
  { code: 'TRY', name: 'Turkish Lira' },
  { code: 'JPY', name: 'Japanese Yen' },
  { code: 'CNY', name: 'Chinese Yuan' },
  { code: 'INR', name: 'Indian Rupee' },
  { code: 'AUD', name: 'Australian Dollar' },
  { code: 'CHF', name: 'Swiss Franc' },
];

/** Tutar: en-US biçimi ve para birimi sembolü (1,234.56 $ / € / £). */
export function formatAmount(n: number | string | null | undefined, currency = 'USD'): string {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency, currencyDisplay: 'symbol' })
    .format(Number(n ?? 0));
}

/** ISO tarih (YYYY-MM-DD) → MM/DD/YYYY. */
export function formatUsDate(iso: string | null | undefined): string {
  if (!iso) return '—';
  const [y, m, d] = iso.split('-');
  return y && m && d ? `${m}/${d}/${y}` : iso;
}

/** Bugünden n gün sonrası (YYYY-MM-DD). */
export function addDaysIso(fromIso: string, days: number): string {
  const d = new Date(`${fromIso}T00:00:00`);
  d.setDate(d.getDate() + days);
  return d.toISOString().slice(0, 10);
}

/** Telefon: (555) 123-4567; 10 hane dışında olduğu gibi bırakır. */
export function formatUsPhone(raw: string): string {
  const digits = raw.replace(/\D/g, '');
  if (digits.length !== 10) return raw;
  return `(${digits.slice(0, 3)}) ${digits.slice(3, 6)}-${digits.slice(6)}`;
}

/** EIN (XX-XXXXXXX) veya SSN (XXX-XX-XXXX) gösterimi; 9 hane değilse olduğu gibi. */
export function formatTaxId(raw: string | null | undefined, type: 'BUSINESS' | 'INDIVIDUAL' = 'BUSINESS'): string {
  const digits = (raw ?? '').replace(/\D/g, '');
  if (digits.length !== 9) return raw ?? '';
  return type === 'BUSINESS' ? `${digits.slice(0, 2)}-${digits.slice(2)}` : `${digits.slice(0, 3)}-${digits.slice(3, 5)}-${digits.slice(5)}`;
}
