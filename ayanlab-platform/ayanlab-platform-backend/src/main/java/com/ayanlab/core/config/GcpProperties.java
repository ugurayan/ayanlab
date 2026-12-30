package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * Google Cloud project settings (prefix gcp): project id and the path of the service-account
 * credentials file. Used by the Google Cloud clients (storage, uploads).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "gcp")
public class GcpProperties {
    private String projectId = "";
    private String credentialsPath = "";
}
