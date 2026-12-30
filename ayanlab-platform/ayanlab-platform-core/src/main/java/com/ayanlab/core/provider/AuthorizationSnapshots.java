package com.ayanlab.core.provider;

import java.util.*;

/**
 * Builds a plain map of the current caller's identity and rights, for the authorization
 * endpoints.
 *
 * Why: the frontend and other services need a readable view of "what can this user do" in one
 * call. The map contains only safe data (no tokens) and is unmodifiable.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public final class AuthorizationSnapshots {

    private AuthorizationSnapshots() {}

    public static Map<String, Object> currentPrincipal() {
        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        if (ctx == null) {
            return Map.of("authenticated", false);
        }
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("authenticated", true);
        m.put("userId", ctx.getUserId());
        m.put("profileId", ctx.getProfileId());
        m.put("appKey", ctx.getAppKey());
        m.put("organizationId", ctx.getOrgId());
        m.put("roles", ctx.getRoles() != null ? new ArrayList<>(ctx.getRoles()) : List.of());
        m.put("permissions", ctx.getPermissions() != null ? new ArrayList<>(ctx.getPermissions()) : List.of());
        m.put("policyGroups", ctx.getPolicyGroups() != null ? new ArrayList<>(ctx.getPolicyGroups()) : List.of());
        m.put("resourceScopes", ctx.getResourceScopes() != null ? new ArrayList<>(ctx.getResourceScopes()) : List.of());
        return Collections.unmodifiableMap(m);
    }
}
