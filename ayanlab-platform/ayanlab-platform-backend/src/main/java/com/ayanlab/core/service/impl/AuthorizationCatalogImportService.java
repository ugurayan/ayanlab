package com.ayanlab.core.service.impl;

import com.ayanlab.core.authz.catalog.AppAuthorizationCatalog;
import com.ayanlab.core.authz.catalog.AppAuthorizationCatalog.*;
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
 * Idempotent import of an {@link AppAuthorizationCatalog}. Upserts by natural key, only adds links
 * (never removes), and never overwrites passwords of existing users.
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
            byCode.put(spec.code(), org);
        }
        return byCode;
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
                    .mobile(spec.mobile())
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
