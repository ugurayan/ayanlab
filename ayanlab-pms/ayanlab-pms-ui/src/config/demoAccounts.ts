/**
 * Demo login personas — one per Buildium user role. Mirrors platform `db/authz/ipms.json` demo users
 * (re-created on every platform backend start by AuthorizationCatalogLoader).
 */
export type DemoLoginAccount = {
  email: string;
  label: string;
  hint: string;
};

export const DEMO_LOGIN_ACCOUNTS: DemoLoginAccount[] = [
  {
    email: "orgadmin@demo.ayanlab",
    label: "Administrator",
    hint: "Everything the organization bought; users and settings"
  },
  {
    email: "pm@demo.ayanlab",
    label: "Property Manager",
    hint: "Rentals, leasing, associations, maintenance, portals"
  },
  {
    email: "leasing@demo.ayanlab",
    label: "Leasing Agent",
    hint: "Listings, applicants, leases, renewals"
  },
  {
    email: "accountant@demo.ayanlab",
    label: "Accountant",
    hint: "Ledger, banking, bills, EFT (Analytics is not purchased → upsell)"
  },
  {
    email: "association@demo.ayanlab",
    label: "Community Association Manager",
    hint: "Associations, violations, architectural requests, association accounts"
  },
  {
    email: "maintenance@demo.ayanlab",
    label: "Maintenance Manager",
    hint: "Requests, work orders, vendors"
  },
  {
    email: "worker@demo.ayanlab",
    label: "Maintenance Worker",
    hint: "My tasks and assigned work orders only"
  },
  {
    email: "vendor@demo.ayanlab",
    label: "Vendor",
    hint: "Vendor portal: work orders assigned to my company"
  },
  {
    email: "owner@demo.ayanlab",
    label: "Rental Owner",
    hint: "Owner portal: statements, balances, leases on my properties"
  },
  {
    email: "tenant@demo.ayanlab",
    label: "Resident",
    hint: "Resident portal: balance, maintenance requests, announcements"
  },
  {
    email: "field@demo.ayanlab",
    label: "Field staff",
    hint: "Patrol and on-site checks (TR operations)"
  }
];

/** Compact list for header persona switcher (mock only). */
export const DEMO_ACCOUNTS = DEMO_LOGIN_ACCOUNTS.map(({ email, label }) => ({ email, label }));
