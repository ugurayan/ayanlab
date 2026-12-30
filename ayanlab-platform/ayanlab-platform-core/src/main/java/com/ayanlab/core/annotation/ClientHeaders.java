package com.ayanlab.core.annotation;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Parameter annotation that binds the standard AyanLab client headers
 * (X-App-Id, device, tokens...) into a ClientHeadersPayload argument.
 *
 * What: marks a controller parameter that should receive the client headers.
 * Why: every product API needs the same header parsing and validation; this keeps
 * controllers free of raw HttpServletRequest header lookups.
 * How: ClientHeadersArgumentResolver (registered in WebMvcConfig) reads this
 * annotation at request time and builds the payload. requireTokens = false is for
 * sign-in and public catalog endpoints where no access token exists yet.
 * requireAppId = false makes X-App-Id optional (for example before login).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Target(ElementType.PARAMETER)
@Retention(RetentionPolicy.RUNTIME)
public @interface ClientHeaders {

    /**
     * When false, the access and refresh token headers may be missing, so the caller is treated as
     * anonymous (sign-in, registration, password reset).
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-11-25
     */
    boolean requireTokens() default true;

    /**
     * When false, X-App-Id may be missing (public catalog, pre-login calls).
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-11-25
     */
    boolean requireAppId() default true;
}
