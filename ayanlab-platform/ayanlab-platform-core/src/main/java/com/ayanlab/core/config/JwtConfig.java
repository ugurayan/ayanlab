package com.ayanlab.core.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/**
 * Lifetimes and signing secret for the platform's JWT tokens (prefix ayanlabs.jwt).
 *
 * Fields: secret (HMAC key material), access-token expiry for web and mobile, and refresh-token
 * expiry, all in seconds. Defaults are web 1 day, mobile 15 days, refresh 60 days.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Data
@Configuration
@ConfigurationProperties(prefix = "ayanlabs.jwt")
public class JwtConfig {
    private String secret;
    private long accessTokenExpiryForWeb;           //  default: 1 day ( in seconds)
    private long accessTokenExpiryForMobile;        // default: 15 days ( in seconds)
    private long refreshTokenExpiry;                        // default: 60 days ( in seconds)
}
