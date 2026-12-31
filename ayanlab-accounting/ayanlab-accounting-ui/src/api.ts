import { APP_ID, clearSession, getSession, SESSION_EXPIRED_EVENT } from './auth';

const BASE = '/accounting/api';

const PLATFORM_UI_URL = import.meta.env.VITE_PLATFORM_UI_URL ?? 'http://localhost:3102';

export class ApiError extends Error {}

/** Sends the user to the platform's subscription page, which shows the access status and the plans. */
function redirectToSubscription() {
  const url = new URL('/subscription', PLATFORM_UI_URL);
  url.searchParams.set('appId', APP_ID);
  url.searchParams.set('returnTo', window.location.origin);
  window.location.assign(url.toString());
}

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
  // 402: no active subscription for accounting. The subscription page takes over from here.
  if (res.status === 402) {
    redirectToSubscription();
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
export type CustomerType = 'BUSINESS' | 'INDIVIDUAL';
export type RateType = 'BUY' | 'SELL';
export interface Customer {
  id: number;
  /** Görünen ad (kısa isim) veya kişinin tam adı. */
  name: string;
  customerType: CustomerType;
  companyName?: string;
  /** EIN veya SSN, yalnızca rakam (9 hane). */
  taxId?: string;
  email?: string;
  phone?: string;
  addressLine1?: string;
  foreignAddress: boolean;
  shipState?: string;
  shipCity?: string;
  shipZip?: string;
  localityCode: string;
  exemptionCertificate?: string;
  currencyCode: string;
  rateType: RateType;
  /** Pasif müşteri listede kalır; yeni belgede seçim kısıtı henüz yok. */
  active: boolean;
}
export type CustomerInput = Omit<Customer, 'id' | 'localityCode'> & { localityCode?: string };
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
/** Depo kartı. name: resmi ad; address: adres satırı 1; addressLine2: oda/kat. Özet alanları liste için. */
export type WarehouseType = 'OWN' | 'WAREHOUSE_ONLY' | 'THIRD_PARTY' | 'TRANSIT';
export interface Warehouse {
  id: number;
  code: string;
  warehouseType: WarehouseType;
  contactName: string;
  contactPhone: string;
  allowNegativeStock: boolean;
  name: string;
  displayName: string;
  address: string;
  addressLine2: string;
  city: string;
  stateCode: string;
  postalCode: string;
  countryCode: string;
  foreignAddress: boolean;
  latitude?: number | null;
  longitude?: number | null;
  placeId: string;
  description: string;
  defaultWarehouse: boolean;
  active: boolean;
  productCount?: number;
  units?: number;
  costValue?: number;
  saleValue?: number;
}
export interface WarehouseInput {
  name: string;
  code?: string;
  warehouseType?: WarehouseType;
  contactName?: string;
  contactPhone?: string;
  allowNegativeStock?: boolean;
  displayName?: string;
  address?: string;
  addressLine2?: string;
  city?: string;
  stateCode?: string;
  postalCode?: string;
  countryCode?: string;
  foreignAddress?: boolean;
  latitude?: number;
  longitude?: number;
  placeId?: string;
  description?: string;
  defaultWarehouse?: boolean;
  active?: boolean;
}
export interface WarehouseLevel {
  productId: number;
  name: string;
  sku?: string;
  unit?: string;
  onHand: number;
  purchasePrice: number;
  unitPrice: number;
  costValue: number;
  saleValue: number;
}
export interface WarehouseDetail extends Warehouse {
  products: WarehouseLevel[];
}
export interface PlaceSuggestion {
  placeId: string;
  description: string;
}
export interface PlaceDetails {
  placeId?: string;
  formattedAddress?: string;
  addressLine1?: string;
  city?: string;
  state?: string;
  postalCode?: string;
  county?: string;
  countryCode?: string;
  latitude?: number | null;
  longitude?: number | null;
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
  status: TransferStatus;
  statusNote: string;
  createdBy: string;
  approvedBy: string;
  approvedAt?: string;
  completedBy: string;
  completedAt?: string;
  events?: TransferEvent[];
}
export interface DeliveryNoteInput {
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
  lines: StockLine[];
}
/** IN_PROGRESS → APPROVED → COMPLETED; IN_PROGRESS → CHANGES_REQUESTED (→ düzenle → IN_PROGRESS); IN_PROGRESS → REJECTED. */
export type TransferStatus = 'IN_PROGRESS' | 'CHANGES_REQUESTED' | 'APPROVED' | 'REJECTED' | 'COMPLETED';
export interface TransferEvent {
  action: string;
  actor?: string;
  note?: string;
  createdAt: string;
}
export interface StockTransfer {
  id: number;
  number: string;
  title: string;
  status: TransferStatus;
  statusNote: string;
  fromWarehouseId: number;
  toWarehouseId: number;
  deliveredBy?: string;
  receivedBy?: string;
  issueDate: string;
  shipAt?: string;
  createdBy: string;
  approvedBy: string;
  approvedAt?: string;
  completedBy: string;
  completedAt?: string;
  lines?: { productId: number; quantity: number }[];
  events?: TransferEvent[];
}
export interface TransferInput {
  title?: string;
  fromWarehouseId: number;
  toWarehouseId: number;
  deliveredBy?: string;
  receivedBy?: string;
  issueDate: string;
  shipAt?: string;
  lines: { productId: number; quantity: number }[];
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
  currencyCode: string;
  exchangeRate: number;
  totalUsd: number;
  invoiceId: number;
  lines: QuoteLine[];
}
export interface QuoteInput {
  customerId: number;
  issueDate: string;
  validUntil?: string;
  title?: string;
  conditions?: string;
  currencyCode?: string;
  exchangeRate?: number;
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

  /** Boş q: tüm müşteriler. Dolu q: ad, unvan, e-posta veya vergi no ile arama. */
  customers: (q?: string) => request<Customer[]>(`/customers${q ? `?q=${encodeURIComponent(q)}` : ''}`),
  createCustomer: (c: Partial<CustomerInput>) =>
    request<Customer>('/customers', { method: 'POST', body: JSON.stringify(c) }),
  updateCustomer: (id: number, c: Partial<CustomerInput>) =>
    request<Customer>(`/customers/${id}`, { method: 'PUT', body: JSON.stringify(c) }),
  setCustomerActive: (id: number, active: boolean) =>
    request<Customer>(`/customers/${id}/active`, { method: 'PUT', body: JSON.stringify({ active }) }),

  products: () => request<Product[]>('/products'),
  createProduct: (p: ProductInput) =>
    request<Product>('/products', { method: 'POST', body: JSON.stringify(p) }),
  updateProduct: (id: number, p: ProductInput) =>
    request<Product>(`/products/${id}`, { method: 'PUT', body: JSON.stringify(p) }),

  warehouses: () => request<Warehouse[]>('/stock/warehouses'),
  warehouse: (id: number) => request<WarehouseDetail>(`/stock/warehouses/${id}`),
  warehouseMovements: (id: number) => request<StockMovementRow[]>(`/stock/warehouses/${id}/movements`),
  createWarehouse: (w: WarehouseInput) =>
    request<Warehouse>('/stock/warehouses', { method: 'POST', body: JSON.stringify(w) }),
  updateWarehouse: (id: number, w: WarehouseInput) =>
    request<Warehouse>(`/stock/warehouses/${id}`, { method: 'PUT', body: JSON.stringify(w) }),
  placesAutocomplete: (input: string) =>
    request<PlaceSuggestion[]>(`/stock/places/autocomplete?input=${encodeURIComponent(input)}&lang=en-US`),
  placeDetails: (placeId: string) =>
    request<PlaceDetails>(`/stock/places/details?placeId=${encodeURIComponent(placeId)}&lang=en-US`),
  movements: () => request<StockMovementRow[]>('/stock/movements'),
  stockReport: () => request<StockReport>('/stock/report'),
  deliveryNotes: (direction?: 'OUT' | 'IN', status?: TransferStatus) => {
    const q = [direction ? `direction=${direction}` : '', status ? `status=${status}` : ''].filter(Boolean).join('&');
    return request<DeliveryNote[]>(`/stock/delivery-notes${q ? `?${q}` : ''}`);
  },
  deliveryNote: (id: number) => request<DeliveryNote>(`/stock/delivery-notes/${id}`),
  createDeliveryNote: (body: DeliveryNoteInput) =>
    request<DeliveryNote>('/stock/delivery-notes', { method: 'POST', body: JSON.stringify(body) }),
  updateDeliveryNote: (id: number, body: DeliveryNoteInput) =>
    request<DeliveryNote>(`/stock/delivery-notes/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
  deliveryAction: (id: number, action: 'approve' | 'reject' | 'request-changes' | 'complete', note?: string) =>
    request<DeliveryNote>(`/stock/delivery-notes/${id}/${action}`, {
      method: 'POST',
      body: action === 'complete' ? undefined : JSON.stringify({ note: note ?? null }),
    }),
  transfers: (status?: TransferStatus) =>
    request<StockTransfer[]>(`/stock/transfers${status ? `?status=${status}` : ''}`),
  transfer: (id: number) => request<StockTransfer>(`/stock/transfers/${id}`),
  createTransfer: (body: TransferInput) =>
    request<StockTransfer>('/stock/transfers', { method: 'POST', body: JSON.stringify(body) }),
  updateTransfer: (id: number, body: TransferInput) =>
    request<StockTransfer>(`/stock/transfers/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
  /** Onay işlemleri: approve | reject | request-changes (not zorunlu) ve complete (sevk bitti). */
  transferAction: (id: number, action: 'approve' | 'reject' | 'request-changes' | 'complete', note?: string) =>
    request<StockTransfer>(`/stock/transfers/${id}/${action}`, {
      method: 'POST',
      body: action === 'complete' ? undefined : JSON.stringify({ note: note ?? null }),
    }),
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

  // ---- Tedarikçi, çalışan, gider, kasa hareketi, çek, finans raporları ----
  suppliers: (q?: string) => request<Supplier[]>(`/suppliers${q ? `?q=${encodeURIComponent(q)}` : ''}`),
  supplier: (id: number) => request<Supplier>(`/suppliers/${id}`),
  createSupplier: (body: SupplierInput) =>
    request<Supplier>('/suppliers', { method: 'POST', body: JSON.stringify(body) }),
  updateSupplier: (id: number, body: SupplierInput) =>
    request<Supplier>(`/suppliers/${id}`, { method: 'PUT', body: JSON.stringify(body) }),

  employees: () => request<Employee[]>('/employees'),
  createEmployee: (body: EmployeeInput) =>
    request<Employee>('/employees', { method: 'POST', body: JSON.stringify(body) }),
  updateEmployee: (id: number, body: EmployeeInput) =>
    request<Employee>(`/employees/${id}`, { method: 'PUT', body: JSON.stringify(body) }),

  expenses: (status?: string) => request<Expense[]>(`/expenses${status ? `?status=${status}` : ''}`),
  expense: (id: number) => request<Expense>(`/expenses/${id}`),
  createExpense: (body: ExpenseInput) =>
    request<Expense>('/expenses', { method: 'POST', body: JSON.stringify(body) }),
  updateExpense: (id: number, body: ExpenseInput) =>
    request<Expense>(`/expenses/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
  payExpense: (id: number, body: ExpensePaymentInput) =>
    request<Expense>(`/expenses/${id}/payments`, { method: 'POST', body: JSON.stringify(body) }),

  cashTransactions: (accountId: number) => request<CashTxn[]>(`/cash-accounts/${accountId}/transactions`),
  addCashTransaction: (accountId: number, body: { direction: 'IN' | 'OUT'; amount: number; txnDate: string; description?: string }) =>
    request<CashTxn>(`/cash-accounts/${accountId}/transactions`, { method: 'POST', body: JSON.stringify(body) }),

  checks: (direction?: string) => request<CheckItem[]>(`/checks${direction ? `?direction=${direction}` : ''}`),
  createCheck: (body: CheckInput) =>
    request<CheckItem>('/checks', { method: 'POST', body: JSON.stringify(body) }),
  settleCheck: (id: number, body: { status: 'CLEARED' | 'BOUNCED'; clearedOn?: string; accountId?: number }) =>
    request<CheckItem>(`/checks/${id}/settle`, { method: 'POST', body: JSON.stringify(body) }),

  expenseReport: (from: string, to: string) =>
    request<ExpenseReport>(`/reports/expenses?from=${from}&to=${to}`),
  paymentReport: (from: string, to: string) =>
    request<PaymentReport>(`/reports/payments?from=${from}&to=${to}`),
  cashBankReport: (from: string, to: string) =>
    request<CashBankReport>(`/reports/cash-bank?from=${from}&to=${to}`),
  cashFlow: (mode: 'WEEKS' | 'MONTHS') => request<CashFlowReport>(`/reports/cash-flow?mode=${mode}`),

  stockCountGrid: (warehouseId: number) => request<StockCountRow[]>(`/stock/counts?warehouseId=${warehouseId}`),
  applyStockCount: (body: { warehouseId: number; note?: string; lines: { productId: number; countedQuantity: number }[] }) =>
    request<{ adjustedLines: number; netChange: number; reference: string }>('/stock/counts', { method: 'POST', body: JSON.stringify(body) }),
  productPriceHistory: (id: number) => request<PriceHistoryRow[]>(`/products/${id}/price-history`),
  productSales: (id: number) => request<ProductSale[]>(`/products/${id}/sales`),
  productPurchases: (id: number) => request<ProductPurchase[]>(`/products/${id}/purchases`),
  productStockHistory: (id: number) => request<ProductStockRow[]>(`/products/${id}/stock-history`),
};

export interface SupplierContact { name: string; email: string; phone: string; notes: string }
export interface Supplier {
  id: number; name: string; companyName: string; supplierType: 'BUSINESS' | 'INDIVIDUAL'; taxId: string; taxIdMasked: string;
  email: string; phone: string; fax: string; addressLine1: string; city: string; stateCode: string; postalCode: string;
  routingNumber: string; accountNumber: string; currencyCode: string; rateType: 'BUY' | 'SELL'; openingBalance: number;
  active: boolean; contacts?: SupplierContact[];
}
export type SupplierInput = Omit<Supplier, 'id' | 'active' | 'contacts' | 'taxIdMasked'> & { contacts: SupplierContact[] };
export interface Employee {
  id: number; fullName: string; email: string; ssnMasked: string; routingNumber: string; accountNumber: string;
  category: string; active: boolean;
}
export type EmployeeInput = { fullName: string; email?: string; ssn?: string; routingNumber?: string; accountNumber?: string; category?: string; active?: boolean };
export type ExpenseStatus = 'UNPAID' | 'PAID' | 'EMPLOYEE_PAID';
export interface ExpensePayment { amount: number; paidOn: string; method: string; accountId: number | null }
export interface Expense {
  id: number; number: string; title: string; supplierId: number | null; employeeId: number | null; category: string;
  tags: string; expenseDate: string; dueDate: string | null; taxRatePercent: number; subtotal: number; taxAmount: number;
  total: number; amountPaid: number; amountDue: number; paymentStatus: ExpenseStatus; payments?: ExpensePayment[];
}
export interface ExpensePaymentInput { amount: number; paidOn?: string; method?: string; accountId?: number | null }
export interface ExpenseInput {
  title: string; supplierId?: number | null; employeeId?: number | null; category?: string; tags?: string;
  expenseDate: string; dueDate?: string | null; taxRatePercent?: number; totalIncludingTax: number;
  paymentStatus?: ExpenseStatus; payment?: ExpensePaymentInput | null;
}
export interface CashTxn { id: number; direction: 'IN' | 'OUT'; amount: number; txnDate: string; description: string; source: string }
export interface CheckItem {
  id: number; direction: 'RECEIVED' | 'ISSUED'; checkNumber: string; bankName: string; partyName: string; amount: number;
  dueDate: string; accountId: number | null; status: 'PENDING' | 'CLEARED' | 'BOUNCED'; clearedOn: string | null;
}
export interface CheckInput { direction: 'RECEIVED' | 'ISSUED'; checkNumber: string; bankName?: string; partyName?: string; amount: number; dueDate: string; accountId?: number | null }
export interface ExpenseReport { from: string; to: string; rows: { category: string; count: number; total: number; paid: number; open: number }[]; total: number; open: number }
export interface PaymentReport { from: string; to: string; rows: { method: string; count: number; amount: number }[]; total: number }
export interface CashBankReport {
  from: string; to: string; rows: { id: number; name: string; accountType: string; currency: string; inflow: number; outflow: number; net: number; balance: number }[];
  totalInflow: number; totalOutflow: number; netFlow: number; totalBalance: number;
}
export interface CashFlowReport {
  today: string; mode: 'WEEKS' | 'MONTHS'; todayBalance: number; overdueReceipts: number; overduePayments: number;
  buckets: { label: string; start: string; end: string; receipts: number; payments: number; closing: number }[];
}
export interface StockCountRow { productId: number; sku: string; name: string; unit: string; systemQuantity: number }
export interface PriceHistoryRow { unitPrice: number; purchasePrice: number; changedAt: string; actor: string }
export interface ProductSale { invoiceId: number; invoiceNumber: string; issueDate: string; status: string; quantity: number; unitPrice: number; amount: number }
export interface ProductPurchase { deliveryNoteId: number; number: string; issueDate: string; quantity: number; counterparty: string }
export interface ProductStockRow { movedAt: string; warehouse: string; type: string; quantity: number; reference: string }
