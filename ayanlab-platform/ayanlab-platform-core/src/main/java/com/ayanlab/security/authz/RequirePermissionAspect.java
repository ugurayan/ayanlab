package com.ayanlab.security.authz;

import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.core.provider.AppSecurityContext;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;

import java.util.Arrays;

/**
 * Aspect that enforces @RequirePermission before the annotated method runs.
 *
 * How: the caller must hold at least one of the listed permissions (wildcards and super admins are
 * handled by AppSecurityContext.hasPermission). Otherwise ForbiddenException is thrown with the required
 * permissions in the message.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-18
 */
@Aspect
@Component
public class RequirePermissionAspect {

    @Before("@within(com.ayanlab.core.annotation.RequirePermission) || @annotation(com.ayanlab.core.annotation.RequirePermission)")
    public void checkPermission(JoinPoint jp) {
        RequirePermission requirement = AuthzAnnotations.effective(jp, RequirePermission.class);
        if (requirement == null) {
            return;
        }
        AppSecurityContext.AppContext ctx = AppSecurityContext.get();
        if (ctx == null) {
            throw new ForbiddenException("Authentication required");
        }
        boolean allowed = Arrays.stream(requirement.value()).anyMatch(ctx::hasPermission);
        if (!allowed) {
            throw new ForbiddenException("Required permission: " + Arrays.toString(requirement.value()));
        }
    }
}
