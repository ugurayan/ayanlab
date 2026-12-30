package com.ayanlab.core.authz.catalog;

import com.ayanlab.core.util.PermissionCodes;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonInclude;

import java.util.*;

/**
 * An app's authorization definition: organisations, resources (with actions), policy
 * groups, roles and seed users (schema version 2).
 *
 * What: the JSON file each product ships to describe what can be granted and to whom.
 * Why: the platform imports this catalog so that permissions and roles are data-driven and
 * shared, rather than hand-maintained in the platform database.
 * How: permission codes are built as appCode:resource:action. Policy groups may use wildcard
 * patterns, which the platform expands on import. Several catalog files can be merged into
 * one (merge()) and checked (validate()) before publishing.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-12-12
 */
@JsonIgnoreProperties(ignoreUnknown = true)
@JsonInclude(JsonInclude.Include.NON_NULL)
public record AppAuthorizationCatalog(
    Integer schemaVersion,
    String appCode,
    List<OrganizationSpec> organizations,
    List<ResourceSpec> resources,
    List<PolicyGroupSpec> policyGroups,
    List<RoleSpec> roles,
    List<UserSpec> users
) {

    public static final int SCHEMA_VERSION = 2;

    /** {@code id} optional fixed Organization.id; falls back to the stable id derived from code. */
    @JsonIgnoreProperties(ignoreUnknown = true)
    public record OrganizationSpec(String code, String name, String description, String id,
                                   /** Seed the organisation as approved: verification APPROVED, profile complete, agreements stamped. */
                                   Boolean approved,
                                   /** Optional company profile written when the seed approves the organisation. */
                                   OrganizationProfileSpec profile) {}

    /** US company profile fields for a seeded organisation (same names as the onboarding profile). */
    @JsonIgnoreProperties(ignoreUnknown = true)
    public record OrganizationProfileSpec(String legalName, String dbaName, String entityType, String ein,
                                          String stateOfFormation, String addressLine1, String addressLine2,
                                          String city, String stateCode, String postalCode, String businessPhone,
                                          String businessEmail, String websiteUrl, String industry,
                                          String ownerName, String ownerTitle, Integer ownerOwnershipPercent) {}

    @JsonIgnoreProperties(ignoreUnknown = true)
    public record ResourceSpec(String code, String module, String name, List<String> actions) {}

    @JsonIgnoreProperties(ignoreUnknown = true)
    public record PolicyGroupSpec(String code, String name, String description,
                                  List<String> permissions, List<String> excludes,
                                  /** Exact platform permissions (core:resource:action, no wildcards) for platform operators,
                                   *  e.g. core:organizations:manage for organisation and document approval screens. */
                                  List<String> platformPermissions) {}

    @JsonIgnoreProperties(ignoreUnknown = true)
    public record RoleSpec(String code, String name, String description, List<String> policyGroups) {}

    @JsonIgnoreProperties(ignoreUnknown = true)
    public record UserSpec(String email, String password, String firstName, String lastName, String mobile,
                           String birthDate, String profileSlug, String profileName, String tenancy,
                           String organizationCode, String registrationStatus,
                           List<String> roles, List<String> policyGroups,
                           List<PermissionOverrideSpec> permissionOverrides,
                           /** When true, seeded first; its profileId is used as approvedBy for other demo users. */
                           Boolean systemActor,
                           /** Optional fixed User.id (required for systemActor for stable approvedBy chains). */
                           String id,
                           /** Optional fixed UserProfile.id (approvedBy target for the app). */
                           String profileId,
                           /** Demo account: deleted and recreated on every platform start (see AuthorizationCatalogImportService). */
                           Boolean demo) {}

    @JsonIgnoreProperties(ignoreUnknown = true)
    public record PermissionOverrideSpec(String code, String effect) {}

    public List<OrganizationSpec> organizationsOrEmpty() { return organizations != null ? organizations : List.of(); }
    public List<ResourceSpec> resourcesOrEmpty() { return resources != null ? resources : List.of(); }
    public List<PolicyGroupSpec> policyGroupsOrEmpty() { return policyGroups != null ? policyGroups : List.of(); }
    public List<RoleSpec> rolesOrEmpty() { return roles != null ? roles : List.of(); }
    public List<UserSpec> usersOrEmpty() { return users != null ? users : List.of(); }

    /**
     * Combines another fragment for the same app. Lists are concatenated, and two fragments for
     * different apps are rejected.
     *
     * @createdDate 2026-11-18
     * @updateDate 2026-12-12
     */
    public AppAuthorizationCatalog merge(AppAuthorizationCatalog other) {
        if (other == null) {
            return this;
        }
        String mergedApp = appCode != null ? appCode : other.appCode;
        if (appCode != null && other.appCode != null && !appCode.equals(other.appCode)) {
            throw new IllegalArgumentException("Cannot merge catalogs of different apps: " + appCode + " / " + other.appCode);
        }
        return new AppAuthorizationCatalog(
            SCHEMA_VERSION,
            mergedApp,
            concat(organizations, other.organizations),
            concat(resources, other.resources),
            concat(policyGroups, other.policyGroups),
            concat(roles, other.roles),
            concat(users, other.users)
        );
    }

    /**
     * Structural check that returns a list of human-readable problems (empty when valid).
     *
     * Checks: schema version, appCode present, every permission is valid for the app, policy group
     * codes unique and their patterns belong to this app, roles reference known policy groups,
     * users reference known roles, groups and organisations, and overrides use GRANT or DENY and
     * declared permissions. A catalog with errors is never published.
     *
     * @createdDate 2026-11-18
     * @updateDate 2026-12-12
     */
    public List<String> validate() {
        List<String> errors = new ArrayList<>();
        if (schemaVersion != null && schemaVersion != SCHEMA_VERSION) {
            errors.add("Unsupported schemaVersion " + schemaVersion);
        }
        if (appCode == null || appCode.isBlank()) {
            errors.add("appCode is required");
            return errors;
        }
        Set<String> declared = new HashSet<>();
        for (ResourceSpec resource : resourcesOrEmpty()) {
            for (String action : resource.actions() != null ? resource.actions() : List.<String>of()) {
                String code = PermissionCodes.of(appCode, resource.code(), action);
                if (!PermissionCodes.isValid(code)) {
                    errors.add("Invalid permission " + code);
                }
                declared.add(code);
            }
        }
        Set<String> groupCodes = new HashSet<>();
        for (PolicyGroupSpec group : policyGroupsOrEmpty()) {
            if (group.code() == null || !groupCodes.add(group.code())) {
                errors.add("Missing or duplicate policy group code: " + group.code());
            }
            for (String pattern : concat(group.permissions(), group.excludes())) {
                if (!PermissionCodes.isValidGrant(pattern) || !pattern.startsWith(appCode + ":")) {
                    errors.add("Policy group " + group.code() + " has invalid pattern " + pattern);
                }
            }
            for (String code : group.platformPermissions() != null ? group.platformPermissions() : List.<String>of()) {
                if (code == null || !code.startsWith("core:") || !PermissionCodes.isValid(code)) {
                    errors.add("Policy group " + group.code() + " has invalid platform permission " + code);
                }
            }
        }
        Set<String> roleCodes = new HashSet<>();
        for (RoleSpec role : rolesOrEmpty()) {
            if (role.code() == null || !roleCodes.add(role.code())) {
                errors.add("Missing or duplicate role code: " + role.code());
            }
            for (String group : role.policyGroups() != null ? role.policyGroups() : List.<String>of()) {
                if (!groupCodes.contains(group)) {
                    errors.add("Role " + role.code() + " references unknown policy group " + group);
                }
            }
        }
        Set<String> orgCodes = new HashSet<>();
        organizationsOrEmpty().forEach(o -> orgCodes.add(o.code()));
        for (UserSpec user : usersOrEmpty()) {
            if (user.email() == null || user.email().isBlank()) {
                errors.add("User without email");
                continue;
            }
            for (String role : user.roles() != null ? user.roles() : List.<String>of()) {
                if (!roleCodes.contains(role)) {
                    errors.add("User " + user.email() + " references unknown role " + role);
                }
            }
            for (String group : user.policyGroups() != null ? user.policyGroups() : List.<String>of()) {
                if (!groupCodes.contains(group)) {
                    errors.add("User " + user.email() + " references unknown policy group " + group);
                }
            }
            for (PermissionOverrideSpec override : user.permissionOverrides() != null ? user.permissionOverrides() : List.<PermissionOverrideSpec>of()) {
                if (!declared.contains(override.code())) {
                    errors.add("User " + user.email() + " overrides undeclared permission " + override.code());
                }
                if (!"GRANT".equals(override.effect()) && !"DENY".equals(override.effect())) {
                    errors.add("User " + user.email() + " has invalid effect " + override.effect());
                }
            }
            if (user.organizationCode() != null && !orgCodes.contains(user.organizationCode())) {
                errors.add("User " + user.email() + " references unknown organization " + user.organizationCode());
            }
        }
        return errors;
    }

    private static <T> List<T> concat(List<T> a, List<T> b) {
        List<T> out = new ArrayList<>();
        if (a != null) out.addAll(a);
        if (b != null) out.addAll(b);
        return out;
    }
}
