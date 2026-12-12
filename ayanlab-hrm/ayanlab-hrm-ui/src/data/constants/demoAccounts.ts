/** Shared password for every seeded demo / test account. */
export const DEMO_PASSWORD = "password";

/**
 * Demo account groups. Mirrors the seed in `ayanlab-hrm-backend/src/main/resources/authz/users.json`
 * (and the platform copy in `ayanlab-platform/.../db/authz/hrm.json`).
 */
export type DemoAccountGroup =
  | "platform"
  | "admin"
  | "organization"
  | "worker"
  | "multi";

export type DemoAccount = {
  email: string;
  role: string;
  mainRole: string;
  group: DemoAccountGroup;
  /** Short note shown under the email on the login picker */
  note?: string;
};

export const DEMO_ACCOUNT_GROUP_LABEL: Record<DemoAccountGroup, string> = {
  platform: "Platform (Core + HRM)",
  admin: "HRM admin / system",
  organization: "Organization",
  worker: "Worker",
  multi: "Multi-profile"
};

/**
 * Test-access accounts published via `authz/users.json` into the platform DB.
 * Login UI fills email + password when a row is clicked.
 * Accounts with the `not-approved.` prefix have profile `RegistrationStatus=Pending`; all other demo accounts are Approved.
 */
export const demoAccounts: DemoAccount[] = [
  // Platform — Core-level and cross-app
  {
    email: "superuser@platform.test",
    role: "SUPER_ADMIN",
    mainRole: "Super User",
    group: "platform",
    note: "Core god mode + every HRM permission (hrm:*:*) — sees everything"
  },
  {
    email: "platform.admin@platform.test",
    role: "ADMIN",
    mainRole: "Platform Admin",
    group: "platform",
    note: "Core ADMIN + HRM Platform Admin — full access, no god-mode bypass"
  },
  {
    email: "next.is.future@icloud.com",
    role: "PLATFORM_ADMIN",
    mainRole: "Owner",
    group: "platform",
    note: "Owner login — PLATFORM_ADMIN + SYSTEM_ADMIN"
  },

  // HRM admin / system (doc 09 review and operations roles)
  { email: "admin.full@hrm.test", role: "ADMIN", mainRole: "HRM Full Admin", group: "admin", note: "All HRM permissions" },
  { email: "admin.app-owner@hrm.test", role: "APP_OWNER", mainRole: "App Owner", group: "admin", note: "Rules / catalogs — no solo document approve" },
  { email: "admin.sysadmin@hrm.test", role: "SYSADMIN", mainRole: "Sysadmin", group: "admin", note: "Accounts & settings — no document content" },
  { email: "admin.senior-reviewer@hrm.test", role: "SENIOR_REVIEWER", mainRole: "Senior Reviewer", group: "admin", note: "All review queues + bulk" },
  { email: "admin.reviewer@hrm.test", role: "REVIEWER", mainRole: "Reviewer", group: "admin", note: "Assigned review queues" },
  { email: "admin.employer-verifier@hrm.test", role: "EMPLOYER_VERIFIER", mainRole: "Employer Verifier", group: "admin", note: "Employer registration / listing only" },
  { email: "admin.auditor@hrm.test", role: "AUDITOR", mainRole: "Auditor", group: "admin", note: "Audit + reports read-only" },
  { email: "admin.support@hrm.test", role: "SUPPORT", mainRole: "Support", group: "admin", note: "Help desk — no documents" },
  { email: "admin.users-only@hrm.test", role: "SYSTEM_ADMIN", mainRole: "Users module", group: "admin", note: "Users module only" },
  { email: "admin.orgs-only@hrm.test", role: "SYSTEM_ADMIN", mainRole: "Orgs module", group: "admin", note: "Organizations module only" },
  { email: "admin.system@hrm.test", role: "DEMO_SYSTEM_ADMIN", mainRole: "HRM System Admin", group: "admin", note: "Users, orgs, taxonomy, audit" },
  { email: "admin.system-user@hrm.test", role: "DEMO_SYSTEM_USER", mainRole: "HRM System User", group: "admin", note: "Support desk only" },

  // Organization (employers / customers)
  { email: "org.admin@acme.test", role: "ORG_ADMIN", mainRole: "Acme Org Admin", group: "organization", note: "Acme Retail — full org administration" },
  { email: "org.manager@acme.test", role: "LOCATION_MANAGER", mainRole: "Site Manager", group: "organization", note: "Acme Retail — locations & shifts" },
  { email: "org.hiring@acme.test", role: "HIRING_MANAGER", mainRole: "Hiring Manager", group: "organization", note: "Acme Retail — shifts & recruiting" },
  { email: "org.finance@acme.test", role: "ORG_FINANCE", mainRole: "Org Finance", group: "organization", note: "Acme Retail — finance screens" },
  { email: "org.finance-only@acme.test", role: "ORG_FINANCE", mainRole: "Finance only", group: "organization", note: "Financial screens only" },
  { email: "org.screens@acme.test", role: "DEMO_ORG_SCREENS", mainRole: "Org screens only", group: "organization", note: "Org-level read screens, no finance" },
  { email: "org.auth-read@acme.test", role: "DEMO_AUTH_USER_ORG + STAFF", mainRole: "Auth user + org (read)", group: "organization", note: "Signs in as user and org; read-only org" },
  { email: "org.harbor@hrm.test", role: "ORG_ADMIN", mainRole: "Harbor Catering", group: "organization", note: "Food & beverage shifts" },
  { email: "org.northline@hrm.test", role: "ORG_ADMIN", mainRole: "Northline Logistics", group: "organization", note: "Warehouse shifts" },
  { email: "org.cityline@hrm.test", role: "ORG_ADMIN", mainRole: "Cityline Retail", group: "organization", note: "Retail / cashier shifts" },
  { email: "agent.approved@staffing.test", role: "AGENT_USER", mainRole: "Staffing Agent", group: "organization", note: "Organization agent — APPROVED" },
  { email: "agent.not-approved@staffing.test", role: "AGENT_USER", mainRole: "Staffing Agent", group: "organization", note: "Organization agent — APPROVED (legacy name)" },
  { email: "not-approved.agent@staffing.test", role: "AGENT_USER", mainRole: "Pending Staffing Agent", group: "organization", note: "Organization agent — NOT approved (profile pending)" },

  // Worker
  { email: "worker.approved@hrm.test", role: "WORKER", mainRole: "Worker", group: "worker", note: "APPROVED — barista / cashier / warehouse, full data" },
  { email: "worker.kitchen@hrm.test", role: "WORKER", mainRole: "Worker", group: "worker", note: "Kitchen" },
  { email: "worker.front-of-house@hrm.test", role: "WORKER", mainRole: "Worker", group: "worker", note: "Front of house" },
  { email: "worker.warehouse@hrm.test", role: "WORKER", mainRole: "Worker", group: "worker", note: "Warehouse" },
  { email: "worker.facilities@hrm.test", role: "WORKER", mainRole: "Worker", group: "worker", note: "Facilities" },
  { email: "worker.not-approved@hrm.test", role: "WORKER", mainRole: "Worker", group: "worker", note: "APPROVED (legacy name)" },
  { email: "not-approved.worker@hrm.test", role: "WORKER", mainRole: "Pending worker", group: "worker", note: "NOT approved — RegistrationStatus=Pending" },

  // Multi-profile combinations
  { email: "multi.user-only@hrm.test", role: "STAFF", mainRole: "User only", group: "multi", note: "Profile: user" },
  { email: "multi.worker-org@hrm.test", role: "WORKER + ORG_ADMIN", mainRole: "Worker + Org", group: "multi", note: "Profiles: worker, organization" },
  { email: "multi.worker-system@hrm.test", role: "WORKER + SYSTEM_ADMIN", mainRole: "Worker + System", group: "multi", note: "Profiles: worker, system" },
  { email: "multi.org-system@hrm.test", role: "ORG_ADMIN + SYSTEM_ADMIN", mainRole: "Org + System", group: "multi", note: "Profiles: organization, system" },
  { email: "multi.all-profiles@hrm.test", role: "WORKER + ORG_ADMIN + SYSTEM_ADMIN + STAFF", mainRole: "All profiles", group: "multi", note: "Profiles: worker, org, system, user" }
];

export const demoAccountsByGroup = (
  Object.keys(DEMO_ACCOUNT_GROUP_LABEL) as DemoAccountGroup[]
)
  .map((group) => ({
    group,
    label: DEMO_ACCOUNT_GROUP_LABEL[group],
    accounts: demoAccounts.filter((a) => a.group === group)
  }))
  .filter((g) => g.accounts.length > 0);
