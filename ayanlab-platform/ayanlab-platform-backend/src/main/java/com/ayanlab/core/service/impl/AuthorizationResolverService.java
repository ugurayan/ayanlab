package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.dto.ResourceScopeDto;
import com.ayanlab.core.enums.PermissionEffectEnum;
import com.ayanlab.core.entity.*;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.enums.ProfileTenancyEnum;
import com.ayanlab.core.service.onboarding.OrganizationOnboardingService;
import com.ayanlab.core.subscription.SubscriptionEntitlementService;
import com.ayanlab.core.repository.*;
import com.ayanlab.core.service.IAuthorizationResolverService;
import com.ayanlab.security.authz.AuthzVersionChecker;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Works out what one profile is allowed to do. It gathers the profile's roles and policy groups, then the
 * permissions those grant, and applies the profile's own overrides, and returns the result as an
 * EffectiveAuthorization.
 *
 * What: resolveForProfile(profileId, context) builds the full list of role codes, permission codes, policy
 * group codes and resource scopes for a profile. resolveForCurrentProfile reads the profile id from the request
 * context.
 * Why: other code (the token guard and the authorization cache) needs one place that answers "what can this
 * profile do", so the rules are not repeated in each controller.
 * How (order of the rules):
 *  1. The profile must exist and be active, and must belong to the app in the context.
 *  2. Roles: only active roles of this app are kept. A role limited to an organisation applies only to that
 *     organisation's profiles. Expired role links are ignored.
 *  3. Policy groups: come from the roles and from the profile's own links (expired links are ignored).
 *  4. Permissions: the permissions of those groups are granted. The profile's own permission overrides are then
 *     applied: GRANT adds, DENY removes. A DENY always wins over a grant.
 *  5. Only permissions that belong to this app (linked to it, or with this app's code) are returned.
 *  6. The authorization version is the app's version and the profile's version together, so a change to either
 *     makes old cached results stale.
 * The method is read-only and runs in one read transaction.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class AuthorizationResolverService implements IAuthorizationResolverService {

    private final UserProfileRepository profileRepository;
    private final AppRepository appRepository;
    private final ProfileRoleRepository profileRoleRepository;
    private final ProfilePolicyGroupRepository profilePolicyGroupRepository;
    private final ProfilePermissionRepository profilePermissionRepository;
    private final ProfileResourceScopeRepository profileResourceScopeRepository;
    private final RoleRepository roleRepository;
    private final RolePolicyGroupRepository rolePolicyGroupRepository;
    private final PolicyGroupRepository policyGroupRepository;
    private final PolicyGroupPermissionRepository policyGroupPermissionRepository;
    private final ApplicationPermissionRepository applicationPermissionRepository;
    private final PermissionRepository permissionRepository;
    private final OrganizationOnboardingService onboarding;
    private final SubscriptionEntitlementService entitlements;

    /**
     * Permissions an organisation member keeps before the organisation is approved: uploading and reading their
     * own onboarding documents. Everything else (menus, accounting, users) stays closed.
     */
    static final Set<String> ONBOARDING_SELF_SERVICE_PERMISSIONS = Set.of("core:files:create", "core:files:read");

    @Override
    @Transactional(readOnly = true)
    public EffectiveAuthorization resolveForProfile(UUID profileId, CoreContext context) {
        UserProfile profile = profileRepository.findById(profileId)
            .orElseThrow(() -> new CoreException("NOT_FOUND", "Profile not found"));
        if (Boolean.FALSE.equals(profile.getIsActive())) {
            throw new CoreException("FORBIDDEN", "Profile is inactive");
        }
        UUID appId = profile.getAppId();
        if (context.getAppId() != null && !context.getAppId().equals(appId)) {
            throw new CoreException("FORBIDDEN", "Profile does not belong to current app");
        }
        Optional<App> app = appRepository.findById(appId);
        String appCode = app.map(App::getCode).orElse(null);
        Instant now = Instant.now();

        Set<UUID> assignedRoleIds = profileRoleRepository.findByProfileIdAndIsActiveTrue(profileId).stream()
            .filter(pr -> notExpired(pr.getExpiresAt(), now))
            .map(ProfileRole::getRoleId)
            .filter(Objects::nonNull)
            .collect(Collectors.toCollection(LinkedHashSet::new));

        List<Role> roles = assignedRoleIds.isEmpty() ? List.of() : roleRepository.findAllById(assignedRoleIds).stream()
            .filter(role -> Boolean.TRUE.equals(role.getIsActive()))
            .filter(role -> appId.equals(role.getAppId()))
            .filter(role -> role.getOrganizationId() == null || role.getOrganizationId().equals(profile.getOrganizationId()))
            .toList();
        Set<UUID> roleIds = roles.stream().map(Role::getId).collect(Collectors.toCollection(LinkedHashSet::new));
        Set<String> roleCodes = roles.stream().map(Role::getCode).collect(Collectors.toCollection(LinkedHashSet::new));

        Set<UUID> grantedPermissionIds = new LinkedHashSet<>();
        Set<UUID> policyGroupIds = new LinkedHashSet<>();
        if (!roleIds.isEmpty()) {
            rolePolicyGroupRepository.findByRoleIdInAndIsActiveTrue(roleIds)
                .forEach(rpg -> policyGroupIds.add(rpg.getPolicyGroupId()));
        }
        profilePolicyGroupRepository.findByProfileIdAndIsActiveTrue(profileId).stream()
            .filter(ppg -> notExpired(ppg.getExpiresAt(), now))
            .forEach(ppg -> policyGroupIds.add(ppg.getPolicyGroupId()));

        List<PolicyGroup> groups = policyGroupIds.isEmpty() ? List.of() : policyGroupRepository.findAllById(policyGroupIds).stream()
            .filter(group -> Boolean.TRUE.equals(group.getIsActive()) && appId.equals(group.getAppId()))
            .toList();
        Set<String> policyGroupCodes = groups.stream().map(PolicyGroup::getCode).collect(Collectors.toCollection(LinkedHashSet::new));
        if (!groups.isEmpty()) {
            policyGroupPermissionRepository.findByPolicyGroupIdInAndIsActiveTrue(groups.stream().map(PolicyGroup::getId).toList())
                .forEach(pgp -> grantedPermissionIds.add(pgp.getPermissionId()));
        }

        Set<UUID> deniedPermissionIds = new HashSet<>();
        for (ProfilePermission profilePermission : profilePermissionRepository.findByProfileIdAndIsActiveTrue(profileId)) {
            if (profilePermission.getEffect() == PermissionEffectEnum.DENY) {
                deniedPermissionIds.add(profilePermission.getPermissionId());
            } else {
                grantedPermissionIds.add(profilePermission.getPermissionId());
            }
        }
        grantedPermissionIds.removeAll(deniedPermissionIds);
        grantedPermissionIds.remove(null);

        Set<UUID> appLinkedPermissionIds = applicationPermissionRepository.findByAppIdAndIsActiveTrue(appId).stream()
            .map(ApplicationPermission::getPermissionId)
            .collect(Collectors.toSet());

        Set<String> permissionCodes = grantedPermissionIds.isEmpty() ? new LinkedHashSet<>() : permissionRepository.findAllById(grantedPermissionIds).stream()
            .filter(p -> Boolean.TRUE.equals(p.getIsActive()) && p.getCode() != null)
            .filter(p -> appLinkedPermissionIds.contains(p.getId()) || (appCode != null && appCode.equals(p.getAppCode())))
            .map(Permission::getCode)
            .sorted()
            .collect(Collectors.toCollection(LinkedHashSet::new));

        List<ResourceScopeDto> resourceScopes = profileResourceScopeRepository.findByProfileIdAndIsActiveTrue(profileId).stream()
            .map(scope -> ResourceScopeDto.builder()
                .resourceType(scope.getResourceType())
                .resourceId(scope.getResourceId())
                .organizationId(scope.getOrganizationId())
                .build())
            .toList();

        // Access gate: an organisation profile works while its membership is ACTIVE and either the organisation is
        // APPROVED or its subscription grants access (trial, active, or legacy). A new trial organisation therefore
        // gets its roles and modules at once instead of waiting for platform approval.
        boolean gated = profile.getTenancy() == ProfileTenancyEnum.ORGANIZATION
            && profile.getOrganizationId() != null
            && !roleCodes.contains("SUPER_ADMIN")
            && !onboarding.hasAccess(profile.getUserId(), profile.getOrganizationId())
            && !entitlements.resolve(profile.getOrganizationId(), appId).canAccess();
        if (gated) {
            roleCodes = new LinkedHashSet<>();
            policyGroupCodes = new LinkedHashSet<>();
            permissionCodes = new LinkedHashSet<>(ONBOARDING_SELF_SERVICE_PERMISSIONS);
        }

        return EffectiveAuthorization.builder()
            .profileId(profileId)
            .appId(appId)
            .appCode(appCode)
            .authzVersion(AuthzVersionChecker.format(app.map(App::getAuthzVersion).orElse(null), profile.getAuthzVersion()))
            .organizationId(profile.getOrganizationId())
            .roleCodes(roleCodes)
            .permissionCodes(permissionCodes)
            .policyGroupCodes(policyGroupCodes)
            .resourceScopes(resourceScopes)
            .build();
    }

    @Override
    @Transactional(readOnly = true)
    public EffectiveAuthorization resolveForCurrentProfile(CoreContext context) {
        UUID profileId = context.getProfileId();
        if (profileId == null) {
            throw new CoreException("UNAUTHORIZED", "Profile context required");
        }
        return resolveForProfile(profileId, context);
    }

    private static boolean notExpired(Instant expiresAt, Instant now) {
        return expiresAt == null || expiresAt.isAfter(now);
    }
}
