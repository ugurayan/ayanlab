package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.entity.Organization;
import com.ayanlab.core.entity.OrganizationMembership;
import com.ayanlab.core.entity.OrganizationVerification;
import com.ayanlab.core.entity.OrganizationVerificationEvent;
import com.ayanlab.core.entity.UserProfile;
import com.ayanlab.core.enums.FileStatusEnum;
import com.ayanlab.core.enums.MembershipRole;
import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationDecision;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.enums.ProfileTenancyEnum;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.core.repository.CloudFileRepository;
import com.ayanlab.core.repository.OrganizationMembershipRepository;
import com.ayanlab.core.repository.OrganizationRepository;
import com.ayanlab.core.repository.OrganizationVerificationEventRepository;
import com.ayanlab.core.repository.OrganizationVerificationRepository;
import com.ayanlab.core.repository.UserProfileRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class OrganizationOnboardingServiceTest {

    private final Map<UUID, Organization> orgStore = new ConcurrentHashMap<>();
    private final Map<String, OrganizationMembership> memberStore = new ConcurrentHashMap<>();
    private final Map<UUID, OrganizationVerification> verificationStore = new ConcurrentHashMap<>();
    private final List<OrganizationVerificationEvent> eventStore = new ArrayList<>();
    private final List<CloudFile> fileStore = new ArrayList<>();
    private final List<UserProfile> profileStore = new ArrayList<>();

    private final UUID app = UUID.randomUUID();
    private final UUID admin = UUID.randomUUID();
    private final UUID user = UUID.randomUUID();
    private final UUID platformAdmin = UUID.randomUUID();
    private OrganizationOnboardingService service;
    private com.ayanlab.core.subscription.SubscriptionEntitlementService entitlements;
    private com.ayanlab.core.repository.RoleRepository roleRepo;
    private com.ayanlab.core.repository.ProfileRoleRepository profileRoleRepo;
    private OrganizationRepository orgRepo;
    private com.ayanlab.core.repository.OrganizationUserRepository orgUserRepo;

    @BeforeEach
    void setUp() {
        orgRepo = mock(OrganizationRepository.class);
        var memberRepo = mock(OrganizationMembershipRepository.class);
        var verRepo = mock(OrganizationVerificationRepository.class);
        var eventRepo = mock(OrganizationVerificationEventRepository.class);
        var profileRepo = mock(UserProfileRepository.class);
        var fileRepo = mock(CloudFileRepository.class);
        orgUserRepo = mock(com.ayanlab.core.repository.OrganizationUserRepository.class);
        when(orgUserRepo.existsByUserIdAndOrgId(any(), any())).thenReturn(false);
        when(orgRepo.existsById(any())).thenReturn(false);

        when(orgRepo.save(any())).thenAnswer(i -> { Organization o = i.getArgument(0); orgStore.put(o.getId(), o); return o; });
        when(orgRepo.findById(any())).thenAnswer(i -> Optional.ofNullable(orgStore.get(i.getArgument(0))));
        when(orgRepo.findFirstByCode(anyString())).thenAnswer(i -> orgStore.values().stream()
                .filter(o -> i.getArgument(0).equals(o.getCode())).findFirst());
        when(orgRepo.findAllById(any())).thenAnswer(i -> {
            Iterable<UUID> ids = i.getArgument(0);
            List<Organization> out = new ArrayList<>();
            ids.forEach(id -> { if (orgStore.containsKey(id)) out.add(orgStore.get(id)); });
            return out;
        });

        when(memberRepo.findByUserIdAndOrgId(any(), any())).thenAnswer(i ->
                Optional.ofNullable(memberStore.get(i.getArgument(0) + ":" + i.getArgument(1))));
        when(memberRepo.findByOrgIdAndStatus(any(), any())).thenAnswer(i -> memberStore.values().stream()
                .filter(m -> m.getOrgId().equals(i.getArgument(0)) && m.getStatus() == i.getArgument(1)).toList());
        when(memberRepo.findByUserId(any())).thenAnswer(i -> memberStore.values().stream()
                .filter(m -> m.getUserId().equals(i.getArgument(0))).toList());
        when(memberRepo.existsByUserIdAndAgreementsAcceptedAtIsNotNull(any())).thenAnswer(i -> memberStore.values().stream()
                .anyMatch(m -> m.getUserId().equals(i.getArgument(0)) && m.getAgreementsAcceptedAt() != null));
        when(memberRepo.save(any())).thenAnswer(i -> {
            OrganizationMembership m = i.getArgument(0);
            memberStore.put(m.getUserId() + ":" + m.getOrgId(), m);
            return m;
        });

        when(verRepo.findByOrgId(any())).thenAnswer(i -> Optional.ofNullable(verificationStore.get(i.getArgument(0))));
        when(verRepo.findByStatusIn(any())).thenAnswer(i -> {
            var statuses = (java.util.Collection<?>) i.getArgument(0);
            return verificationStore.values().stream().filter(v -> statuses.contains(v.getStatus())).toList();
        });
        when(verRepo.save(any())).thenAnswer(i -> {
            OrganizationVerification v = i.getArgument(0);
            verificationStore.put(v.getOrgId(), v);
            return v;
        });

        when(eventRepo.save(any())).thenAnswer(i -> { eventStore.add(i.getArgument(0)); return i.getArgument(0); });

        when(profileRepo.findByUserIdAndIsActiveTrueOrderByCreatedAtDesc(any())).thenAnswer(i -> profileStore.stream()
                .filter(p -> p.getUserId().equals(i.getArgument(0))).toList());
        when(profileRepo.save(any())).thenAnswer(i -> i.getArgument(0));

        when(fileRepo.findByEntityTypeAndEntityIdAndIsActiveTrue(any(), any())).thenAnswer(i -> fileStore.stream()
                .filter(f -> f.getEntityId().equals(i.getArgument(1))).toList());

        entitlements = mock(com.ayanlab.core.subscription.SubscriptionEntitlementService.class);
        roleRepo = mock(com.ayanlab.core.repository.RoleRepository.class);
        profileRoleRepo = mock(com.ayanlab.core.repository.ProfileRoleRepository.class);
        service = new OrganizationOnboardingService(orgRepo, memberRepo, verRepo, eventRepo, profileRepo, fileRepo, orgUserRepo, entitlements, roleRepo, profileRoleRepo);
        // Adding users is allowed by default; individual tests override this to check the subscription gate.
        when(entitlements.resolve(any(), any()))
                .thenReturn(new com.ayanlab.core.subscription.SubscriptionEntitlementService.Entitlement("ACTIVE", true, null, null));
        addProfile(user);
        addProfile(admin);
    }

    private void addProfile(UUID userId) {
        var p = new UserProfile();
        p.setId(UUID.randomUUID());
        p.setUserId(userId);
        p.setAppId(app);
        p.setTenancy(ProfileTenancyEnum.PERSONAL);
        profileStore.add(p);
    }

    @Test
    void creatingOrganizationGivesTheCreatorTheOrgAdminRole() {
        var role = new com.ayanlab.core.entity.Role();
        role.setId(UUID.randomUUID());
        when(roleRepo.findFirstByAppIdAndCodeAndOrganizationIdIsNull(app, "ORG_ADMIN")).thenReturn(java.util.Optional.of(role));
        createOrg();
        verify(profileRoleRepo).save(org.mockito.ArgumentMatchers.argThat(pr ->
                pr.getRoleId().equals(role.getId())));
    }

    @Test
    void creatingOrganizationStartsTrialOnTheAppItWasCreatedFrom() {
        var org = createOrg();
        verify(entitlements).ensureTrial(org.getId(), app);
    }

    private Organization createOrg() {
        return service.createOrganization(admin, app, "Acme Demo LLC", null, "demo");
    }

    private void uploadRequiredDocs(UUID orgId, boolean approved) {
        for (String key : List.of("EIN_LETTER", "BUSINESS_LICENSE", "OWNER_ID")) {
            var f = new CloudFile();
            f.setId(UUID.randomUUID());
            f.setEntityType(OrganizationOnboardingService.DOCUMENT_ENTITY);
            f.setEntityId(orgId);
            f.setEntityName(key);
            f.setOriginalFileName(key.toLowerCase() + ".pdf");
            f.setStatus(FileStatusEnum.UPLOADED);
            f.setIsApproved(approved);
            fileStore.add(f);
        }
    }

    /** Creates an organisation, uploads its documents, sends it for review and approves it. */
    private Organization approvedOrg() {
        var org = createOrg();
        uploadRequiredDocs(org.getId(), true);
        service.submit(org.getId(), admin, false);
        service.startReview(org.getId(), platformAdmin);
        service.decide(org.getId(), OrganizationDecision.APPROVE, "ok", platformAdmin);
        return org;
    }

    @Test
    void creatingOrganisationMakesCreatorAdminAndAttachesProfile() {
        var org = createOrg();
        var m = memberStore.get(admin + ":" + org.getId());
        assertEquals(MembershipStatus.ACTIVE, m.getStatus());
        assertEquals(MembershipRole.ORGANIZATION_ADMIN, m.getRole());
        assertEquals(OrganizationVerificationStatus.DRAFT, verificationStore.get(org.getId()).getStatus());
        assertEquals(org.getId(), profileStore.get(1).getOrganizationId());
        assertEquals(ProfileTenancyEnum.ORGANIZATION, profileStore.get(1).getTenancy());
        assertFalse(service.hasAccess(admin, org.getId()), "organisation not approved yet");
    }

    @Test
    void duplicateOrganisationCodeIsRefused() {
        createOrg();
        assertThrows(ConflictException.class, () -> service.createOrganization(admin, app, "Acme Demo LLC", null, null));
    }

    @Test
    void submitNeedsAllRequiredDocumentsUploaded() {
        var org = createOrg();
        assertThrows(ConflictException.class, () -> service.submit(org.getId(), admin, false));
    }

    @Test
    void approvalNeedsAllRequiredDocumentsApproved() {
        var org = createOrg();
        uploadRequiredDocs(org.getId(), false);
        service.submit(org.getId(), admin, false);
        service.startReview(org.getId(), platformAdmin);
        assertThrows(ConflictException.class, () -> service.decide(org.getId(), OrganizationDecision.APPROVE, null, platformAdmin));
    }

    @Test
    void joinRequestToUnapprovedOrganisationIsRefused() {
        var org = createOrg();
        assertThrows(ConflictException.class, () -> service.requestJoin(user, org.getId(), app, "hi", null));
    }

    @Test
    void addingAUserNeedsAnActiveSubscription() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, "hello", null);
        when(entitlements.resolve(org.getId(), app))
                .thenReturn(new com.ayanlab.core.subscription.SubscriptionEntitlementService.Entitlement("TRIALING", true, null, 2L));
        assertThrows(ConflictException.class, () -> service.decideJoin(org.getId(), user, true, admin, false));
    }

    @Test
    void joinFlowGivesAccessOnlyWhenMemberAndOrganisationBothApproved() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, "hello", null);
        assertFalse(service.hasAccess(user, org.getId()), "requested is not access");

        service.decideJoin(org.getId(), user, true, admin, false);
        assertTrue(service.hasAccess(user, org.getId()));
        var p = profileStore.get(0); // the joining user's profile (admin's profile is index 1)
        assertEquals(org.getId(), p.getOrganizationId());
        assertEquals(ProfileTenancyEnum.ORGANIZATION, p.getTenancy());
    }

    @Test
    void onlyOrganisationAdminsOrPlatformApproversDecideJoins() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, null, null);
        var stranger = UUID.randomUUID();
        assertThrows(ForbiddenException.class, () -> service.decideJoin(org.getId(), user, true, stranger, false));
        assertThrows(ForbiddenException.class, () -> service.listJoinRequests(org.getId(), user, false));
        assertEquals(1, service.listJoinRequests(org.getId(), admin, false).size());
        assertEquals(1, service.listJoinRequests(org.getId(), platformAdmin, true).size());
    }

    @Test
    void joinWithAgreementsStoresThemOnTheLink() {
        var org = approvedOrg();
        var all = new OrganizationOnboardingService.Agreements(true, true, true, true, true);
        var m = service.requestJoin(user, org.getId(), app, null, all);
        assertNotNull(m.getAgreementsAcceptedAt());
        assertTrue(service.hasAcceptedAgreements(user));
    }

    @Test
    void joinWithPartialAgreementsIsRefusedAndStoresNothing() {
        var org = approvedOrg();
        var partial = new OrganizationOnboardingService.Agreements(true, true, true, true, false);
        assertThrows(BadRequestException.class, () -> service.requestJoin(user, org.getId(), app, null, partial));
        assertFalse(service.hasAcceptedAgreements(user));
    }

    @Test
    void activeLinkWithoutAgreementsCanBeStamped() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, null, null);
        service.decideJoin(org.getId(), user, true, admin, false);
        assertFalse(service.hasAcceptedAgreements(user));
        var all = new OrganizationOnboardingService.Agreements(true, true, true, true, true);
        service.requestJoin(user, org.getId(), app, null, all);
        assertTrue(service.hasAcceptedAgreements(user));
        assertTrue(service.myStatus(user).get(0).agreementsAccepted());
    }

    @Test
    void joinWithoutAgreementsLeavesTheFlagUnset() {
        var org = approvedOrg();
        var m = service.requestJoin(user, org.getId(), app, null, null);
        assertNull(m.getAgreementsAcceptedAt());
        assertFalse(service.hasAcceptedAgreements(user));
    }

    @Test
    void rejectedJoinNeverBecomesActive() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, null, null);
        service.decideJoin(org.getId(), user, false, admin, false);
        assertThrows(ConflictException.class, () -> service.decideJoin(org.getId(), user, true, admin, false));
        assertFalse(service.hasAccess(user, org.getId()));
    }

    @Test
    void suspendedMemberLosesAccess() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, null, null);
        service.decideJoin(org.getId(), user, true, admin, false);
        assertTrue(service.hasAccess(user, org.getId()));
        service.suspend(org.getId(), user, admin, false);
        assertFalse(service.hasAccess(user, org.getId()));
    }

    @Test
    void documentRequestThenResubmitThenApprove() {
        var org = createOrg();
        uploadRequiredDocs(org.getId(), false);
        service.submit(org.getId(), admin, false);
        service.startReview(org.getId(), platformAdmin);
        service.decide(org.getId(), OrganizationDecision.REQUEST_DOCUMENTS, "need a clearer EIN letter", platformAdmin);
        assertEquals(OrganizationVerificationStatus.NEEDS_DOCUMENTS, verificationStore.get(org.getId()).getStatus());
        assertEquals("need a clearer EIN letter", verificationStore.get(org.getId()).getDecisionNote());

        fileStore.forEach(f -> f.setIsApproved(true));
        service.submit(org.getId(), admin, false);
        service.startReview(org.getId(), platformAdmin);
        service.decide(org.getId(), OrganizationDecision.APPROVE, null, platformAdmin);
        assertEquals(OrganizationVerificationStatus.APPROVED, verificationStore.get(org.getId()).getStatus());
    }

    @Test
    void everyVerificationChangeIsRecorded() {
        approvedOrg();
        assertEquals(3, eventStore.size(), "submit, start review, approve");
        var last = eventStore.get(eventStore.size() - 1);
        assertEquals(OrganizationVerificationStatus.IN_REVIEW, last.getFromStatus());
        assertEquals(OrganizationVerificationStatus.APPROVED, last.getToStatus());
        assertEquals(platformAdmin, last.getActorId());
    }

    @Test
    void searchReturnsOnlyApprovedOrganisations() {
        var org = createOrg();
        assertTrue(service.searchApproved("acme").isEmpty(), "unapproved organisations are not searchable");
        uploadRequiredDocs(org.getId(), true);
        service.submit(org.getId(), admin, false);
        service.startReview(org.getId(), platformAdmin);
        service.decide(org.getId(), OrganizationDecision.APPROVE, "ok", platformAdmin);
        var found = service.searchApproved("acme");
        assertEquals(1, found.size());
        assertEquals(org.getId(), found.get(0).getId());
        assertTrue(service.searchApproved("zzz").isEmpty());
    }

    @Test
    void myStatusShowsWhetherAccessIsAllowed() {
        var org = approvedOrg();
        service.requestJoin(user, org.getId(), app, null, null);
        var pending = service.myStatus(user).get(0);
        assertEquals(MembershipStatus.REQUESTED, pending.membershipStatus());
        assertFalse(pending.accessAllowed());

        service.decideJoin(org.getId(), user, true, admin, false);
        var active = service.myStatus(user).get(0);
        assertTrue(active.accessAllowed());
        assertEquals(OrganizationVerificationStatus.APPROVED, active.verificationStatus());
    }

    @Test
    void unknownUserOrOrganisationIsDenied() {
        assertFalse(service.hasAccess(UUID.randomUUID(), UUID.randomUUID()));
        assertFalse(service.hasAccess(null, null));
    }

    @Test
    void legacyMemberOfLegacyOrganisationKeepsAccessWithoutOnboardingRows() {
        var legacyOrg = UUID.randomUUID();
        var legacyUser = UUID.randomUUID();
        when(orgRepo.existsById(legacyOrg)).thenReturn(true);
        when(orgUserRepo.existsByUserIdAndOrgId(legacyUser, legacyOrg)).thenReturn(true);
        assertTrue(service.hasAccess(legacyUser, legacyOrg));
        assertFalse(service.hasAccess(legacyUser, UUID.randomUUID()), "unknown organisation stays closed");
    }
}
