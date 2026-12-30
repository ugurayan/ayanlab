package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * Settings for Google Cloud Storage used by the uploads (prefix ayanlabs.storage.gcp): project,
 * bucket, credentials resource, and how long a signed upload or download URL stays valid
 * (signedUrlDurationMinutes, default 30).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "ayanlabs.storage.gcp")
public class GcpStorageProperties {
    private String projectId = "";
    private String bucketName = "";
    private String credentialsResource = "";
    private int signedUrlDurationMinutes = 30;
    /** Largest file accepted by presign and complete, in bytes. Default 50 MB. */
    private long maxUploadBytes = 52_428_800L;
}

