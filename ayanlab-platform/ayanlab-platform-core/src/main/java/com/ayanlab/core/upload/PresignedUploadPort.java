package com.ayanlab.core.upload;

import java.time.Duration;
import java.util.Map;

/**
 * Port for direct browser or mobile uploads to cloud storage (GCS or S3-compatible).
 *
 * What: createUploadUrl() returns a short-lived signed URL, so the client uploads the file
 * straight to storage and the backend never handles the bytes.
 * Why: large files would otherwise pass through our servers, which is slower and costs more.
 * How: the caller picks an object key, content type, TTL and metadata; the adapter signs the URL.
 * After the upload, ExifCleanupPort can clean the file.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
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
