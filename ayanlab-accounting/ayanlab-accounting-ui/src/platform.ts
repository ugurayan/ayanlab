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
  requestJoin: (orgId: string, body: { appId: string; message?: string }) =>
    platformRequest<JoinRequest>(`/onboarding/organizations/${orgId}/join-requests`, { method: 'POST', body: JSON.stringify(body) }),
  joinRequests: (orgId: string) => platformRequest<JoinRequest[]>(`/onboarding/organizations/${orgId}/join-requests`),
  decideJoin: (orgId: string, userId: string, approve: boolean) =>
    platformRequest<JoinRequest>(`/onboarding/organizations/${orgId}/join-requests/${userId}`, {
      method: 'PUT', body: JSON.stringify({ approve }),
    }),
  submit: (orgId: string) => platformRequest(`/onboarding/organizations/${orgId}/submit`, { method: 'POST' }),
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
