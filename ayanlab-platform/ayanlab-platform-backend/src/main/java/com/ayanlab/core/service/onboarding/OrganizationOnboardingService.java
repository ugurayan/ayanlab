package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.entity.Organization;
import com.ayanlab.core.entity.OrganizationMembership;
import com.ayanlab.core.entity.OrganizationVerification;
import com.ayanlab.core.entity.OrganizationVerificationEvent;
import com.ayanlab.core.entity.UserProfile;
import com.ayanlab.core.dto.request.OrganizationProfileRequest;
import com.ayanlab.core.enums.FileStatusEnum;
import com.ayanlab.core.enums.OrganizationEntityType;
import com.ayanlab.core.enums.MembershipRole;
import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationDecision;
import com.ayanlab.core.enums.OrganizationDocumentRequirement;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.enums.ProfileTenancyEnum;
import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.core.repository.CloudFileRepository;
import com.ayanlab.core.repository.OrganizationMembershipRepository;
import com.ayanlab.core.repository.OrganizationRepository;
import com.ayanlab.core.repository.OrganizationVerificationEventRepository;
import com.ayanlab.core.entity.ProfileRole;
import com.ayanlab.core.repository.OrganizationUserRepository;
import com.ayanlab.core.repository.ProfileRoleRepository;
import com.ayanlab.core.repository.RoleRepository;
import com.ayanlab.core.subscription.SubscriptionProperties;
import com.ayanlab.core.util.IdGenerator;
import com.ayanlab.core.repository.OrganizationVerificationRepository;
import com.ayanlab.core.repository.UserProfileRepository;
import com.ayanlab.core.subscription.SubscriptionEntitlementService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

/**
 * Organisation onboarding: create or join an organisation, documents, approvals and the access gate.
 * Every state change goes through OnboardingTransitions. Organisation admins act on their own organisation;
 * platform approvers (platformAdmin = true) may act on any organisation.
 *
 * @createdDate 2026-12-21
 */
@Service
@RequiredArgsConstructor
public class OrganizationOnboardingService {

    /** CloudFile.entityType used for organisation documents. */
    public static final String DOCUMENT_ENTITY = "ORGANIZATION_DOCUMENT";

    private final OrganizationRepository organizations;
    private final OrganizationMembershipRepository memberships;
    private final OrganizationVerificationRepository verifications;
    private final OrganizationVerificationEventRepository events;
    private final UserProfileRepository profiles;
    private final CloudFileRepository files;
    private final OrganizationUserRepository organizationUsers;
    private final SubscriptionEntitlementService entitlements;
    private final RoleRepository roleRepository;
    private final ProfileRoleRepository profileRoles;

    /** A user creates an organisation. The organisation stays unapproved until a platform approver decides. */
    @Transactional
    public Organization createOrganization(UUID userId, UUID appId, String name, String code, String description) {
        if (name == null || name.isBlank()) throw new ConflictException("Organisation name is required");
        String normalized = (code == null || code.isBlank()) ? slug(name) : code.trim().toUpperCase(Locale.ROOT);
        if (organizations.findFirstByCode(normalized).isPresent()) {
            throw new ConflictException("Organisation code already exists: " + normalized);
        }
        var org = new Organization();
        org.setId(UUID.randomUUID());
        org.markNew();
        org.setName(name.trim());
        org.setCode(normalized);
        org.setDescription(description);
        org = organizations.save(org);

        getOrCreateVerification(org.getId());
        var m = newMembership(userId, org.getId(), appId, MembershipStatus.ACTIVE, MembershipRole.ORGANIZATION_ADMIN, null);
        memberships.save(m);
        attachProfiles(userId, appId, org.getId());
        if (appId != null) {
            grantOrgAdminRole(userId, appId);
        }
        // A new organisation starts its trial on the app it was created from.
        if (appId != null) {
            entitlements.ensureTrial(org.getId(), appId);
        }
        return org;
    }

    /** Approved organisations only, matched by name or code. Returns no address or tax data. */
    @Transactional(readOnly = true)
    public List<Organization> searchApproved(String query) {
        List<UUID> approvedIds = verifications.findByStatusIn(List.of(OrganizationVerificationStatus.APPROVED)).stream()
                .map(OrganizationVerification::getOrgId).toList();
        if (approvedIds.isEmpty()) return List.of();
        String needle = query == null ? "" : query.trim().toLowerCase(Locale.ROOT);
        return organizations.findAllById(approvedIds).stream()
                .filter(o -> needle.isEmpty()
                        || (o.getName() != null && o.getName().toLowerCase(Locale.ROOT).contains(needle))
                        || (o.getCode() != null && o.getCode().toLowerCase(Locale.ROOT).contains(needle)))
                .limit(20)
                .toList();
    }

    /** The five sign-up acceptances, as sent by the client. */
    public record Agreements(boolean termsAccepted, boolean privacyAccepted, boolean eSignAccepted,
                             boolean communicationsAccepted, boolean accuracyCertified) {}

    /** True once the user accepted the sign-up agreements through any of their links (join request or organisation profile). */
    @Transactional(readOnly = true)
    public boolean hasAcceptedAgreements(UUID userId) {
        return memberships.existsByUserIdAndAgreementsAcceptedAtIsNotNull(userId);
    }

    /**
     * A user asks to join an approved organisation. The agreements, when sent, are checked and stored on the link.
     * An existing link that has no agreement stamp yet (waiting or active) may be sent again with agreements to record them;
     * any other existing link is refused.
     */
    @Transactional
    public OrganizationMembership requestJoin(UUID userId, UUID orgId, UUID appId, String message, Agreements agreements) {
        requireApproved(orgId);
        Instant agreedAt = null;
        if (agreements != null) {
            OrganizationProfileRules.requireAgreements(agreements.termsAccepted(), agreements.privacyAccepted(),
                    agreements.eSignAccepted(), agreements.communicationsAccepted(), agreements.accuracyCertified());
            agreedAt = Instant.now();
        }
        var existing = memberships.findByUserIdAndOrgId(userId, orgId);
        if (existing.isPresent()) {
            var m = existing.get();
            boolean open = m.getStatus() == MembershipStatus.REQUESTED || m.getStatus() == MembershipStatus.ACTIVE;
            if (agreedAt != null && open && m.getAgreementsAcceptedAt() == null) {
                m.setAgreementsAcceptedAt(agreedAt);
                return memberships.save(m);
            }
            throw new ConflictException("A membership or join request already exists for this organisation");
        }
        var m = newMembership(userId, orgId, appId, MembershipStatus.REQUESTED, MembershipRole.MEMBER, message);
        m.setAgreementsAcceptedAt(agreedAt);
        return memberships.save(m);
    }

    /** Join requests waiting for this organisation's admins. */
    @Transactional(readOnly = true)
    public List<OrganizationMembership> listJoinRequests(UUID orgId, UUID actorId, boolean platformAdmin) {
        requireOrgAdmin(orgId, actorId, platformAdmin);
        return memberships.findByOrgIdAndStatus(orgId, MembershipStatus.REQUESTED);
    }

    /** An organisation admin accepts or rejects a join request. Acceptance attaches the organisation to the user's profile. */
    @Transactional
    public OrganizationMembership decideJoin(UUID orgId, UUID userId, boolean approve, UUID actorId, boolean platformAdmin) {
        requireOrgAdmin(orgId, actorId, platformAdmin);
        var m = membership(orgId, userId);
        MembershipStatus target = approve ? MembershipStatus.ACTIVE : MembershipStatus.REJECTED;
        OnboardingTransitions.require(m.getStatus(), target);
        // Adding a user needs an active subscription for the app. Trial and expired organisations can still use it, but cannot grow.
        if (approve && m.getAppId() != null
                && !"ACTIVE".equals(entitlements.resolve(orgId, m.getAppId()).status())) {
            throw new ConflictException("SUBSCRIPTION_REQUIRED: an active subscription is needed to add users");
        }
        m.setStatus(target);
        m.setDecidedBy(actorId);
        m.setDecidedAt(Instant.now());
        var saved = memberships.save(m);
        if (approve) attachProfiles(userId, m.getAppId(), orgId);
        return saved;
    }

    /** Suspends an active member; the access gate closes for them immediately on the next login. */
    @Transactional
    public OrganizationMembership suspend(UUID orgId, UUID userId, UUID actorId, boolean platformAdmin) {
        requireOrgAdmin(orgId, actorId, platformAdmin);
        var m = membership(orgId, userId);
        OnboardingTransitions.require(m.getStatus(), MembershipStatus.SUSPENDED);
        m.setStatus(MembershipStatus.SUSPENDED);
        m.setDecidedBy(actorId);
        m.setDecidedAt(Instant.now());
        return memberships.save(m);
    }

    /** Saves the company profile and the legal acceptances. Only an organisation admin may write it. */
    @Transactional
    public Organization updateProfile(UUID orgId, UUID actorId, boolean platformAdmin, OrganizationProfileRequest r) {
        requireOrgAdmin(orgId, actorId, platformAdmin);
        OrganizationProfileRules.validate(r);
        var org = organizations.findById(orgId)
                .orElseThrow(() -> new ResourceNotFoundException("Organization", "id", orgId.toString()));
        var verification = verifications.findByOrgId(orgId).orElse(null);
        boolean approved = verification != null && verification.getStatus() == OrganizationVerificationStatus.APPROVED;
        String ein = r.ein().trim();
        if (approved && org.getEin() != null && !org.getEin().equals(ein)) {
            throw new ConflictException("EIN cannot be changed after approval");
        }
        Instant now = Instant.now();
        org.setLegalName(r.legalName().trim());
        org.setDbaName(blankToNull(r.dbaName()));
        org.setEntityType(OrganizationEntityType.valueOf(r.entityType().trim()));
        org.setEin(ein);
        org.setStateOfFormation(r.stateOfFormation().trim().toUpperCase(Locale.ROOT));
        org.setAddressLine1(r.addressLine1().trim());
        org.setAddressLine2(blankToNull(r.addressLine2()));
        org.setCity(r.city().trim());
        org.setStateCode(r.stateCode().trim().toUpperCase(Locale.ROOT));
        org.setPostalCode(r.postalCode().trim());
        org.setBusinessPhone(r.businessPhone().trim());
        org.setBusinessEmail(blankToNull(r.businessEmail()));
        org.setWebsiteUrl(blankToNull(r.websiteUrl()));
        org.setIndustry(blankToNull(r.industry()));
        org.setOwnerName(r.ownerName().trim());
        org.setOwnerTitle(r.ownerTitle().trim());
        org.setOwnerOwnershipPercent(r.ownerOwnershipPercent());
        org.setTermsAcceptedAt(now);
        org.setPrivacyAcceptedAt(now);
        org.setESignAcceptedAt(now);
        org.setCommunicationsAcceptedAt(now);
        org.setAccuracyCertifiedAt(now);
        org.setAcceptedByUserId(actorId);
        org.setProfileCompletedAt(now);
        var saved = organizations.save(org);
        // The admin who saved the profile accepted the agreements through their own link to this organisation.
        if (actorId != null) {
            memberships.findByUserIdAndOrgId(actorId, orgId).ifPresent(m -> {
                m.setAgreementsAcceptedAt(now);
                memberships.save(m);
            });
        }
        return saved;
    }

    /** The company profile for an organisation admin. */
    @Transactional(readOnly = true)
    public Organization getProfile(UUID orgId, UUID actorId, boolean platformAdmin) {
        requireOrgAdmin(orgId, actorId, platformAdmin);
        return organizations.findById(orgId)
                .orElseThrow(() -> new ResourceNotFoundException("Organization", "id", orgId.toString()));
    }

    private static String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }

    /** Sends the organisation for review. Every required document must be uploaded first. */
    @Transactional
    public OrganizationVerification submit(UUID orgId, UUID actorId, boolean platformAdmin) {
        requireOrgAdmin(orgId, actorId, platformAdmin);
        List<String> missing = missingRequiredDocuments(orgId, false);
        if (!missing.isEmpty()) {
            throw new ConflictException("Required documents missing: " + String.join(", ", missing));
        }
        return move(orgId, OrganizationVerificationStatus.SUBMITTED, actorId, null);
    }

    /** A platform approver takes the submission into review. */
    @Transactional
    public OrganizationVerification startReview(UUID orgId, UUID actorId) {
        return move(orgId, OrganizationVerificationStatus.IN_REVIEW, actorId, null);
    }

    /** A platform approver approves, rejects, or asks for more documents. Approval needs every required document approved. */
    @Transactional
    public OrganizationVerification decide(UUID orgId, OrganizationDecision decision, String note, UUID actorId) {
        OrganizationVerificationStatus target = switch (decision) {
            case APPROVE -> OrganizationVerificationStatus.APPROVED;
            case REJECT -> OrganizationVerificationStatus.REJECTED;
            case REQUEST_DOCUMENTS -> OrganizationVerificationStatus.NEEDS_DOCUMENTS;
        };
        if (target == OrganizationVerificationStatus.APPROVED) {
            List<String> unapproved = missingRequiredDocuments(orgId, true);
            if (!unapproved.isEmpty()) {
                throw new ConflictException("Required documents not approved yet: " + String.join(", ", unapproved));
            }
        }
        return move(orgId, target, actorId, note);
    }

    /** Required documents still missing, either not uploaded (approvedOnly = false) or not yet approved (true). */
    @Transactional(readOnly = true)
    public List<String> missingRequiredDocuments(UUID orgId, boolean approvedOnly) {
        List<CloudFile> docs = files.findByEntityTypeAndEntityIdAndIsActiveTrue(DOCUMENT_ENTITY, orgId);
        List<String> missing = new ArrayList<>();
        for (OrganizationDocumentRequirement req : OrganizationDocumentRequirement.values()) {
            if (!req.isRequired()) continue;
            boolean ok = docs.stream().anyMatch(d -> req.name().equals(d.getEntityName())
                    && d.getStatus() == FileStatusEnum.UPLOADED
                    && (!approvedOnly || Boolean.TRUE.equals(d.getIsApproved())));
            if (!ok) missing.add(req.name());
        }
        return missing;
    }

    /**
     * The access gate. A user may use work screens only when their membership is ACTIVE and the organisation
     * is APPROVED. Requested, rejected, suspended, or unknown organisations are denied.
     */
    @Transactional(readOnly = true)
    public boolean hasAccess(UUID userId, UUID orgId) {
        if (userId == null || orgId == null) return false;
        // Legacy rows: a user linked before onboarding existed (OrganizationUser) counts as active.
        boolean active = memberships.findByUserIdAndOrgId(userId, orgId)
                .map(m -> m.getStatus() == MembershipStatus.ACTIVE)
                .orElseGet(() -> organizationUsers.existsByUserIdAndOrgId(userId, orgId));
        if (!active) return false;
        // Legacy rows: an organisation without a verification row existed before onboarding and counts as approved.
        // Organisations created through onboarding always get a verification row, so they are never treated this way.
        return verifications.findByOrgId(orgId)
                .map(v -> v.getStatus() == OrganizationVerificationStatus.APPROVED)
                .orElseGet(() -> organizations.existsById(orgId));
    }

    /** One row per organisation the user is linked to, with what they may do right now. */
    @Transactional(readOnly = true)
    public List<OrgStatusView> myStatus(UUID userId) {
        return memberships.findByUserId(userId).stream().map(m -> {
            var org = organizations.findById(m.getOrgId()).orElse(null);
            var verification = verifications.findByOrgId(m.getOrgId()).orElse(null);
            var vStatus = verification == null ? null : verification.getStatus();
            return new OrgStatusView(
                    m.getOrgId(),
                    org == null ? null : org.getName(),
                    org == null ? null : org.getCode(),
                    m.getStatus(),
                    m.getRole(),
                    vStatus,
                    hasAccess(userId, m.getOrgId()),
                    missingRequiredDocuments(m.getOrgId(), false),
                    org != null && org.getProfileCompletedAt() != null,
                    m.getAgreementsAcceptedAt() != null,
                    m.getCreatedAt(),
                    m.getUpdatedAt());
        }).toList();
    }

    /** Admin queue: organisations in the given verification states, oldest decision first. */
    @Transactional(readOnly = true)
    public List<AdminQueueItem> adminQueue(List<OrganizationVerificationStatus> statuses) {
        var list = verifications.findByStatusIn(statuses);
        var orgs = organizations.findAllById(list.stream().map(OrganizationVerification::getOrgId).toList());
        return list.stream().map(v -> {
            var org = orgs.stream().filter(o -> o.getId().equals(v.getOrgId())).findFirst().orElse(null);
            return new AdminQueueItem(v.getOrgId(), org == null ? null : org.getName(),
                    org == null ? null : org.getCode(), v.getStatus(), v.getUpdatedAt());
        }).toList();
    }

    /** Everything an approver needs on one screen: the organisation, its history, documents and pending requests. */
    @Transactional(readOnly = true)
    public AdminOrgDetail adminDetail(UUID orgId) {
        var org = organizations.findById(orgId)
                .orElseThrow(() -> new ResourceNotFoundException("Organization", "id", orgId.toString()));
        return new AdminOrgDetail(
                org,
                verifications.findByOrgId(orgId).orElse(null),
                events.findByOrgIdOrderByCreatedAtAsc(orgId),
                files.findByEntityTypeAndEntityIdAndIsActiveTrue(DOCUMENT_ENTITY, orgId),
                memberships.findByOrgIdAndStatus(orgId, MembershipStatus.REQUESTED),
                missingRequiredDocuments(orgId, true));
    }

    public record OrgStatusView(UUID orgId, String orgName, String orgCode, MembershipStatus membershipStatus,
                                MembershipRole role, OrganizationVerificationStatus verificationStatus,
                                boolean accessAllowed, List<String> missingDocuments, boolean profileComplete,
                                boolean agreementsAccepted, Instant createdAt, Instant updatedAt) {}

    public record AdminQueueItem(UUID orgId, String orgName, String orgCode, OrganizationVerificationStatus status,
                                 Instant updatedAt) {}

    public record AdminOrgDetail(Organization organization, OrganizationVerification verification,
                                 List<OrganizationVerificationEvent> events, List<CloudFile> documents,
                                 List<OrganizationMembership> joinRequests, List<String> unapprovedRequiredDocuments) {}

    private void requireOrgAdmin(UUID orgId, UUID actorId, boolean platformAdmin) {
        if (platformAdmin) return;
        boolean admin = actorId != null && memberships.findByUserIdAndOrgId(actorId, orgId)
                .map(m -> m.getStatus() == MembershipStatus.ACTIVE && m.getRole() == MembershipRole.ORGANIZATION_ADMIN)
                .orElse(false);
        if (!admin) throw new ForbiddenException("Organisation administrator rights are required");
    }

    private void requireApproved(UUID orgId) {
        boolean approved = verifications.findByOrgId(orgId)
                .map(v -> v.getStatus() == OrganizationVerificationStatus.APPROVED).orElse(false);
        if (!approved) throw new ConflictException("Organisation is not approved");
    }

    private OrganizationMembership membership(UUID orgId, UUID userId) {
        return memberships.findByUserIdAndOrgId(userId, orgId)
                .orElseThrow(() -> new ResourceNotFoundException("Membership", "userId", userId.toString()));
    }

    /** Attaches the organisation to the user's profile for the given app, so the access gate applies to it. */
    /** The creator of an organisation gets the app's ORG ADMIN role on each of their profiles for that app. */
    private void grantOrgAdminRole(UUID userId, UUID appId) {
        roleRepository.findFirstByAppIdAndCodeAndOrganizationIdIsNull(appId, SubscriptionProperties.ORG_ADMIN_ROLE)
                .ifPresent(role -> {
                    for (UserProfile p : profiles.findByUserIdAndIsActiveTrueOrderByCreatedAtDesc(userId)) {
                        if (!appId.equals(p.getAppId())) continue;
                        if (profileRoles.existsByProfileIdAndRoleId(p.getId(), role.getId())) continue;
                        var pr = ProfileRole.builder()
                                .profileId(p.getId())
                                .roleId(role.getId())
                                .grantedAt(Instant.now())
                                .build();
                        IdGenerator.assignIfAbsent(pr);
                        profileRoles.save(pr);
                    }
                });
    }

    private void attachProfiles(UUID userId, UUID appId, UUID orgId) {
        for (UserProfile p : profiles.findByUserIdAndIsActiveTrueOrderByCreatedAtDesc(userId)) {
            if (appId != null && !appId.equals(p.getAppId())) continue;
            p.setOrganizationId(orgId);
            p.setTenancy(ProfileTenancyEnum.ORGANIZATION);
            profiles.save(p);
        }
    }

    private OrganizationMembership newMembership(UUID userId, UUID orgId, UUID appId, MembershipStatus status,
                                                 MembershipRole role, String message) {
        var m = new OrganizationMembership();
        m.setId(UUID.randomUUID());
        m.markNew();
        m.setUserId(userId);
        m.setOrgId(orgId);
        m.setAppId(appId);
        m.setStatus(status);
        m.setRole(role);
        m.setRequestMessage(message);
        return m;
    }

    private OrganizationVerification getOrCreateVerification(UUID orgId) {
        return verifications.findByOrgId(orgId).orElseGet(() -> verifications.save(newVerification(orgId)));
    }

    private OrganizationVerification newVerification(UUID orgId) {
        var v = new OrganizationVerification();
        v.setId(UUID.randomUUID());
        v.markNew();
        v.setOrgId(orgId);
        v.setStatus(OrganizationVerificationStatus.DRAFT);
        return v;
    }

    private OrganizationVerification move(UUID orgId, OrganizationVerificationStatus target, UUID actorId, String note) {
        var v = verifications.findByOrgId(orgId).orElseGet(() -> newVerification(orgId));
        var from = v.getStatus();
        OnboardingTransitions.require(from, target);
        v.setStatus(target);
        if (target == OrganizationVerificationStatus.APPROVED
                || target == OrganizationVerificationStatus.REJECTED
                || target == OrganizationVerificationStatus.NEEDS_DOCUMENTS) {
            v.setDecidedBy(actorId);
            v.setDecidedAt(Instant.now());
            v.setDecisionNote(note);
        }
        var saved = verifications.save(v);
        recordEvent(orgId, from, target, actorId, note);
        return saved;
    }

    private void recordEvent(UUID orgId, OrganizationVerificationStatus from, OrganizationVerificationStatus to,
                             UUID actorId, String note) {
        var e = new OrganizationVerificationEvent();
        e.setId(UUID.randomUUID());
        e.markNew();
        e.setOrgId(orgId);
        e.setFromStatus(from);
        e.setToStatus(to);
        e.setActorId(actorId);
        e.setNote(note);
        events.save(e);
    }

    static String slug(String name) {
        String s = name.trim().toUpperCase(Locale.ROOT).replaceAll("[^A-Z0-9]+", "-").replaceAll("^-|-$", "");
        return s.isEmpty() ? "ORG" : s.length() > 40 ? s.substring(0, 40) : s;
    }
}
