import { clearSession, getSession, SESSION_EXPIRED_EVENT } from './auth';

const BASE = '/accounting/api';

export class ApiError extends Error {}

async function request<T>(path: string, init?: RequestInit): Promise<T> {
  const session = getSession();
  const res = await fetch(BASE + path, {
    ...init,
    headers: {
      'Content-Type': 'application/json',
      ...(session ? { Authorization: `Bearer ${session.accessToken}` } : {}),
      ...(init?.headers ?? {}),
    },
  });
  const body = await res.json().catch(() => ({}));
  if (res.status === 401) {
    // Token süresi doldu veya geçersiz: oturumu bırak, App girişe döner.
    clearSession();
    window.dispatchEvent(new Event(SESSION_EXPIRED_EVENT));
  }
  if (!res.ok) {
    throw new ApiError(body.error ?? `HTTP ${res.status}`);
  }
  return body as T;
}

export interface Business {
  id: number;
  name: string;
  stateCode: string;
  timezone: string;
  nexusStates: string[];
}
export interface Customer {
  id: number;
  name: string;
  email?: string;
  shipState?: string;
  shipCity?: string;
  shipZip?: string;
  localityCode: string;
  exemptionCertificate?: string;
}
export interface Product {
  id: number;
  name: string;
  unitPrice: number;
  taxable: boolean;
  sku?: string;
  barcode?: string;
  category?: string;
  unit: string;
  trackStock: boolean;
  purchasePrice: number;
  criticalStock?: number;
  criticalAlert: boolean;
}
export interface ProductInput {
  name: string;
  unitPrice: number;
  taxable: boolean;
  sku?: string;
  barcode?: string;
  category?: string;
  unit?: string;
  trackStock?: boolean;
  purchasePrice?: number;
  criticalStock?: number;
  criticalAlert?: boolean;
  openingStock?: number;
  openingWarehouseId?: number;
}
export interface Warehouse {
  id: number;
  name: string;
  address?: string;
  stateCode?: string;
  active: boolean;
}
export interface StockMovementRow {
  id: number;
  productId: number;
  warehouseId: number;
  quantity: number;
  movementType: string;
  reference?: string;
  counterparty?: string;
  movedAt: string;
}
export interface StockLine {
  productId: number;
  quantity: number;
  unit?: string;
}
export interface DeliveryNote {
  id: number;
  number: string;
  direction: 'OUT' | 'IN';
  title?: string;
  warehouseId: number;
  customerId?: number;
  counterparty?: string;
  shipAddress?: string;
  shipCity?: string;
  shipZip?: string;
  shipState?: string;
  deliveryMethod: string;
  driverName?: string;
  vehiclePlate?: string;
  issueDate: string;
  shipAt?: string;
  lines?: StockLine[];
}
export interface StockTransfer {
  id: number;
  number: string;
  fromWarehouseId: number;
  toWarehouseId: number;
  deliveredBy?: string;
  receivedBy?: string;
  issueDate: string;
  shipAt?: string;
  lines?: { productId: number; quantity: number }[];
}
export interface PriceListLine {
  productId: number;
  basePrice: number;
  discountPercent: number;
  newPrice: number;
}
export interface PriceList {
  id: number;
  name: string;
  scope: 'ALL' | 'CATEGORY' | 'SELECTED';
  category?: string;
  bulkDiscountPercent?: number;
  lines?: PriceListLine[];
}
export interface StockReportRow {
  productId: number;
  name: string;
  sku?: string;
  unit: string;
  onHand: number;
  purchasePrice: number;
  unitPrice: number;
  costValue: number;
  saleValue: number;
  potentialProfit: number;
}
export interface StockReport {
  totals: { saleValue: number; costValue: number; potentialProfit: number };
  rows: StockReportRow[];
}
export interface InvoiceLine {
  productId?: number;
  description: string;
  quantity: number;
  unitPrice: number;
  amount: number;
  taxable: boolean;
}
export interface Invoice {
  id: number;
  number: string;
  status: string;
  customerId: number;
  issueDate: string;
  dueDate?: string;
  shipState?: string;
  exempt: boolean;
  subtotal: number;
  stateTax: number;
  localTax: number;
  taxTotal: number;
  total: number;
  amountPaid: number;
  balanceDue: number;
  lines: InvoiceLine[];
}
export interface TaxEstimate {
  shipState: string;
  taxableBase: number;
  stateTax: number;
  localTax: number;
  totalTax: number;
  nexusApplied: boolean;
  note?: string;
}
export interface StateRow {
  state: string;
  invoiceCount: number;
  salesSubtotal: number;
  stateTax: number;
  localTax: number;
  taxTotal: number;
}

export interface CashAccount {
  id: number;
  name: string;
  accountType: 'CASH' | 'BANK';
  currency: string;
  openingBalance: number;
  openingBalanceDate: string;
  active: boolean;
}
export interface CashReportRow {
  id: number;
  name: string;
  accountType: 'CASH' | 'BANK';
  currency: string;
  inflow: number;
  balance: number;
}
export interface CashReport {
  from: string;
  to: string;
  rows: CashReportRow[];
  totalInflow: number;
  totalBalance: number;
}
export interface DocumentTemplate {
  id: number;
  docType: 'INVOICE' | 'QUOTE';
  name: string;
  documentTitle: string;
  headerNote: string;
  footerNote: string;
  showTaxBreakdown: boolean;
  defaultTemplate: boolean;
}
export interface DocumentTemplateInput {
  docType: 'INVOICE' | 'QUOTE';
  name: string;
  documentTitle: string;
  headerNote?: string;
  footerNote?: string;
  showTaxBreakdown: boolean;
  defaultTemplate: boolean;
}
export interface QuoteLine {
  productId: number;
  description: string;
  quantity: number;
  unitPrice: number;
  amount: number;
  taxable: boolean;
}
export interface Quote {
  id: number;
  number: string;
  customerId: number;
  title: string;
  issueDate: string;
  validUntil: string;
  status: 'DRAFT' | 'SENT' | 'ACCEPTED' | 'REJECTED' | 'CONVERTED';
  conditions: string;
  shipState: string;
  exempt: boolean;
  subtotal: number;
  taxTotal: number;
  total: number;
  invoiceId: number;
  lines: QuoteLine[];
}
export interface QuoteInput {
  customerId: number;
  issueDate: string;
  validUntil?: string;
  title?: string;
  conditions?: string;
  lines: { productId?: number; description?: string; quantity: number; unitPrice?: number; taxable?: boolean }[];
}
export interface SalesReportRow {
  id: number;
  number: string;
  issueDate: string;
  customer: string;
  status: string;
  subtotal: number;
  taxTotal: number;
  total: number;
}
export interface SalesReport {
  rows: SalesReportRow[];
  totals: { subtotal: number; taxTotal: number; total: number };
}
export interface CollectionsReport {
  buckets: { key: string; count: number; amount: number }[];
  unplanned: number;
  overdue: number;
  collected: number;
  averageOverdueDays: number;
}
export interface IncomeExpenseReport {
  from: string;
  to: string;
  income: number;
  collected: number;
  expenses: number;
  expensesAvailable: boolean;
  net: number;
}
export const api = {
  /** Oturumdaki kullanıcının platform izinleri (accounting:<kaynak>:<işlem>). */
  authContext: () => request<{ permissions: string[]; email?: string }>('/authorization/context'),
  business: () => request<Business>('/business'),
  saveBusiness: (b: Omit<Business, 'id' | 'timezone'> & { timezone?: string }) =>
    request<Business>('/business', { method: 'PUT', body: JSON.stringify(b) }),

  customers: () => request<Customer[]>('/customers'),
  createCustomer: (c: Partial<Customer>) =>
    request<Customer>('/customers', { method: 'POST', body: JSON.stringify(c) }),

  products: () => request<Product[]>('/products'),
  createProduct: (p: ProductInput) =>
    request<Product>('/products', { method: 'POST', body: JSON.stringify(p) }),
  updateProduct: (id: number, p: ProductInput) =>
    request<Product>(`/products/${id}`, { method: 'PUT', body: JSON.stringify(p) }),

  warehouses: () => request<Warehouse[]>('/stock/warehouses'),
  createWarehouse: (w: { name: string; address?: string; stateCode?: string }) =>
    request<Warehouse>('/stock/warehouses', { method: 'POST', body: JSON.stringify(w) }),
  movements: () => request<StockMovementRow[]>('/stock/movements'),
  stockReport: () => request<StockReport>('/stock/report'),
  deliveryNotes: (direction: 'OUT' | 'IN') =>
    request<DeliveryNote[]>(`/stock/delivery-notes?direction=${direction}`),
  createDeliveryNote: (body: unknown) =>
    request<DeliveryNote>('/stock/delivery-notes', { method: 'POST', body: JSON.stringify(body) }),
  transfers: () => request<StockTransfer[]>('/stock/transfers'),
  createTransfer: (body: unknown) =>
    request<StockTransfer>('/stock/transfers', { method: 'POST', body: JSON.stringify(body) }),
  priceLists: () => request<PriceList[]>('/stock/price-lists'),
  createPriceList: (body: unknown) =>
    request<PriceList>('/stock/price-lists', { method: 'POST', body: JSON.stringify(body) }),

  invoices: () => request<Invoice[]>('/invoices'),
  createInvoice: (body: unknown) =>
    request<Invoice>('/invoices', { method: 'POST', body: JSON.stringify(body) }),
  sendInvoice: (id: number) => request<Invoice>(`/invoices/${id}/send`, { method: 'POST' }),
  pay: (id: number, body: { amount: number; paidOn: string; method: string }) =>
    request<Invoice>(`/invoices/${id}/payments`, { method: 'POST', body: JSON.stringify(body) }),

  estimate: (body: unknown) =>
    request<TaxEstimate>('/tax/estimate', { method: 'POST', body: JSON.stringify(body) }),

  cashAccounts: () => request<CashAccount[]>('/cash-accounts'),
  createCashAccount: (body: Omit<CashAccount, 'id' | 'active'> & { active?: boolean }) =>
    request<CashAccount>('/cash-accounts', { method: 'POST', body: JSON.stringify(body) }),
  updateCashAccount: (id: number, body: Omit<CashAccount, 'id'>) =>
    request<CashAccount>(`/cash-accounts/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
  cashReport: (from: string, to: string) =>
    request<CashReport>(`/reports/cash?from=${from}&to=${to}`),

  documentTemplates: (type: 'INVOICE' | 'QUOTE') =>
    request<DocumentTemplate[]>(`/document-templates?type=${type}`),
  createDocumentTemplate: (body: DocumentTemplateInput) =>
    request<DocumentTemplate>('/document-templates', { method: 'POST', body: JSON.stringify(body) }),
  updateDocumentTemplate: (id: number, body: DocumentTemplateInput) =>
    request<DocumentTemplate>(`/document-templates/${id}`, { method: 'PUT', body: JSON.stringify(body) }),

  quotes: () => request<Quote[]>('/quotes'),
  createQuote: (body: QuoteInput) =>
    request<Quote>('/quotes', { method: 'POST', body: JSON.stringify(body) }),
  quoteAction: (id: number, action: 'send' | 'accept' | 'reject') =>
    request<Quote>(`/quotes/${id}/${action}`, { method: 'POST' }),
  convertQuote: (id: number) =>
    request<{ quote: Quote; invoiceId: number; invoiceNumber: string }>(`/quotes/${id}/convert`, { method: 'POST' }),
  salesReport: (from: string, to: string) =>
    request<SalesReport>(`/reports/sales?from=${from}&to=${to}`),
  collectionsReport: (from: string, to: string) =>
    request<CollectionsReport>(`/reports/collections?from=${from}&to=${to}`),
  incomeExpenseReport: (from: string, to: string) =>
    request<IncomeExpenseReport>(`/reports/income-expense?from=${from}&to=${to}`),
  salesTax: (from: string, to: string) =>
    request<{ rows: StateRow[] }>(`/reports/sales-tax?from=${from}&to=${to}`),
};
