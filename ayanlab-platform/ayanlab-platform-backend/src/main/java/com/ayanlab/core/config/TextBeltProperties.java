package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * TextBelt SMS settings (prefix textbelt). Used when twilio.enabled is false.
 * The key "textbelt" is the free tier (one message per day, US numbers only).
 *
 * @createdDate 2026-12-31
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "textbelt")
public class TextBeltProperties {
    private String apiKey = "textbelt";
    private String baseUrl = "https://textbelt.com";
}
