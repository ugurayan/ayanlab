package com.ayanlab.core.service.impl;

import com.ayanlab.core.authz.catalog.AppAuthorizationCatalog;
import com.ayanlab.core.authz.catalog.AppAuthorizationCatalog.*;
import com.ayanlab.core.enums.MembershipRole;
import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationEntityType;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.enums.PermissionEffectEnum;
import com.ayanlab.core.enums.ProfileTenancyEnum;
import com.ayanlab.core.enums.RegistrationStatusEnum;
import com.ayanlab.core.entity.*;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.*;
import com.ayanlab.core.util.IdGenerator;
import com.ayanlab.core.util.PermissionCodes;
import com.ayanlab.core.util.SystemActorIds;
import org.springframework.beans.factory.annotation.Value;
import com.ayanlab.core.util.ProfileSlugHelper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.*;

/**
 * Imports an application's authorization catalog (its organisations, permissions, policy groups and the links
 * between them) into the database.
 * What: importCatalog(catalog) writes the catalog and returns an ImportResult with the counts of what was created
 * or updated.
 * Why: an application declares what it needs (its permissions and roles) once, and the platform stores it so
 * access checks can use it.
 * How: each item is matched by its code. Existing items are updated, and new ones are created. Each counter is
 * kept in a small Counter class.
 * Note: this runs when an app registers its catalog, through InternalAuthorizationCatalogController.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-12-12
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthorizationCatalogImportService {

    /**
     * When true, a catalog publish also updates the password of users that already exist (matched by email + app).
     * Off by default so production accounts are never reset by a startup publish. Dev/test only.
     */
    @Value("${platform.authz.catalog.sync-existing-passwords:${AUTHZ_CATALOG_SYNC_PASSWORDS:false}}")
    private boolean syncExistingPasswords;

    private final AppRepository appRepository;
    private final OrganizationRepository organizationRepository;
    private final ApplicationOrganizationRepository applicationOrganizationRepository;
    private final PermissionRepository permissionRepository;
    private final ApplicationPermissionRepository applicationPermissionRepository;
    private final PolicyGroupRepository policyGroupRepository;
    private final PolicyGroupPermissionRepository policyGroupPermissionRepository;
    private final RoleRepository roleRepository;
    private final RolePolicyGroupRepository rolePolicyGroupRepository;
    private final UserRepository userRepository;
    private final UserProfileRepository profileRepository;
    private final ApplicationUserRepository applicationUserRepository;
    private final OrganizationUserRepository organizationUserRepository;
    private final ProfileRoleRepository profileRoleRepository;
    private final ProfilePolicyGroupRepository profilePolicyGroupRepository;
    private final ProfilePermissionRepository profilePermissionRepository;
    private final ProfileUserTypeRepository profileUserTypeRepository;
    private final ProfileResourceScopeRepository profileResourceScopeRepository;
    private final UserDetailRepository userDetailRepository;
    private final OrganizationVerificationRepository organizationVerificationRepository;
    private final OrganizationMembershipRepository organizationMembershipRepository;
    private final PasswordEncoder passwordEncoder;

    public record ImportResult(String appCode, int organizations, int permissions, int policyGroups,
                               int policyGroupLinks, int roles, int users, int userGrants) {}

    @Transactional
    public ImportResult importCatalog(AppAuthorizationCatalog catalog) {
        List<String> errors = catalog.validate();
        if (!errors.isEmpty()) {
            throw new CoreException("VALIDATION_ERROR", "Invalid authorization catalog: " + String.join("; ", errors));
        }
        App app = appRepository.findByCode(catalog.appCode())
            .orElseThrow(() -> new CoreException("NOT_FOUND", "App not found: " + catalog.appCode()));

        Counter c = new Counter();
        Map<String, Organization> orgs = importOrganizations(app, catalog, c);
        importPermissions(app, catalog, c);
        Map<String, PolicyGroup> groups = importPolicyGroups(app, catalog, c);
        Map<String, Role> roles = importRoles(app, catalog, groups, c);
        importUsers(app, catalog, orgs, roles, groups, c);

        ImportResult result = new ImportResult(app.getCode(), c.organizations, c.permissions, c.policyGroups,
            c.policyGroupLinks, c.roles, c.users, c.userGrants);
        log.info("[AuthorizationCatalogImport] {}", result);
        return result;
    }

    private Map<String, Organization> importOrganizations(App app, AppAuthorizationCatalog catalog, Counter c) {
        Map<String, Organization> byCode = new HashMap<>();
        for (OrganizationSpec spec : catalog.organizationsOrEmpty()) {
            Organization org = organizationRepository.findFirstByCode(spec.code()).orElseGet(() -> {
                Organization created = Organization.builder().code(spec.code()).name(spec.name()).description(spec.description()).build();
                created.setId(spec.id() != null && !spec.id().isBlank() ? UUID.fromString(spec.id()) : stableOrganizationId(spec.code()));
                created.markNew();
                c.organizations++;
                return organizationRepository.save(created);
            });
            if (!applicationOrganizationRepository.existsByAppIdAndOrgId(app.getId(), org.getId())) {
                ApplicationOrganization link = ApplicationOrganization.builder().appId(app.getId()).orgId(org.getId()).build();
                IdGenerator.assignIfAbsent(link);
                applicationOrganizationRepository.save(link);
            }
            if (Boolean.TRUE.equals(spec.approved())) {
                org = approveSeedOrganization(org, spec.profile());
            }
            byCode.put(spec.code(), org);
        }
        return byCode;
    }

    /**
     * Seeded organisations marked approved skip onboarding: the company profile is filled where empty, the five
     * agreements are stamped, and the verification row is APPROVED. Runs on every start; an explicit REJECTED
     * decision is left alone.
     */
    private Organization approveSeedOrganization(Organization org, OrganizationProfileSpec p) {
        Instant now = Instant.now();
        if (p != null) {
            if (org.getLegalName() == null) org.setLegalName(p.legalName());
            if (org.getDbaName() == null) org.setDbaName(p.dbaName());
            if (org.getEntityType() == null && p.entityType() != null) org.setEntityType(OrganizationEntityType.valueOf(p.entityType()));
            if (org.getEin() == null) org.setEin(p.ein());
            if (org.getStateOfFormation() == null) org.setStateOfFormation(p.stateOfFormation());
            if (org.getAddressLine1() == null) org.setAddressLine1(p.addressLine1());
            if (org.getAddressLine2() == null) org.setAddressLine2(p.addressLine2());
            if (org.getCity() == null) org.setCity(p.city());
            if (org.getStateCode() == null) org.setStateCode(p.stateCode());
            if (org.getPostalCode() == null) org.setPostalCode(p.postalCode());
            if (org.getBusinessPhone() == null) org.setBusinessPhone(p.businessPhone());
            if (org.getBusinessEmail() == null) org.setBusinessEmail(p.businessEmail());
            if (org.getWebsiteUrl() == null) org.setWebsiteUrl(p.websiteUrl());
            if (org.getIndustry() == null) org.setIndustry(p.industry());
            if (org.getOwnerName() == null) org.setOwnerName(p.ownerName());
            if (org.getOwnerTitle() == null) org.setOwnerTitle(p.ownerTitle());
            if (org.getOwnerOwnershipPercent() == null) org.setOwnerOwnershipPercent(p.ownerOwnershipPercent());
        }
        if (org.getTermsAcceptedAt() == null) org.setTermsAcceptedAt(now);
        if (org.getPrivacyAcceptedAt() == null) org.setPrivacyAcceptedAt(now);
        if (org.getESignAcceptedAt() == null) org.setESignAcceptedAt(now);
        if (org.getCommunicationsAcceptedAt() == null) org.setCommunicationsAcceptedAt(now);
        if (org.getAccuracyCertifiedAt() == null) org.setAccuracyCertifiedAt(now);
        if (org.getProfileCompletedAt() == null) org.setProfileCompletedAt(now);
        Organization saved = organizationRepository.save(org);

        OrganizationVerification v = organizationVerificationRepository.findByOrgId(saved.getId()).orElseGet(() -> {
            OrganizationVerification created = new OrganizationVerification();
            created.setId(UUID.randomUUID());
            created.markNew();
            created.setOrgId(saved.getId());
            return created;
        });
        if (v.getStatus() != OrganizationVerificationStatus.APPROVED && v.getStatus() != OrganizationVerificationStatus.REJECTED) {
            v.setStatus(OrganizationVerificationStatus.APPROVED);
            v.setDecidedAt(now);
            v.setDecisionNote("Approved by seed (demo organisation)");
            organizationVerificationRepository.save(v);
        }
        return saved;
    }

    /**
     * Seed users of an approved organisation get an ACTIVE membership with the agreements stamped, so they open
     * the workspace without the sign-up wizard. ORGANIZATION_ADMINISTRATOR maps to the membership admin role.
     * REJECTED / SUSPENDED memberships are admin decisions and are never overwritten.
     */
    private void activateSeedMembership(UUID appId, UUID userId, Organization org, UserSpec spec, UUID decidedBy) {
        Instant now = Instant.now();
        boolean orgAdmin = spec.roles() != null && spec.roles().stream().anyMatch(r -> r.equals("ORGANIZATION_ADMINISTRATOR"));
        OrganizationMembership m = organizationMembershipRepository.findByUserIdAndOrgId(userId, org.getId()).orElseGet(() -> {
            OrganizationMembership created = new OrganizationMembership();
            created.setId(UUID.randomUUID());
            created.markNew();
            created.setUserId(userId);
            created.setOrgId(org.getId());
            created.setAppId(appId);
            return created;
        });
        if (m.getStatus() == MembershipStatus.REJECTED || m.getStatus() == MembershipStatus.SUSPENDED) {
            return;
        }
        m.setStatus(MembershipStatus.ACTIVE);
        m.setRole(orgAdmin ? MembershipRole.ORGANIZATION_ADMIN : MembershipRole.MEMBER);
        if (m.getDecidedAt() == null) {
            m.setDecidedAt(now);
            m.setDecidedBy(decidedBy);
        }
        if (m.getAgreementsAcceptedAt() == null) {
            m.setAgreementsAcceptedAt(now);
        }
        organizationMembershipRepository.save(m);
    }

    private void importPermissions(App app, AppAuthorizationCatalog catalog, Counter c) {
        Set<UUID> linked = new HashSet<>();
        applicationPermissionRepository.findByAppId(app.getId()).forEach(ap -> linked.add(ap.getPermissionId()));
        for (ResourceSpec resource : catalog.resourcesOrEmpty()) {
            for (String action : resource.actions()) {
                String code = PermissionCodes.of(app.getCode(), resource.code(), action);
                Permission permission = permissionRepository.findFirstByCode(code).orElseGet(() -> {
                    Permission created = Permission.builder()
                        .code(code)
                        .name(capitalize(action) + " " + (resource.name() != null ? resource.name() : resource.code()))
                        .appCode(app.getCode())
                        .module(resource.module() != null ? resource.module() : resource.code())
                        .resource(resource.code())
                        .action(action)
                        .build();
                    IdGenerator.assignIfAbsent(created);
                    c.permissions++;
                    return permissionRepository.save(created);
                });
                if (linked.add(permission.getId())) {
                    ApplicationPermission link = ApplicationPermission.builder().appId(app.getId()).permissionId(permission.getId()).build();
                    IdGenerator.assignIfAbsent(link);
                    applicationPermissionRepository.save(link);
                }
            }
        }
    }

    private Map<String, PolicyGroup> importPolicyGroups(App app, AppAuthorizationCatalog catalog, Counter c) {
        List<Permission> appPermissions = permissionRepository.findByAppCodeAndIsActiveTrueOrderByCodeAsc(app.getCode());
        Map<String, PolicyGroup> byCode = new HashMap<>();
        for (PolicyGroupSpec spec : catalog.policyGroupsOrEmpty()) {
            PolicyGroup group = policyGroupRepository.findByAppIdAndCode(app.getId(), spec.code()).orElseGet(() -> {
                PolicyGroup created = PolicyGroup.builder().appId(app.getId()).code(spec.code()).name(spec.name()).description(spec.description()).build();
                IdGenerator.assignIfAbsent(created);
                c.policyGroups++;
                return policyGroupRepository.save(created);
            });
            byCode.put(spec.code(), group);

            List<String> includes = spec.permissions() != null ? spec.permissions() : List.of();
            List<String> excludes = spec.excludes() != null ? spec.excludes() : List.of();
            for (Permission permission : appPermissions) {
                String code = permission.getCode();
                boolean included = includes.stream().anyMatch(p -> PermissionCodes.implies(p, code));
                boolean excluded = excludes.stream().anyMatch(p -> PermissionCodes.implies(p, code));
                if (included && !excluded
                    && !policyGroupPermissionRepository.existsByPolicyGroupIdAndPermissionId(group.getId(), permission.getId())) {
                    PolicyGroupPermission link = PolicyGroupPermission.builder().policyGroupId(group.getId()).permissionId(permission.getId()).build();
                    IdGenerator.assignIfAbsent(link);
                    policyGroupPermissionRepository.save(link);
                    c.policyGroupLinks++;
                }
            }
            for (String code : spec.platformPermissions() != null ? spec.platformPermissions() : List.<String>of()) {
                Optional<Permission> platformPermission = permissionRepository.findFirstByCode(code);
                if (platformPermission.isEmpty()) {
                    log.warn("[AuthorizationCatalogImport] Unknown platform permission {} in policy group {}", code, spec.code());
                    continue;
                }
                // The resolver only returns permissions linked to the app, so the platform permission is linked too.
                if (!applicationPermissionRepository.existsByAppIdAndPermissionId(app.getId(), platformPermission.get().getId())) {
                    ApplicationPermission appLink = ApplicationPermission.builder().appId(app.getId()).permissionId(platformPermission.get().getId()).build();
                    IdGenerator.assignIfAbsent(appLink);
                    applicationPermissionRepository.save(appLink);
                }
                if (!policyGroupPermissionRepository.existsByPolicyGroupIdAndPermissionId(group.getId(), platformPermission.get().getId())) {
                    PolicyGroupPermission link = PolicyGroupPermission.builder().policyGroupId(group.getId()).permissionId(platformPermission.get().getId()).build();
                    IdGenerator.assignIfAbsent(link);
                    policyGroupPermissionRepository.save(link);
                    c.policyGroupLinks++;
                }
            }
        }
        return byCode;
    }

    private Map<String, Role> importRoles(App app, AppAuthorizationCatalog catalog, Map<String, PolicyGroup> groups, Counter c) {
        Map<String, Role> byCode = new HashMap<>();
        for (RoleSpec spec : catalog.rolesOrEmpty()) {
            Role role = roleRepository.findFirstByAppIdAndCodeAndOrganizationIdIsNull(app.getId(), spec.code()).orElseGet(() -> {
                Role created = Role.builder().appId(app.getId()).code(spec.code()).name(spec.name()).description(spec.description()).build();
                IdGenerator.assignIfAbsent(created);
                c.roles++;
                return roleRepository.save(created);
            });
            for (String groupCode : spec.policyGroups() != null ? spec.policyGroups() : List.<String>of()) {
                PolicyGroup group = groups.get(groupCode);
                if (!rolePolicyGroupRepository.existsByRoleIdAndPolicyGroupId(role.getId(), group.getId())) {
                    RolePolicyGroup link = RolePolicyGroup.builder().roleId(role.getId()).policyGroupId(group.getId()).build();
                    IdGenerator.assignIfAbsent(link);
                    rolePolicyGroupRepository.save(link);
                }
            }
            byCode.put(spec.code(), role);
        }
        return byCode;
    }

    /**
     * The seed user's mobile, or null when another user of the app already has it. A taken number (for example
     * by someone who signed up by hand with a demo number) must not fail the whole catalog import.
     */
    private String freeMobile(App app, UserSpec spec) {
        String mobile = spec.mobile();
        if (mobile == null || mobile.isBlank()) return null;
        if (userRepository.existsByMobileAndAppId(mobile, app.getId())) {
            log.warn("[AuthzCatalog] mobile {} of {} is taken by another user; creating the seed user without it",
                    mobile, spec.email());
            return null;
        }
        return mobile;
    }

    private void importUsers(App app, AppAuthorizationCatalog catalog, Map<String, Organization> orgs,
                             Map<String, Role> roles, Map<String, PolicyGroup> groups, Counter c) {
        List<UserSpec> ordered = new ArrayList<>(catalog.usersOrEmpty());
        ordered.sort(Comparator.comparing((UserSpec u) -> !Boolean.TRUE.equals(u.systemActor())));

        UUID systemProfileId = null;
        for (UserSpec spec : ordered) {
            boolean systemActor = Boolean.TRUE.equals(spec.systemActor());
            String email = spec.email().trim();
            if (Boolean.TRUE.equals(spec.demo())) {
                resetDemoUser(app, email, spec);
            }
            Organization org = spec.organizationCode() != null ? orgs.get(spec.organizationCode()) : null;

            UUID desiredUserId = parseUuid(spec.id()).orElseGet(() -> systemActor ? SystemActorIds.userId(app.getCode()) : null);
            UUID desiredProfileId = parseUuid(spec.profileId()).orElseGet(() -> systemActor ? SystemActorIds.profileId(app.getCode()) : null);

            User user = userRepository.findByEmailAndAppId(email, app.getId()).map(existing -> {
                if (syncExistingPasswords && spec.password() != null && !spec.password().isBlank()) {
                    existing.setPassword(passwordEncoder.encode(spec.password()));
                    return userRepository.save(existing);
                }
                return existing;
            }).orElseGet(() -> {
                User created = User.builder()
                    .appId(app.getId())
                    .email(email)
                    .password(passwordEncoder.encode(spec.password() != null ? spec.password() : "password"))
                    .firstName(spec.firstName() != null ? spec.firstName() : "System")
                    .lastName(spec.lastName() != null ? spec.lastName() : "Actor")
                    .mobile(freeMobile(app, spec))
                    .birthDate(spec.birthDate() != null ? spec.birthDate() : "1970-01-01")
                    .build();
                if (desiredUserId != null) {
                    created.setId(desiredUserId);
                    created.markNew();
                } else {
                    IdGenerator.assignIfAbsent(created);
                }
                c.users++;
                return userRepository.save(created);
            });
            if (!applicationUserRepository.existsByAppIdAndUserId(app.getId(), user.getId())) {
                ApplicationUser link = ApplicationUser.builder().appId(app.getId()).userId(user.getId()).build();
                IdGenerator.assignIfAbsent(link);
                applicationUserRepository.save(link);
            }

            final UUID userId = user.getId();
            final UUID fixedProfileId = desiredProfileId;
            UserProfile profile = profileRepository.findByUserIdAndAppId(userId, app.getId()).orElseGet(() -> {
                UserProfile created = UserProfile.builder()
                    .userId(userId)
                    .appId(app.getId())
                    .profileSlug(spec.profileSlug() != null ? spec.profileSlug() : (systemActor ? "system" : ProfileSlugHelper.defaultSlug(null)))
                    .profileName(spec.profileName() != null ? spec.profileName() : (systemActor ? "System" : null))
                    .tenancy(org != null ? ProfileTenancyEnum.ORGANIZATION : parseTenancy(spec.tenancy()))
                    .organizationId(org != null ? org.getId() : null)
                    .registrationStatus(parseStatus(spec.registrationStatus() != null ? spec.registrationStatus() : (systemActor ? "Approved" : null)))
                    .registeredAt(Instant.now())
                    .build();
                if (fixedProfileId != null) {
                    created.setId(fixedProfileId);
                    created.markNew();
                } else {
                    IdGenerator.assignIfAbsent(created);
                }
                return profileRepository.save(created);
            });
            if (org != null && profile.getOrganizationId() == null) {
                profile.setOrganizationId(org.getId());
                profile.setTenancy(ProfileTenancyEnum.ORGANIZATION);
                profile = profileRepository.save(profile);
            }
            if (org != null && !organizationUserRepository.existsByUserIdAndOrgId(user.getId(), org.getId())) {
                OrganizationUser link = OrganizationUser.builder().userId(user.getId()).orgId(org.getId()).build();
                IdGenerator.assignIfAbsent(link);
                organizationUserRepository.save(link);
            }

            if (systemActor) {
                systemProfileId = profile.getId();
            }
            UUID approverProfileId = systemProfileId != null ? systemProfileId : profile.getId();
            boolean approveProfile = systemActor || shouldApproveProfile(spec.registrationStatus());
            applySeedApprovals(user, profile, approverProfileId, approveProfile);
            if (org != null && approveProfile && isSeedApproved(catalog, org)) {
                activateSeedMembership(app.getId(), user.getId(), org, spec, approverProfileId);
            }

            UUID profileId = profile.getId();
            for (String roleCode : spec.roles() != null ? spec.roles() : List.<String>of()) {
                Role role = roles.get(roleCode);
                if (role == null) {
                    log.warn("[AuthorizationCatalogImport] Unknown role {} for user {}", roleCode, email);
                    continue;
                }
                if (!profileRoleRepository.existsByProfileIdAndRoleId(profileId, role.getId())) {
                    ProfileRole link = ProfileRole.builder().profileId(profileId).roleId(role.getId()).grantedAt(Instant.now()).build();
                    IdGenerator.assignIfAbsent(link);
                    profileRoleRepository.save(link);
                    c.userGrants++;
                }
            }
            for (String groupCode : spec.policyGroups() != null ? spec.policyGroups() : List.<String>of()) {
                PolicyGroup group = groups.get(groupCode);
                if (group == null) {
                    log.warn("[AuthorizationCatalogImport] Unknown policy group {} for user {}", groupCode, email);
                    continue;
                }
                if (!profilePolicyGroupRepository.existsByProfileIdAndPolicyGroupId(profileId, group.getId())) {
                    ProfilePolicyGroup link = ProfilePolicyGroup.builder().profileId(profileId).policyGroupId(group.getId()).grantedAt(Instant.now()).build();
                    IdGenerator.assignIfAbsent(link);
                    profilePolicyGroupRepository.save(link);
                    c.userGrants++;
                }
            }
            for (PermissionOverrideSpec override : spec.permissionOverrides() != null ? spec.permissionOverrides() : List.<PermissionOverrideSpec>of()) {
                Permission permission = permissionRepository.findFirstByCode(override.code()).orElseThrow();
                PermissionEffectEnum effect = PermissionEffectEnum.valueOf(override.effect());
                Optional<ProfilePermission> existing = profilePermissionRepository.findByProfileIdAndIsActiveTrue(profileId).stream()
                    .filter(pp -> permission.getId().equals(pp.getPermissionId()))
                    .findFirst();
                if (existing.isEmpty() && !profilePermissionRepository.existsByProfileIdAndPermissionId(profileId, permission.getId())) {
                    ProfilePermission link = ProfilePermission.builder().profileId(profileId).permissionId(permission.getId()).effect(effect).build();
                    IdGenerator.assignIfAbsent(link);
                    profilePermissionRepository.save(link);
                    c.userGrants++;
                } else if (existing.isPresent() && existing.get().getEffect() != effect) {
                    existing.get().setEffect(effect);
                    profilePermissionRepository.save(existing.get());
                    c.userGrants++;
                }
            }
        }
        if (systemProfileId == null) {
            log.warn("[AuthorizationCatalogImport] No systemActor user in catalog for app '{}'; approvedBy fell back to each profile", app.getCode());
        }
    }

    /** Email/SMS/name/birth verified for all seed users; profile isApproved only when not Pending. */
    private void applySeedApprovals(User user, UserProfile profile, UUID approvedByProfileId, boolean approveProfile) {
        Instant now = Instant.now();
        user.setIsEmailVerified(true);
        user.setEmailVerificationDate(now);
        user.setIsMobileVerified(true);
        user.setMobileVerificationDate(now.getEpochSecond());
        user.setFullNameVerified(true);
        user.setBirthdateVerified(true);
        user.setIsApproved(true);
        user.setApprovedBy(approvedByProfileId);
        user.setApprovedAt(now);
        userRepository.save(user);

        // Seeds are the source of truth on every start: existing rows are updated too, so a demo
        // that was Pending in the DB becomes Approved on re-run. Declined / Suspended / Terminated
        // are explicit admin decisions and are never overwritten by a seed.
        if (approveProfile) {
            profile.setIsApproved(true);
            profile.setApprovedBy(approvedByProfileId);
            profile.setApprovedAt(now);
            if (!isAdminDecision(profile.getRegistrationStatus())) {
                profile.setRegistrationStatus(RegistrationStatusEnum.Approved);
            }
        } else {
            // Intentional Pending demos stay gated on profile.isApproved=false.
            profile.setIsApproved(false);
            profile.setApprovedBy(null);
            profile.setApprovedAt(null);
            if (!isAdminDecision(profile.getRegistrationStatus())) {
                profile.setRegistrationStatus(RegistrationStatusEnum.Pending);
            }
        }
        profileRepository.save(profile);
    }

    private static boolean isSeedApproved(AppAuthorizationCatalog catalog, Organization org) {
        return catalog.organizationsOrEmpty().stream()
            .anyMatch(o -> org.getCode() != null && org.getCode().equals(o.code()) && Boolean.TRUE.equals(o.approved()));
    }

    private static boolean isAdminDecision(RegistrationStatusEnum status) {
        return status == RegistrationStatusEnum.Declined
            || status == RegistrationStatusEnum.Suspended
            || status == RegistrationStatusEnum.Terminated;
    }

    private static boolean shouldApproveProfile(String registrationStatus) {
        if (registrationStatus == null || registrationStatus.isBlank()) {
            return true;
        }
        RegistrationStatusEnum status = parseStatus(registrationStatus);
        return status != RegistrationStatusEnum.Pending
            && status != RegistrationStatusEnum.Declined
            && status != RegistrationStatusEnum.Suspended
            && status != RegistrationStatusEnum.Terminated;
    }

    /**
     * Demo accounts are reset on every platform start: the app-scoped profile with its roles, policy groups,
     * permissions, user types, details and resource scopes are deleted, the password is rewritten and the
     * profile is recreated by the regular import below (with its fixed profileId when the catalog gives one).
     */
    private void resetDemoUser(App app, String email, UserSpec spec) {
        userRepository.findByEmailAndAppId(email, app.getId()).ifPresent(existing -> {
            profileRepository.findByUserIdAndAppId(existing.getId(), app.getId()).ifPresent(profile -> {
                UUID profileId = profile.getId();
                profileRoleRepository.deleteByProfileId(profileId);
                profilePolicyGroupRepository.deleteByProfileId(profileId);
                profilePermissionRepository.deleteByProfileId(profileId);
                profileUserTypeRepository.deleteByProfileId(profileId);
                profileResourceScopeRepository.deleteByProfileId(profileId);
                userDetailRepository.deleteByProfileId(profileId);
                profileRepository.delete(profile);
            });
            applicationUserRepository.deleteByAppIdAndUserId(app.getId(), existing.getId());
            existing.setPassword(passwordEncoder.encode(spec.password() != null ? spec.password() : "password"));
            userRepository.save(existing);
            log.info("[AuthorizationCatalogImport] demo account reset: {} ({})", email, app.getCode());
        });
    }

    private static Optional<UUID> parseUuid(String raw) {
        if (raw == null || raw.isBlank()) {
            return Optional.empty();
        }
        try {
            return Optional.of(UUID.fromString(raw.trim()));
        } catch (IllegalArgumentException ex) {
            return Optional.empty();
        }
    }

    /** Same bytes as HRM {@code Ids.parse("hrm-org:" + code)} so both sides share one organization id. */
    static UUID stableOrganizationId(String code) {
        return UUID.nameUUIDFromBytes(("hrm-org:" + code).getBytes(StandardCharsets.UTF_8));
    }

    private static ProfileTenancyEnum parseTenancy(String value) {
        return value != null ? ProfileTenancyEnum.valueOf(value) : ProfileTenancyEnum.PERSONAL;
    }

    private static RegistrationStatusEnum parseStatus(String value) {
        return value != null ? RegistrationStatusEnum.valueOf(value) : RegistrationStatusEnum.Created;
    }

    private static String capitalize(String s) {
        return s.isEmpty() ? s : Character.toUpperCase(s.charAt(0)) + s.substring(1);
    }

    private static final class Counter {
        int organizations, permissions, policyGroups, policyGroupLinks, roles, users, userGrants;
    }
}
