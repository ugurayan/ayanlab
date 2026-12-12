package com.ayanlab.core.provider;

import com.ayanlab.core.util.PermissionCodes;
import lombok.*;
import java.util.*;

public class AppSecurityContext {

    private static final ThreadLocal<AppContext> CONTEXT = new ThreadLocal<>();

    public static final String SUPER_ADMIN_ROLE = "SUPER_ADMIN";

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

        /** Platform Core god mode — JWT role {@code SUPER_ADMIN}. */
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

    public static void set(AppContext ctx) { CONTEXT.set(ctx); }
    public static AppContext get() { return CONTEXT.get(); }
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
