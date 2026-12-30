import type { ReactElement } from 'react';

/** Small stroke icon set, drawn on a 24px grid so it matches the rest of the UI without an extra dependency. */
export type IconName = 'dashboard' | 'invoices' | 'customers' | 'products' | 'reports' | 'settings' | 'bell'
  | 'stock' | 'warehouse' | 'transfer' | 'truck' | 'list' | 'history' | 'sales' | 'cash'
  | 'receipt' | 'badge' | 'check' | 'bank' | 'wave' | 'clipboard' | 'tag' | 'layout' | 'package' | 'shield'
  | 'percent' | 'store' | 'pie' | 'sun' | 'moon' | 'expand' | 'compress';

const PATHS: Record<IconName, ReactElement> = {
  dashboard: (<>
    <rect x="3" y="3" width="7" height="9" rx="2" />
    <rect x="14" y="3" width="7" height="5" rx="2" />
    <rect x="14" y="12" width="7" height="9" rx="2" />
    <rect x="3" y="16" width="7" height="5" rx="2" />
  </>),
  invoices: (<>
    <path d="M14 3H7a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V8z" />
    <path d="M14 3v5h5" />
    <path d="M9 13h6M9 17h4" />
  </>),
  customers: (<>
    <circle cx="9" cy="8" r="3.5" />
    <path d="M2.5 20a6.5 6.5 0 0 1 13 0" />
    <path d="M16 4.6a3.5 3.5 0 0 1 0 6.8M18 14.2a6.5 6.5 0 0 1 3.5 5.8" />
  </>),
  products: (<>
    <path d="M12 2.8 20 7.2v9.6L12 21.2 4 16.8V7.2z" />
    <path d="M4 7.2 12 11.6l8-4.4M12 11.6v9.6" />
  </>),
  reports: (<>
    <path d="M4 20V5M4 20h16" />
    <rect x="7.5" y="12" width="2.6" height="5" rx="1" />
    <rect x="12" y="8" width="2.6" height="9" rx="1" />
    <rect x="16.5" y="5" width="2.6" height="12" rx="1" />
  </>),
  settings: (<>
    <path d="M4 7h9M17 7h3M4 17h3M11 17h9" />
    <circle cx="15" cy="7" r="2" />
    <circle cx="9" cy="17" r="2" />
  </>),
  stock: (<>
    <path d="M12 3 3 7.5l9 4.5 9-4.5z" />
    <path d="M3 12.5l9 4.5 9-4.5M3 17l9 4.5 9-4.5" />
  </>),
  warehouse: (<>
    <path d="M3 10 12 4l9 6v10H3z" />
    <path d="M8 20v-6h8v6" />
  </>),
  transfer: (<>
    <path d="M4 8h13l-3-3M20 16H7l3 3" />
  </>),
  truck: (<>
    <path d="M3 6h11v10H3zM14 10h4l3 3v3h-7" />
    <circle cx="7" cy="17.5" r="1.8" />
    <circle cx="17" cy="17.5" r="1.8" />
  </>),
  list: (<>
    <path d="M9 6h11M9 12h11M9 18h11" />
    <circle cx="4.5" cy="6" r="1" />
    <circle cx="4.5" cy="12" r="1" />
    <circle cx="4.5" cy="18" r="1" />
  </>),
  history: (<>
    <path d="M3 12a9 9 0 1 0 3-6.7L3 8" />
    <path d="M3 3v5h5M12 7v5l3 2" />
  </>),
  sales: (<>
    <path d="M12 3v11M7.5 9.5 12 14l4.5-4.5" />
    <path d="M4 15v3.5A2.5 2.5 0 0 0 6.5 21h11a2.5 2.5 0 0 0 2.5-2.5V15" />
  </>),
  cash: (<>
    <rect x="3" y="6" width="18" height="12" rx="2" />
    <circle cx="12" cy="12" r="2.5" />
    <path d="M6.5 9.5v.01M17.5 14.5v.01" />
  </>),
  bell: (<>
    <path d="M6 9a6 6 0 0 1 12 0c0 5.5 2 7 2 7H4s2-1.5 2-7" />
    <path d="M10.3 20a1.9 1.9 0 0 0 3.4 0" />
  </>),
  receipt: (<><path d="M6 3h12v18l-3-2-3 2-3-2-3 2z" /><path d="M9 8h6M9 12h6" /></>),
  badge: (<><rect x="4" y="4" width="16" height="16" rx="2" /><circle cx="12" cy="11" r="2.5" /><path d="M8 17a4 4 0 0 1 8 0" /></>),
  check: (<><rect x="4" y="3" width="16" height="18" rx="2" /><path d="m8.5 12.5 2.5 2.5 4.5-5" /></>),
  bank: (<><path d="M3 9.5 12 4l9 5.5" /><path d="M5 10v8M9.5 10v8M14.5 10v8M19 10v8" /><path d="M3 20.5h18" /></>),
  wave: (<><path d="M3 12c2.5-4 4.5-4 6 0s3.5 4 6 0 3.5-4 6 0" /><path d="M3 18c2.5-4 4.5-4 6 0s3.5 4 6 0 3.5-4 6 0" /></>),
  clipboard: (<><rect x="5" y="4" width="14" height="17" rx="2" /><path d="M9 4V3h6v1M9 12h6M9 16h4" /></>),
  tag: (<><path d="M3 12.5V4a1 1 0 0 1 1-1h8.5L21 11.5 12.5 20z" /><circle cx="8" cy="8" r="1.5" /></>),
  layout: (<><rect x="3" y="3" width="18" height="18" rx="2" /><path d="M3 9h18M9 21V9" /></>),
  package: (<><path d="M3.5 7.5 12 3l8.5 4.5v9L12 21l-8.5-4.5z" /><path d="M3.5 7.5 12 12l8.5-4.5M12 12v9" /></>),
  shield: (<><path d="M12 3 4.5 6v5.5c0 4.6 3.2 8.4 7.5 9.5 4.3-1.1 7.5-4.9 7.5-9.5V6z" /><path d="m9 12 2 2 4-4" /></>),
  percent: (<><path d="M19 5 5 19" /><circle cx="7" cy="7" r="2.5" /><circle cx="17" cy="17" r="2.5" /></>),
  store: (<><path d="M4 9.5 5.5 4h13L20 9.5" /><path d="M4 9.5h16v10.5H4z" /><path d="M9.5 20v-5h5v5" /></>),
  pie: (<><path d="M12 3a9 9 0 1 0 9 9h-9z" /><path d="M15 3.5A9 9 0 0 1 20.5 9H15z" /></>),
  sun: (<><circle cx="12" cy="12" r="4" /><path d="M12 2.5v2.2M12 19.3v2.2M2.5 12h2.2M19.3 12h2.2M5.3 5.3l1.6 1.6M17.1 17.1l1.6 1.6M5.3 18.7l1.6-1.6M17.1 6.9l1.6-1.6" /></>),
  moon: (<><path d="M20 14.5A8 8 0 0 1 9.5 4a8 8 0 1 0 10.5 10.5z" /></>),
  expand: (<><path d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5" /></>),
  compress: (<><path d="M9 4v5H4M15 4v5h5M9 20v-5H4M15 20v-5h5" /></>),
};

export function Icon({ name }: { name: IconName }) {
  return (
    <svg className="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={1.8}
      strokeLinecap="round" strokeLinejoin="round" aria-hidden="true" focusable="false">
      {PATHS[name]}
    </svg>
  );
}
