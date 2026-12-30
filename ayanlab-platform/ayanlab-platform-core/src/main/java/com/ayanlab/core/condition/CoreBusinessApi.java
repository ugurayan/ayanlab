package com.ayanlab.core.condition;

import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Marks profile-scoped business REST controllers. Enabled by default, and can be turned off
 * with ayanlabs.expose.core-business-apis=false, for example in a deployment that only needs
 * identity. Paths are served under /core/api.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@ConditionalOnProperty(name = "ayanlabs.expose.core-business-apis", havingValue = "true", matchIfMissing = true)
public @interface CoreBusinessApi {
}