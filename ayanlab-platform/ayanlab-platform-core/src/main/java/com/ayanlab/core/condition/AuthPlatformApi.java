package com.ayanlab.core.condition;

import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Marks an identity/RBAC controller that is only registered when
 * ayanlabs.expose.auth-platform-apis=true.
 *
 * What: a conditional annotation (wraps @ConditionalOnProperty).
 * Why: the same code base runs in the platform and in product services. Only the service that
 * owns identity should expose the auth endpoints, so others skip them.
 * How: Spring evaluates the property at startup and skips annotated beans when it is false.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-12
 */
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@ConditionalOnProperty(name = "ayanlabs.expose.auth-platform-apis", havingValue = "true")
public @interface AuthPlatformApi {
}