import type { PmsPersona } from "../types/auth";
import { MODULE_IDS, type ModuleId } from "./modules";

/**
 * Personas = platform ipms role codes (`ayanlab-platform/.../db/authz/ipms.json`).
 * Each one maps to a Buildium user role and to the modules it may open.
 * Access to a page = persona allows the module AND the organization bought the module.
 */
export type PersonaMeta = {
  /** i18n key under `personas.<key>` */
  key: string;
  /** Buildium user role this persona mirrors */
  buildiumRole: string;
  /** Page shown right after sign-in */
  landing: string;
  /** Modules this persona may open (before purchase check) */
  modules: ModuleId[];
};

const ALL = [...MODULE_IDS];

export const PERSONA_META: Record<PmsPersona, PersonaMeta> = {
  ORGANIZATION_ADMINISTRATOR: {
    key: "organizationAdministrator",
    buildiumRole: "Administrator",
    landing: "/app/dashboard",
    modules: ALL
  },
  PROPERTY_MANAGER: {
    key: "propertyManager",
    buildiumRole: "Property Manager",
    landing: "/app/dashboard",
    modules: [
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
    ]
  },
  LEASING_AGENT: {
    key: "leasingAgent",
    buildiumRole: "Leasing Agent",
    landing: "/app/dashboard",
    modules: ["IPMS_CORE", "IPMS_RENTALS", "IPMS_LEASING", "IPMS_COMMUNICATION"]
  },
  ACCOUNTANT: {
    key: "accountant",
    buildiumRole: "Accountant",
    landing: "/app/dashboard",
    modules: ["IPMS_CORE", "IPMS_RENTALS", "IPMS_ACCOUNTING", "IPMS_ANALYTICS"]
  },
  COMMUNITY_ASSOCIATION_MANAGER: {
    key: "communityAssociationManager",
    buildiumRole: "Community Association Manager",
    landing: "/app/dashboard",
    modules: ["IPMS_CORE", "IPMS_ASSOCIATIONS", "IPMS_ACCOUNTING", "IPMS_COMMUNICATION", "IPMS_PORTALS", "IPMS_ANALYTICS"]
  },
  MAINTENANCE_ORGANIZATION: {
    key: "maintenanceManager",
    buildiumRole: "Maintenance Manager",
    landing: "/app/dashboard",
    modules: ["IPMS_CORE", "IPMS_MAINTENANCE", "IPMS_COMMUNICATION"]
  },
  MAINTENANCE_STAFF: {
    key: "maintenanceWorker",
    buildiumRole: "Maintenance Worker",
    landing: "/app/tasks",
    modules: ["IPMS_CORE", "IPMS_MAINTENANCE"]
  },
  VENDOR: {
    key: "vendor",
    buildiumRole: "Vendor",
    landing: "/app/maintenance/work-orders",
    modules: ["IPMS_CORE", "IPMS_MAINTENANCE"]
  },
  PROPERTY_OWNER: {
    key: "rentalOwner",
    buildiumRole: "Rental Owner",
    landing: "/app/portals/owner",
    modules: ["IPMS_CORE", "IPMS_RENTALS", "IPMS_ACCOUNTING", "IPMS_PORTALS"]
  },
  TENANT: {
    key: "resident",
    buildiumRole: "Resident",
    landing: "/app/portals/tenant",
    modules: ["IPMS_CORE", "IPMS_PORTALS", "IPMS_MAINTENANCE", "IPMS_COMMUNICATION"]
  },
  FIELD_STAFF: {
    key: "fieldStaff",
    buildiumRole: "Field staff (TR)",
    landing: "/app/dashboard",
    modules: ["IPMS_CORE", "IPMS_MAINTENANCE", "IPMS_TR_COMPLIANCE"]
  }
};

export const PERSONA_IDS = Object.keys(PERSONA_META) as PmsPersona[];

/** Modules any of the user's personas may open. */
export function personaAllowedModules(roles: PmsPersona[]): Set<ModuleId> {
  const out = new Set<ModuleId>();
  for (const r of roles) {
    for (const m of PERSONA_META[r]?.modules ?? []) out.add(m);
  }
  return out;
}

/** Page to open after sign-in: the first persona's landing page. */
export function landingForRoles(roles: PmsPersona[]): string {
  const first = roles[0];
  return first ? PERSONA_META[first].landing : "/app/dashboard";
}
