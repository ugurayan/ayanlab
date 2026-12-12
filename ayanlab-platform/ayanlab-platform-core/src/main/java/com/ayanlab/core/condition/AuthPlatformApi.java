package com.ayanlab.core.condition;

import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * RBAC / identity platform REST — exposed when {@code ayanlabs.expose.auth-platform-apis=true}.
 * Paths use {@link com.ayanlab.core.constant.ApiPathPrefixes#CORE} ({@code /core/api/**};
 * {@code AUTH} is an alias of {@code CORE}).
 */
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@ConditionalOnProperty(name = "ayanlabs.expose.auth-platform-apis", havingValue = "true")
public @interface AuthPlatformApi {
}