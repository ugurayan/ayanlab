package com.ayanlab.core.provider;

import com.ayanlab.core.util.PermissionCodes;
import lombok.*;
import java.util.*;

/**
 * Holds the authenticated caller's identity and permissions for the current request.
 *
 * What: a thread-local AppContext (user, profile, app, org, roles, permissions, policy groups,
 * authz version, resource scopes).
 * Why: services and aspects need the caller's rights without passing them through every method.
 * How: the JWT filter fills it at the start of a request, and it must be cleared at the end
 * (clear()), so a pooled thread never carries another user's identity. Thread-local means it
 * does not cross to new threads automatically; use it on the request thread only.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
public class AppSecurityContext {

    private static final ThreadLocal<AppContext> CONTEXT = new ThreadLocal<>();

    public static final String SUPER_ADMIN_ROLE = "SUPER_ADMIN";

    /**
     * The identity and rights of one caller.
     *
     * Permission checks go through hasPermission(), which understands wildcard codes
     * (PermissionCodes.anyImplies). A super admin (role SUPER_ADMIN) passes every check.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    @Data @Builder
    public static class AppContext {
        private UUID userId;
        private UUID profileId;
        private String appKey;
        private UUID orgId;
        private Set<String> roles;
        private Set<String> permissions;
        private Set<String> policyGroups;
        private String authzVersion;
        private java.util.List<com.ayanlab.core.dto.ResourceScopeDto> resourceScopes;
        /** Subscription status for this org and app from the token (entStatus), e.g. TRIALING, ACTIVE, EXPIRED. */
        private String entitlementStatus;
        /** Verification flags from the token (ev, mv). */
        private Boolean emailVerified;
        private Boolean mobileVerified;

        /**
         * True when the roles contain SUPER_ADMIN (case-insensitive). Super admins bypass role and
         * permission checks.
         *
         * @createdDate 2026-05-14
         * @updateDate 2026-12-12
         */
        public boolean isSuperAdmin() {
            if (roles == null || roles.isEmpty()) {
                return false;
            }
            return roles.stream().anyMatch(r -> r != null && SUPER_ADMIN_ROLE.equalsIgnoreCase(r));
        }

        public boolean hasRole(String role) {
            if (isSuperAdmin()) {
                return true;
            }
            return roles != null && roles.contains(role);
        }

        /**
         * True when the caller holds the permission, directly or through a wildcard grant. Super
         * admins always return true.
         *
         * @createdDate 2026-05-14
         * @updateDate 2026-12-12
         */
        public boolean hasPermission(String perm) {
            if (isSuperAdmin()) {
                return true;
            }
            return PermissionCodes.anyImplies(permissions, perm);
        }

        public boolean hasAnyRole(String... r) { return Arrays.stream(r).anyMatch(this::hasRole); }
        public boolean hasAnyPermission(String... p) { return Arrays.stream(p).anyMatch(this::hasPermission); }
        public boolean hasPolicyGroup(String group) { return policyGroups != null && policyGroups.contains(group); }
    }

    /**
     * Stores the caller for the current thread. Called by the JWT filter at the start of a request.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public static void set(AppContext ctx) { CONTEXT.set(ctx); }
    public static AppContext get() { return CONTEXT.get(); }
    /**
     * Removes the caller from the current thread. JwtAuthenticationFilter calls it in a finally block,
     * so it runs even when the request fails.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-12-12
     */
    public static void clear() { CONTEXT.remove(); }
    public static UUID currentUserId() { return get() != null ? get().getUserId() : null; }
    public static String currentAppKey() { return get() != null ? get().getAppKey() : null; }
    public static UUID currentProfileId() { return get() != null ? get().getProfileId() : null; }

    /** True when the current request JWT carries {@link #SUPER_ADMIN_ROLE}. */
    public static boolean isSuperAdmin() {
        AppContext ctx = get();
        return ctx != null && ctx.isSuperAdmin();
    }
}
