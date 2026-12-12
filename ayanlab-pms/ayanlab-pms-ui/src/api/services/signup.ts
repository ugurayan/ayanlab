import { http } from "../pmsClient";
import { MOCK_ONLY } from "../../env";
import type { PmsPersona, User } from "../../types/auth";
import type { ModuleId } from "../../config/modules";
import { registerMockUser } from "../../mock/mockDb";

/**
 * Signup wizard API (`ayanlab-pms-backend` → `/pms/api/signup/*`, see IpmsSignupController).
 * Mock mode keeps the same step order in memory so the wizard can be reviewed without a backend.
 */

export type AccountCategory = "PERSONAL" | "ORGANIZATION";
export type PersonalAccountType = "TENANT_RENTER" | "PROPERTY_OWNER" | "VENDOR" | "MAINTENANCE";
export type CompanyType = "LANDLORD_PROPERTY_OWNER" | "HOA" | "REAL_ESTATE" | "VENDOR" | "MAINTENANCE";
export type OrganizationMode = "NEW" | "INVITE" | "REQUEST";

export type AccountInput = {
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  phoneCountryIso: string;
  password: string;
};

export type NewCompanyInput = {
  companyType: CompanyType;
  companyLegalName: string;
  workspaceShortCode: string;
  companyEmail: string;
  companyPhone: string;
  addressLine1: string;
  city: string;
  state: string;
  zipCode: string;
};

export type OrganizationSearchItem = { organizationId: string; name: string; code: string };

/** Personal account types and the persona they get on the platform. */
export const PERSONA_FOR_PERSONAL_TYPE: Record<PersonalAccountType, PmsPersona> = {
  TENANT_RENTER: "TENANT",
  PROPERTY_OWNER: "PROPERTY_OWNER",
  VENDOR: "VENDOR",
  MAINTENANCE: "MAINTENANCE_STAFF"
};

/** Mock verification code accepted by every verify step (mock mode only). */
export const MOCK_VERIFICATION_CODE = "123456";

const MOCK_ORGS: OrganizationSearchItem[] = [
  { organizationId: "org_demo", name: "AyanLab Demo PM", code: "demo_ayanlab" },
  { organizationId: "org_sunrise", name: "Sunrise Property Management LLC", code: "sunrise" }
];

const delay = (ms = 250) => new Promise((r) => setTimeout(r, ms));

async function post<T = unknown>(path: string, body?: unknown): Promise<T> {
  const res = await http.post(`/signup${path}`, body);
  return (res.data?.data ?? res.data) as T;
}

export async function registerAccount(input: AccountInput): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    return;
  }
  await post("/step-1/register", {
    firstName: input.firstName,
    lastName: input.lastName,
    email: input.email,
    phone: input.phone,
    phoneCountryIso: input.phoneCountryIso,
    password: input.password
  });
}

export async function verifyEmail(code: string): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    if (code !== MOCK_VERIFICATION_CODE) throw new Error("Invalid code");
    return;
  }
  await post("/step-1/verify-email", { code });
}

export async function verifyMobile(code: string): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    if (code !== MOCK_VERIFICATION_CODE) throw new Error("Invalid code");
    return;
  }
  await post("/step-1/verify-mobile", { code });
}

export async function selectAccountCategory(category: AccountCategory): Promise<void> {
  if (MOCK_ONLY) {
    await delay(120);
    return;
  }
  await post("/step-2/profile-type", { accountCategory: category });
}

export async function selectPersonalType(type: PersonalAccountType): Promise<void> {
  if (MOCK_ONLY) {
    await delay(120);
    return;
  }
  await post("/step-3/personal", { personalAccountType: type });
}

export async function createOrganization(input: NewCompanyInput): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    return;
  }
  await post("/step-3/organization/new-company", {
    companyType: input.companyType,
    companyLegalName: input.companyLegalName,
    workspaceShortCode: input.workspaceShortCode,
    companyEmail: input.companyEmail,
    companyPhone: input.companyPhone,
    addressLine1: input.addressLine1,
    city: input.city,
    state: input.state || undefined,
    zipCode: input.zipCode || undefined
  });
}

export async function joinByInvite(inviteCode: string): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    if (inviteCode.trim().length < 4) throw new Error("Invalid invite code");
    return;
  }
  await post("/step-3/organization/join/invite", { inviteCode });
}

export async function searchOrganizations(name: string): Promise<OrganizationSearchItem[]> {
  if (MOCK_ONLY) {
    await delay(150);
    const q = name.trim().toLowerCase();
    return MOCK_ORGS.filter((o) => o.name.toLowerCase().includes(q));
  }
  const res = await http.get("/signup/step-3/organization/search", { params: { name } });
  return ((res.data?.data ?? res.data) as Array<{ organizationId: string; name: string; code: string }>) ?? [];
}

export async function requestJoin(organizationId: string): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    return;
  }
  await post("/step-3/organization/join/request", { organizationId });
}

export type CompleteSignupInput = {
  account: Pick<AccountInput, "firstName" | "lastName" | "email" | "password">;
  category: AccountCategory;
  personalType?: PersonalAccountType;
  mode?: OrganizationMode;
  organizationId?: string;
  organizationName?: string;
  modules: ModuleId[];
};

/**
 * Finishes the wizard. Mock mode registers the account locally; real mode calls `/complete`
 * and the caller signs in with the same credentials. Selected modules are not persisted yet
 * (backend has no subscription endpoint for signup — see docs/superpowers/specs/2026-12-10-pms-buildium-module-suite-design.md).
 */
export async function completeSignup(input: CompleteSignupInput): Promise<void> {
  if (MOCK_ONLY) {
    await delay();
    const roles: PmsPersona[] =
      input.category === "ORGANIZATION" && input.mode === "NEW"
        ? ["ORGANIZATION_ADMINISTRATOR"]
        : [PERSONA_FOR_PERSONAL_TYPE[input.personalType ?? "TENANT_RENTER"]];
    const user: User = {
      id: `u_${Date.now().toString(36)}`,
      email: input.account.email.toLowerCase(),
      displayName: `${input.account.firstName} ${input.account.lastName}`.trim(),
      roles,
      orgId: input.organizationId ?? `org_${Date.now().toString(36)}`,
      orgName: input.organizationName ?? `${input.account.firstName}'s workspace`,
      entitledModules: Array.from(new Set<ModuleId>(["IPMS_CORE", ...input.modules]))
    };
    registerMockUser(user, input.account.password);
    return;
  }
  await post("/complete");
}
