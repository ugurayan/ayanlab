package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * Twilio credentials for SMS (prefix twilio): account SID, auth token and the sender number.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "twilio")
public class TwilioProperties {
    private String accountSid = "";
    private String authToken = "";
    private String fromNumber = "";
    /** When false, SMS goes through TextBelt instead of Twilio (env TWILIO_ENABLED). */
    private boolean enabled = false;
}
