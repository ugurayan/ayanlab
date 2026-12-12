import type { PmsPersona } from "../types/auth";
import { PERSONA_IDS } from "./personas";

export type DashboardWidgetId =
  | "balances"
  | "tasks"
  | "maintenance"
  | "insurance"
  | "expiringLeases"
  | "listings"
  | "activity"
  | "violations"
  | "bank"
  | "patrol"
  | "billsEft";

export type DashboardWidgetDef = {
  id: DashboardWidgetId;
  titleKey: string;
  href: string;
  roles: PmsPersona[];
};

const MANAGEMENT: PmsPersona[] = ["ORGANIZATION_ADMINISTRATOR", "PROPERTY_MANAGER"];

export const DASHBOARD_WIDGETS: DashboardWidgetDef[] = [
  {
    id: "balances",
    titleKey: "dashboard.widgets.balances",
    href: "/app/rentals/balances",
    roles: [...MANAGEMENT, "ACCOUNTANT", "LEASING_AGENT", "PROPERTY_OWNER"]
  },
  {
    id: "tasks",
    titleKey: "dashboard.widgets.tasks",
    href: "/app/tasks",
    roles: [
      ...MANAGEMENT,
      "LEASING_AGENT",
      "COMMUNITY_ASSOCIATION_MANAGER",
      "MAINTENANCE_ORGANIZATION",
      "MAINTENANCE_STAFF",
      "FIELD_STAFF"
    ]
  },
  {
    id: "maintenance",
    titleKey: "dashboard.widgets.maintenance",
    href: "/app/maintenance/requests",
    roles: [...MANAGEMENT, "MAINTENANCE_ORGANIZATION", "MAINTENANCE_STAFF", "VENDOR", "FIELD_STAFF", "TENANT"]
  },
  {
    id: "insurance",
    titleKey: "dashboard.widgets.insurance",
    href: "/app/rentals/tenants",
    roles: [...MANAGEMENT, "LEASING_AGENT"]
  },
  {
    id: "expiringLeases",
    titleKey: "dashboard.widgets.expiringLeases",
    href: "/app/leasing/renewals",
    roles: [...MANAGEMENT, "LEASING_AGENT"]
  },
  {
    id: "listings",
    titleKey: "dashboard.widgets.listings",
    href: "/app/leasing/listings",
    roles: [...MANAGEMENT, "LEASING_AGENT"]
  },
  {
    id: "activity",
    titleKey: "dashboard.widgets.activity",
    href: "/app/dashboard",
    roles: [...PERSONA_IDS]
  },
  {
    id: "violations",
    titleKey: "dashboard.widgets.violations",
    href: "/app/associations/violations",
    roles: [...MANAGEMENT, "COMMUNITY_ASSOCIATION_MANAGER", "PROPERTY_OWNER"]
  },
  {
    id: "bank",
    titleKey: "dashboard.widgets.bank",
    href: "/app/accounting/bank",
    roles: [...MANAGEMENT, "ACCOUNTANT"]
  },
  {
    id: "billsEft",
    titleKey: "dashboard.widgets.billsEft",
    href: "/app/accounting/eft",
    roles: [...MANAGEMENT, "ACCOUNTANT"]
  },
  {
    id: "patrol",
    titleKey: "dashboard.widgets.patrol",
    href: "/app/tr/patrol",
    roles: [...MANAGEMENT, "FIELD_STAFF"]
  }
];

/** Widget order per persona (widgets not listed here are appended in catalog order). */
const DEFAULT_ORDER: Record<PmsPersona, DashboardWidgetId[]> = {
  ORGANIZATION_ADMINISTRATOR: ["balances", "bank", "tasks", "maintenance", "expiringLeases", "listings", "violations", "activity"],
  PROPERTY_MANAGER: ["balances", "tasks", "maintenance", "insurance", "expiringLeases", "listings", "activity", "violations", "bank"],
  LEASING_AGENT: ["listings", "expiringLeases", "insurance", "balances", "tasks", "activity", "maintenance"],
  ACCOUNTANT: ["bank", "billsEft", "balances", "violations", "activity", "tasks"],
  COMMUNITY_ASSOCIATION_MANAGER: ["violations", "tasks", "billsEft", "activity", "balances"],
  MAINTENANCE_ORGANIZATION: ["maintenance", "tasks", "activity"],
  MAINTENANCE_STAFF: ["tasks", "maintenance", "activity"],
  VENDOR: ["maintenance", "activity"],
  PROPERTY_OWNER: ["balances", "violations", "activity"],
  TENANT: ["maintenance", "activity"],
  FIELD_STAFF: ["maintenance", "tasks", "patrol", "activity"]
};

/** Highest-priority persona decides the default widget set when a user holds several. */
const PRIORITY: PmsPersona[] = [
  "ORGANIZATION_ADMINISTRATOR",
  "PROPERTY_MANAGER",
  "COMMUNITY_ASSOCIATION_MANAGER",
  "ACCOUNTANT",
  "LEASING_AGENT",
  "MAINTENANCE_ORGANIZATION",
  "FIELD_STAFF",
  "MAINTENANCE_STAFF",
  "VENDOR",
  "PROPERTY_OWNER",
  "TENANT"
];

export function primaryPersona(roles: PmsPersona[]): PmsPersona {
  for (const r of PRIORITY) {
    if (roles.includes(r)) return r;
  }
  return roles[0] ?? "PROPERTY_MANAGER";
}

export function widgetsForRole(role: PmsPersona): DashboardWidgetDef[] {
  const allowed = new Set(DASHBOARD_WIDGETS.filter((w) => w.roles.includes(role)).map((w) => w.id));
  const order = DEFAULT_ORDER[role].filter((id) => allowed.has(id));
  for (const w of DASHBOARD_WIDGETS) {
    if (w.roles.includes(role) && !order.includes(w.id)) order.push(w.id);
  }
  return order
    .map((id) => DASHBOARD_WIDGETS.find((w) => w.id === id))
    .filter((w): w is DashboardWidgetDef => !!w);
}

export function defaultWidgetIds(role: PmsPersona): DashboardWidgetId[] {
  return widgetsForRole(role).map((w) => w.id);
}
