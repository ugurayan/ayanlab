/**
 * Sellable PMS modules (Buildium-style sidebar split into per-module products).
 *
 * Source of truth for ids and monthly prices is the platform catalog:
 *   ayanlab-platform/ayanlab-platform-backend/src/main/resources/db/subscription-data.json (appCode `ipms`)
 * Keep `monthlyCents` identical to that file. Platform `authz/ipms.json` defines the permission side.
 */
export const MODULE_IDS = [
  "IPMS_CORE",
  "IPMS_RENTALS",
  "IPMS_LEASING",
  "IPMS_ASSOCIATIONS",
  "IPMS_ACCOUNTING",
  "IPMS_MAINTENANCE",
  "IPMS_COMMUNICATION",
  "IPMS_PORTALS",
  "IPMS_ANALYTICS",
  "IPMS_TR_COMPLIANCE"
] as const;

export type ModuleId = (typeof MODULE_IDS)[number];

export type ModuleDef = {
  id: ModuleId;
  /** i18n key under `modules.<key>` */
  key: string;
  /** Monthly price in US cents. 0 = included with the core subscription. */
  monthlyCents: number;
  /** Buildium sidebar item(s) this module corresponds to (reference only). */
  buildiumRef: string;
};

export const MODULES: Record<ModuleId, ModuleDef> = {
  IPMS_CORE: { id: "IPMS_CORE", key: "core", monthlyCents: 0, buildiumRef: "Dashboard, Tasks, Files, Settings, Shortcuts" },
  IPMS_RENTALS: { id: "IPMS_RENTALS", key: "rentals", monthlyCents: 4900, buildiumRef: "Rentals" },
  IPMS_LEASING: { id: "IPMS_LEASING", key: "leasing", monthlyCents: 2900, buildiumRef: "Leasing" },
  IPMS_ASSOCIATIONS: { id: "IPMS_ASSOCIATIONS", key: "associations", monthlyCents: 3900, buildiumRef: "Associations" },
  IPMS_ACCOUNTING: { id: "IPMS_ACCOUNTING", key: "accounting", monthlyCents: 5900, buildiumRef: "Accounting" },
  IPMS_MAINTENANCE: { id: "IPMS_MAINTENANCE", key: "maintenance", monthlyCents: 2900, buildiumRef: "Maintenance" },
  IPMS_COMMUNICATION: { id: "IPMS_COMMUNICATION", key: "communication", monthlyCents: 1900, buildiumRef: "Communication" },
  IPMS_PORTALS: { id: "IPMS_PORTALS", key: "portals", monthlyCents: 1900, buildiumRef: "Resident Center, owner/tenant portals, Public site" },
  IPMS_ANALYTICS: { id: "IPMS_ANALYTICS", key: "analytics", monthlyCents: 2500, buildiumRef: "Analytics Hub, advanced Reports" },
  IPMS_TR_COMPLIANCE: { id: "IPMS_TR_COMPLIANCE", key: "trCompliance", monthlyCents: 2500, buildiumRef: "Regional (TR) operations" }
};

export const MODULE_LIST: ModuleDef[] = MODULE_IDS.map((id) => MODULES[id]);

export function formatMonthlyPrice(cents: number, locale = "en-US"): string {
  return new Intl.NumberFormat(locale, { style: "currency", currency: "USD", maximumFractionDigits: 0 }).format(cents / 100);
}
