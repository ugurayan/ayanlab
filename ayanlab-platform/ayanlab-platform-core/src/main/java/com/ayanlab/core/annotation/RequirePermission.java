package com.ayanlab.core.annotation;

import java.lang.annotation.*;

/**
 * Declares the permission codes a caller must hold to run a method or class.
 *
 * What: marker annotation listing permission codes (for example "crm.contact.read").
 * Why: fine-grained checks belong beside the endpoint, and the permission list can be
 * published to the authorization catalog for UIs and audits.
 * How: RequirePermissionAspect checks the caller's effective permissions (loaded from
 * the authorization snapshot) against value(). The check fails with ForbiddenException.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
public @interface RequirePermission {
    String[] value();
}
