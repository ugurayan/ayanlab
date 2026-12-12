/**
 * Demo login personas — one per Buildium user role. Mirrors platform `db/authz/ipms.json` demo users
 * (re-created on every platform backend start by AuthorizationCatalogLoader). Password for all: `password`.
 */
export type DemoLoginAccount = {
  email: string;
  label: string;
  hint: string;
  password: string;
};

export const DEMO_LOGIN_ACCOUNTS: DemoLoginAccount[] = [
  {
    email: "orgadmin@demo.ayanlab",
    label: "Administrator",
    hint: "Everything the organization bought; users and settings",
    password: "password"
  },
  {
    email: "pm@demo.ayanlab",
    label: "Property Manager",
    hint: "Rentals, leasing, associations, maintenance, portals",
    password: "password"
  },
  {
    email: "leasing@demo.ayanlab",
    label: "Leasing Agent",
    hint: "Listings, applicants, leases, renewals",
    password: "password"
  },
  {
    email: "accountant@demo.ayanlab",
    label: "Accountant",
    hint: "Ledger, banking, bills, EFT (Analytics is not purchased → upsell)",
    password: "password"
  },
  {
    email: "association@demo.ayanlab",
    label: "Community Association Manager",
    hint: "Associations, violations, architectural requests, association accounts",
    password: "password"
  },
  {
    email: "maintenance@demo.ayanlab",
    label: "Maintenance Manager",
    hint: "Requests, work orders, vendors",
    password: "password"
  },
  {
    email: "worker@demo.ayanlab",
    label: "Maintenance Worker",
    hint: "My tasks and assigned work orders only",
    password: "password"
  },
  {
    email: "vendor@demo.ayanlab",
    label: "Vendor",
    hint: "Vendor portal: work orders assigned to my company",
    password: "password"
  },
  {
    email: "owner@demo.ayanlab",
    label: "Rental Owner",
    hint: "Owner portal: statements, balances, leases on my properties",
    password: "password"
  },
  {
    email: "tenant@demo.ayanlab",
    label: "Resident",
    hint: "Resident portal: balance, maintenance requests, announcements",
    password: "password"
  },
  {
    email: "field@demo.ayanlab",
    label: "Field staff",
    hint: "Patrol and on-site checks (TR operations)",
    password: "password"
  }
];

/** Compact list for header persona switcher (mock only). */
export const DEMO_ACCOUNTS = DEMO_LOGIN_ACCOUNTS.map(({ email, label }) => ({ email, label }));
