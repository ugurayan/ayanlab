import type { ReactElement } from 'react';

/** Small stroke icon set, drawn on a 24px grid so it matches the rest of the UI without an extra dependency. */
export type IconName = 'dashboard' | 'invoices' | 'customers' | 'products' | 'reports' | 'settings' | 'bell'
  | 'stock' | 'warehouse' | 'transfer' | 'truck' | 'list' | 'history' | 'sales' | 'cash';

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
};

export function Icon({ name }: { name: IconName }) {
  return (
    <svg className="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={1.8}
      strokeLinecap="round" strokeLinejoin="round" aria-hidden="true" focusable="false">
      {PATHS[name]}
    </svg>
  );
}
