package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * SMTP settings for sending email (prefix ayanlabs.mail): host, port (default 587), username and
 * password. The mail sender reads these when it connects.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "ayanlabs.mail")
public class MailClientProperties {
    private String host = "";
    private int port = 587;
    private String username = "";
    private String password = "";
}
