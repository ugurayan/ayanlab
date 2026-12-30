package com.ayanlab.core.annotation;

import java.lang.annotation.*;

/**
 * Declares which application roles may call a controller method or class.
 *
 * What: a marker annotation holding the allowed role names, e.g. {"ADMIN", "MANAGER"}.
 * Why: role checks should be declared next to the endpoint, not hand-coded in each
 * service, so they are easy to review and cannot be forgotten.
 * How: RequireAppRoleAspect (Spring AOP) intercepts annotated methods, compares the
 * roles in the caller's security context with value(), and throws ForbiddenException
 * when none match.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
public @interface RequireAppRole {
    String[] value();
}
