import type { Permission, Role } from "../types/auth";

/**
 * HRM permission codes (`hrm:{resource}:{action}`), issued by the platform from
 * ayanlab-hrm-backend/src/main/resources/authz/*.json. Grants may use `*` for resource or action.
 */
export const P = {
  dashboardRead: "hrm:dashboard:read",
  profileRead: "hrm:profile:read",
  jobsRead: "hrm:jobs:read",
  tasksRead: "hrm:tasks:read",
  inboxRead: "hrm:inbox:read",
  orgsRead: "hrm:organizations:read",
  legalEntitiesRead: "hrm:legal_entities:read",
  brandsRead: "hrm:brands:read",
  locationsRead: "hrm:locations:read",
  shiftsRead: "hrm:shifts:read",
  shiftTemplatesRead: "hrm:shift_templates:read",
  shiftsCreate: "hrm:shifts:create",
  applicationsRead: "hrm:applications:read",
  workersRead: "hrm:workers:read",
  documentsRead: "hrm:documents:read",
  financeRead: "hrm:finance:read",
  transactionsRead: "hrm:transactions:read",
  auditRead: "hrm:audit:read",
  verificationRead: "hrm:verification:read",
  supportRead: "hrm:support:read",
  settingsRead: "hrm:settings:read",
  jobRolesRead: "hrm:job_roles:read",
  jobRolesCreate: "hrm:job_roles:create",
  industriesRead: "hrm:industries:read",
  skillsRead: "hrm:skills:read",
  skillsCreate: "hrm:skills:create",
  certificatesRead: "hrm:certificates:read",
  certificatesCreate: "hrm:certificates:create",
  documentTypesRead: "hrm:document_types:read",
  documentTypesCreate: "hrm:document_types:create",
  contractTypesRead: "hrm:contract_types:read",
  contactTypesRead: "hrm:contact_types:read",
  dressCodesRead: "hrm:dress_codes:read",
  freeTimeWindowsRead: "hrm:free_time_windows:read",
  expertiseLevelsRead: "hrm:expertise_levels:read",
  jobDocumentsRead: "hrm:job_documents:read",
  jobTemplatesRead: "hrm:job_templates:read"
} as const;

/** Mirrors PermissionCodes.fromLegacy: app:module:resource:action → app:resource:action. */
function normalize(code: string): string {
  const parts = code.split(":");
  return parts.length === 4 ? `${parts[0]}:${parts[2]}:${parts[3]}` : code;
}

/** Mirrors PermissionCodes.implies: same app; resource and action equal or "*". */
export function implies(grant: string, required: string): boolean {
  const [gApp, gResource, gAction] = normalize(grant).split(":");
  const [rApp, rResource, rAction] = normalize(required).split(":");
  if (!gApp || !rApp || gApp !== rApp) return false;
  return (gResource === "*" || gResource === rResource) && (gAction === "*" || gAction === rAction);
}

export function hasPermission(grants: Iterable<string>, required: string): boolean {
  for (const grant of grants) {
    if (implies(grant, required)) return true;
  }
  return false;
}

const BASE = [
  "hrm:dashboard:read",
  "hrm:profile:read", "hrm:profile:update",
  "hrm:inbox:read", "hrm:inbox:create",
  "hrm:support:read", "hrm:support:create",
  "hrm:settings:read"
];
const TAXONOMY_READ = [
  "hrm:job_roles:read", "hrm:industries:read", "hrm:skills:read",
  "hrm:certificates:read", "hrm:document_types:read",
  "hrm:contract_types:read", "hrm:contact_types:read", "hrm:dress_codes:read",
  "hrm:free_time_windows:read", "hrm:expertise_levels:read",
  "hrm:job_documents:read", "hrm:job_templates:read"
];
const SHIFT_MANAGE = ["hrm:shifts:*", "hrm:shift_templates:*", "hrm:jobs:*", "hrm:tasks:*", "hrm:job_templates:*"];
const ORG_STRUCTURE = ["hrm:organizations:*", "hrm:legal_entities:*", "hrm:brands:*", "hrm:locations:*"];
const DOCUMENT_REVIEW = [
  "hrm:documents:read", "hrm:documents:review",
  "hrm:verification:read", "hrm:verification:review"
];

/**
 * Mock mode only (VITE_USE_MOCKS): the real grants come from the platform login response.
 * Keep in sync with ayanlab-hrm-backend/src/main/resources/authz/roles.json.
 */
const ROLE_GRANTS: Record<string, Permission[]> = {
  PLATFORM_ADMIN: ["hrm:*:*"],
  ADMIN: ["hrm:*:*"],
  ORG_ADMIN: [
    ...BASE, ...ORG_STRUCTURE, ...SHIFT_MANAGE, "hrm:applications:*",
    "hrm:workers:read", ...DOCUMENT_REVIEW, "hrm:finance:read", "hrm:transactions:read",
    "hrm:audit:read", ...TAXONOMY_READ, "hrm:subscriptions:*"
  ],
  ORG_FINANCE: [...BASE, "hrm:finance:*", "hrm:transactions:*", "hrm:organizations:read", "hrm:audit:read"],
  LOCATION_MANAGER: [
    ...BASE, "hrm:locations:read", ...SHIFT_MANAGE, "hrm:applications:*", "hrm:workers:read",
    "hrm:documents:read", ...TAXONOMY_READ
  ],
  RECRUITER: [...BASE, ...SHIFT_MANAGE, "hrm:applications:*", "hrm:workers:read", "hrm:documents:read", ...TAXONOMY_READ],
  WORKER: [
    ...BASE, "hrm:shifts:read", "hrm:jobs:read",
    "hrm:applications:read", "hrm:applications:create", "hrm:applications:update",
    "hrm:documents:read", "hrm:documents:create", ...TAXONOMY_READ
  ],
  AGENT_ADMIN: [
    ...BASE, "hrm:organizations:*", ...SHIFT_MANAGE, "hrm:applications:*", "hrm:workers:read",
    "hrm:documents:read", "hrm:audit:read", ...TAXONOMY_READ
  ],
  AGENT_USER: [
    ...BASE, "hrm:organizations:read", ...SHIFT_MANAGE, "hrm:applications:*", "hrm:workers:read",
    "hrm:documents:read", ...TAXONOMY_READ
  ],
  VENDOR_USER: [...BASE, ...DOCUMENT_REVIEW],
  RIDER: [...BASE, "hrm:rides:*", "hrm:routes:read"],
  SYSTEM_ADMIN: BASE,
  STAFF: BASE,
  BUSINESS_ADMIN: BASE,
  BUSINESS_MEMBER: BASE,
  EMPLOYER: BASE,
  GUEST: ["hrm:dashboard:read", "hrm:jobs:read"]
};

/** Mock mode only; see {@link ROLE_GRANTS}. */
export function computePermissions(roles: Role[]): Permission[] {
  const set = new Set<Permission>();
  for (const r of roles) {
    for (const p of ROLE_GRANTS[r] ?? []) set.add(p);
  }
  return [...set];
}
