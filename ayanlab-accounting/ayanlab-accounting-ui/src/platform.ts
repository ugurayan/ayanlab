import { APP_ID, correlationId, getSession } from './auth';

/**
 * Platform (ayanlab-platform, /core/api) client for the signed-in user. Unlike api.ts, platform responses come in
 * the ApiResponse envelope ({ success, data, message }); this helper returns `data` and throws on failure.
 */
export class PlatformError extends Error {}

export async function platformRequest<T>(path: string, init: RequestInit = {}): Promise<T> {
  const session = getSession();
  const res = await fetch(`/core/api${path}`, {
    ...init,
    headers: {
      'Content-Type': 'application/json',
      'X-App-Id': APP_ID,
      'X-Client-Type': 'Web',
      'X-Client-Language': 'en',
      'X-Correlation-Id': correlationId(),
      ...(session
        ? {
            Authorization: `Bearer ${session.accessToken}`,
            'X-Client-Token': session.accessToken,
            ...(session.refreshToken ? { 'X-Client-Refresh-Token': session.refreshToken } : {}),
          }
        : {}),
      ...(init.headers ?? {}),
    },
  });
  const json = await res.json().catch(() => ({}));
  if (!res.ok || json.success === false) {
    throw new PlatformError(json.message ?? `HTTP ${res.status}`);
  }
  return json.data as T;
}

export type MembershipRole = 'MEMBER' | 'ORGANIZATION_ADMIN';
export type MembershipStatus = 'REQUESTED' | 'ACTIVE' | 'REJECTED' | 'SUSPENDED';
export type VerificationStatus = 'DRAFT' | 'SUBMITTED' | 'IN_REVIEW' | 'NEEDS_DOCUMENTS' | 'APPROVED' | 'REJECTED';

export interface OrgStatus {
  orgId: string;
  orgName: string | null;
  orgCode: string | null;
  membershipStatus: MembershipStatus;
  role: MembershipRole;
  verificationStatus: VerificationStatus | null;
  accessAllowed: boolean;
  missingDocuments: string[];
  profileComplete: boolean;
  agreementsAccepted: boolean;
}

export interface Requirement { key: string; label: string; required: boolean; documentType: string }
export interface FoundOrg { id: string; name: string; code: string }
export interface JoinRequest { userId: string; orgId: string; requestMessage: string | null; status: MembershipStatus }

export const onboardingApi = {
  me: () => platformRequest<OrgStatus[]>('/onboarding/me'),
  requirements: () => platformRequest<Requirement[]>('/onboarding/organizations/document-requirements'),
  search: (q: string) => platformRequest<FoundOrg[]>(`/onboarding/organizations/search?q=${encodeURIComponent(q)}`),
  createOrganization: (body: { name: string; code?: string; description?: string; appId: string }) =>
    platformRequest<FoundOrg>('/onboarding/organizations', { method: 'POST', body: JSON.stringify(body) }),
  // Agreement flags are sent with the join request on the wizard's final submit; they are stored on the link.
  requestJoin: (orgId: string, body: { appId: string; message?: string; termsAccepted?: boolean; privacyAccepted?: boolean; eSignAccepted?: boolean; communicationsAccepted?: boolean; accuracyCertified?: boolean }) =>
    platformRequest<JoinRequest>(`/onboarding/organizations/${orgId}/join-requests`, { method: 'POST', body: JSON.stringify(body) }),
  joinRequests: (orgId: string) => platformRequest<JoinRequest[]>(`/onboarding/organizations/${orgId}/join-requests`),
  decideJoin: (orgId: string, userId: string, approve: boolean) =>
    platformRequest<JoinRequest>(`/onboarding/organizations/${orgId}/join-requests/${userId}`, {
      method: 'PUT', body: JSON.stringify({ approve }),
    }),
  submit: (orgId: string) => platformRequest(`/onboarding/organizations/${orgId}/submit`, { method: 'POST' }),
  profile: (orgId: string) => platformRequest<CompanyProfile>(`/onboarding/organizations/${orgId}/profile`),
  saveProfile: (orgId: string, body: CompanyProfileInput) =>
    platformRequest<CompanyProfile>(`/onboarding/organizations/${orgId}/profile`, { method: 'PUT', body: JSON.stringify(body) }),
};

/**
 * Uploads one organisation document: presign, PUT the bytes to the signed URL, then complete.
 * The file is stored as an ORGANIZATION_DOCUMENT with the requirement key in entityName, pending approval.
 */
export async function uploadOrganizationDocument(orgId: string, requirementKey: string, file: File, documentType: string): Promise<string> {
  const presign = await platformRequest<{ fileId: string; uploadUrl: string; method: string }>('/files/presign', {
    method: 'POST',
    body: JSON.stringify({
      originalFileName: file.name,
      contentType: file.type || 'application/octet-stream',
      sizeBytes: file.size,
      entityType: 'ORGANIZATION_DOCUMENT',
      entityId: orgId,
      entityName: requirementKey,
      documentType,
      approvalNeeded: true,
    }),
  });
  const put = await fetch(presign.uploadUrl, {
    method: presign.method || 'PUT',
    headers: { 'Content-Type': file.type || 'application/octet-stream' },
    body: file,
  });
  if (!put.ok) throw new PlatformError(`Upload failed (HTTP ${put.status})`);
  await platformRequest(`/files/${presign.fileId}/complete`, { method: 'POST' });
  return presign.fileId;
}

export type AvailabilityResult = { emailTaken: boolean | null; mobileTaken: boolean | null };

/** Sign-up check: is this email or mobile already registered for this app? Sent when the field loses focus. */
export function checkAvailability(input: { email?: string; mobile?: string }): Promise<AvailabilityResult> {
  return platformRequest<AvailabilityResult>('/availability', { method: 'POST', body: JSON.stringify(input) });
}

/** Signed-in user as the platform reports it (GET /core/api/me). */
export type MeInfo = {
  userId: string;
  email: string; firstName: string | null; lastName: string | null;
  mobile: string | null;
  emailVerified: boolean; mobileVerified: boolean; agreementsAccepted: boolean;
  /** Identity confirmed by a reviewer (demo accounts are seeded confirmed). Older platforms omit it. */
  identityVerified?: boolean;
  /** The accounting profile is approved. Older platforms omit it. */
  profileApproved?: boolean;
  /** The platform's view of the current profile's roles and permissions, including core:* ones. */
  authorization?: { roleCodes?: string[]; permissionCodes?: string[] } | null;
  createdAt: string | null; updatedAt: string | null;
};

/** Identity documents a user uploads for their own name. The platform keeps them as files of the user. */
export const PERSONAL_DOCUMENTS = ['NATIONAL_ID', 'PASSPORT', 'DRIVER_LICENSE'] as const;
export type PersonalDocumentKey = typeof PERSONAL_DOCUMENTS[number];
export type UploadedFile = { id: string; entityName: string | null; approved: boolean; originalFileName: string; createdAt: string | null };

/** Presign, PUT the bytes, complete. Shared by the organisation and personal document uploads. */
async function uploadFile(body: Record<string, unknown>, file: File): Promise<string> {
  const presign = await platformRequest<{ fileId: string; uploadUrl: string; method: string }>('/files/presign', {
    method: 'POST',
    body: JSON.stringify({
      originalFileName: file.name,
      contentType: file.type || 'application/octet-stream',
      sizeBytes: file.size,
      approvalNeeded: true,
      ...body,
    }),
  });
  const put = await fetch(presign.uploadUrl, {
    method: presign.method || 'PUT',
    headers: { 'Content-Type': file.type || 'application/octet-stream' },
    body: file,
  });
  if (!put.ok) throw new PlatformError(`Upload failed (HTTP ${put.status})`);
  await platformRequest(`/files/${presign.fileId}/complete`, { method: 'POST' });
  return presign.fileId;
}

/** Uploads one of the user's own identity documents, typed by the user. Approval is decided by a platform approver. */
export function uploadPersonalDocument(userId: string, key: PersonalDocumentKey, file: File): Promise<string> {
  return uploadFile({
    entityType: 'USER_IDENTITY_DOCUMENT', entityId: userId, entityName: key,
    documentType: file.type === 'application/pdf' ? 'PDF' : 'IMAGE',
  }, file);
}

export function listPersonalDocuments(userId: string): Promise<UploadedFile[]> {
  return platformRequest<UploadedFile[]>(`/files/entity/USER_IDENTITY_DOCUMENT/${userId}`);
}
export const sessionApi = { me: () => platformRequest<MeInfo>('/me') };

export const ENTITY_TYPES = ['LLC', 'C_CORPORATION', 'S_CORPORATION', 'PARTNERSHIP', 'SOLE_PROPRIETORSHIP', 'NONPROFIT'] as const;
export type EntityType = typeof ENTITY_TYPES[number];

/** Company profile as stored on the organisation (fields the wizard edits; acceptance timestamps are read-only). */
export type CompanyProfile = {
  id: string;
  name: string;
  legalName: string | null;
  dbaName: string | null;
  entityType: EntityType | null;
  ein: string | null;
  stateOfFormation: string | null;
  addressLine1: string | null;
  addressLine2: string | null;
  city: string | null;
  stateCode: string | null;
  postalCode: string | null;
  businessPhone: string | null;
  businessEmail: string | null;
  websiteUrl: string | null;
  industry: string | null;
  ownerName: string | null;
  ownerTitle: string | null;
  ownerOwnershipPercent: number | null;
  profileCompletedAt: string | null;
};

export type CompanyProfileInput = Omit<CompanyProfile, 'id' | 'name' | 'profileCompletedAt'> & {
  termsAccepted: boolean;
  privacyAccepted: boolean;
  eSignAccepted: boolean;
  communicationsAccepted: boolean;
  accuracyCertified: boolean;
};

/**
 * After sign-up the platform sends the email and SMS codes in the background. A failure is logged for support
 * and never shown to the user; the verification pages let them request a code again.
 */
export async function sendVerificationCodesQuietly(): Promise<void> {
  for (const channel of ['email', 'sms'] as const) {
    try {
      await platformRequest('/me/verification/send', { method: 'POST', body: JSON.stringify({ channel }) });
    } catch (err) {
      console.warn(`verification code (${channel}) not sent`, err);
    }
  }
}
