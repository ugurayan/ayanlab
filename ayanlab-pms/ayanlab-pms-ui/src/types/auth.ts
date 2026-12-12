import type { ModuleId } from "../config/modules";

/** Platform ipms role codes (Buildium-aligned personas). See config/personas.ts. */
export type PmsPersona =
  | "ORGANIZATION_ADMINISTRATOR"
  | "PROPERTY_MANAGER"
  | "LEASING_AGENT"
  | "ACCOUNTANT"
  | "COMMUNITY_ASSOCIATION_MANAGER"
  | "MAINTENANCE_ORGANIZATION"
  | "MAINTENANCE_STAFF"
  | "VENDOR"
  | "PROPERTY_OWNER"
  | "TENANT"
  | "FIELD_STAFF";

export type User = {
  id: string;
  email: string;
  displayName: string;
  roles: PmsPersona[];
  orgId: string;
  orgName: string;
  /** Modules the organization has purchased (per-module pricing). */
  entitledModules: ModuleId[];
};

export type AuthSession = {
  accessToken: string;
  user: User;
};
