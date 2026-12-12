package com.ayanlab.crm.backend.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.core.provider.AuthorizationSnapshots;

import java.util.Collection;
import java.util.Set;
import java.util.UUID;

/**
 * Tenant, acting profile and the caller's CRM permissions for one request.
 * {@link #admin()} is true for holders of {@code crm:departments:delete} (organization administrators);
 * administrators bypass record-level access rights.
 */
public record CrmScope(UUID orgId, UUID profileId, Set<String> permissions) {

    private static final String ADMIN_MARKER = "crm:departments:delete";

    public CrmScope {
        permissions = permissions == null ? Set.of() : Set.copyOf(permissions);
    }

    public static CrmScope of(CoreContext ctx) {
        if (ctx.getOrgId() == null) {
            throw new BadRequestException("Organization context is required (X-Org-Id)");
        }
        if (ctx.getProfileId() == null) {
            throw new BadRequestException("Profile context is required (X-Profile-Id)");
        }
        Object raw = AuthorizationSnapshots.currentPrincipal().get("permissions");
        Set<String> perms = raw instanceof Collection<?> c
                ? c.stream().map(String::valueOf).collect(java.util.stream.Collectors.toSet())
                : Set.of();
        return new CrmScope(ctx.getOrgId(), ctx.getProfileId(), perms);
    }

    public boolean admin() {
        return has(ADMIN_MARKER);
    }

    /** True when a granted code matches the permission exactly or through a wildcard ({@code crm:*:*}, {@code crm:x:*}). */
    public boolean has(String permission) {
        for (String grant : permissions) {
            if (grant.equals(permission)) return true;
            String[] g = grant.split(":", -1);
            String[] p = permission.split(":", -1);
            if (g.length == 3 && p.length == 3 && g[0].equals(p[0])
                    && (g[1].equals("*") || g[1].equals(p[1]))
                    && (g[2].equals("*") || g[2].equals(p[2]))) {
                return true;
            }
        }
        return false;
    }

    /** Throws 403 unless the caller holds the permission. */
    public void require(String permission) {
        if (!has(permission)) {
            throw new ForbiddenException("Missing permission: " + permission);
        }
    }
}
