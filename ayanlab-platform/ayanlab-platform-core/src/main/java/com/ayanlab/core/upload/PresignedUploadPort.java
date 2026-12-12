package com.ayanlab.core.upload;

import java.time.Duration;
import java.util.Map;

/**
 * GCP / S3-compatible presigned upload (HRM TODO P0-03).
 */
public interface PresignedUploadPort {

    PresignResult createUploadUrl(
            String objectKey,
            String contentType,
            Duration ttl,
            Map<String, String> metadata
    );

    record PresignResult(String uploadUrl, String objectKey, Duration ttl) {}
}
