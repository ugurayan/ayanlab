package com.ayanlab.core.util;

import com.ayanlab.core.dto.ResourceScopeDto;
import com.ayanlab.core.enums.ResourceScopeTypeEnum;

import java.util.Set;
import java.util.UUID;

import com.ayanlab.core.provider.AppSecurityContext;
/**
 * Helpers for row-level access: which resources (for example branches or projects) the current
 * caller may see.
 *
 * Rule: if the caller has no resource scopes, they have organisation-wide access. If the token
 * lists scopes, only the listed resource ids are accessible. With no security context, nothing is
 * accessible. Services use canAccess() to filter lists and to guard single records.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public final class AuthorizationScopeSupport {

    private AuthorizationScopeSupport() {}

    public static boolean hasUnrestrictedAccess() {
        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        return ctx != null && (ctx.getResourceScopes() == null || ctx.getResourceScopes().isEmpty());
    }

    public static boolean canAccess(ResourceScopeTypeEnum resourceType, UUID resourceId) {
        if (resourceType == null || resourceId == null) {
            return false;
        }
        if (hasUnrestrictedAccess()) {
            return true;
        }
        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        if (ctx == null) {
            return false;
        }
        return ctx.getResourceScopes().stream()
            .anyMatch(scope -> resourceType.equals(scope.getResourceType())
                && resourceId.equals(scope.getResourceId()));
    }

    public static Set<UUID> allowedResourceIds(ResourceScopeTypeEnum resourceType) {
        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        if (ctx == null || ctx.getResourceScopes() == null) {
            return Set.of();
        }
        return ctx.getResourceScopes().stream()
            .filter(scope -> resourceType.equals(scope.getResourceType()))
            .map(ResourceScopeDto::getResourceId)
            .collect(java.util.stream.Collectors.toUnmodifiableSet());
    }
}
