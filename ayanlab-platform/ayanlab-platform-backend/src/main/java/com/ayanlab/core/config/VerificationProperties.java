package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * How long verification codes stay valid (prefix ayanlabs.verification): email codes and SMS codes,
 * both 30 minutes by default.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "ayanlabs.verification")
public class VerificationProperties {

    /** Email verification code TTL in minutes (default 30). */
    private int emailCodeExpirationMinutes = 30;

    /** Mobile/SMS verification code TTL in minutes (default 30). */
    private int mobileCodeExpirationMinutes = 30;
}
