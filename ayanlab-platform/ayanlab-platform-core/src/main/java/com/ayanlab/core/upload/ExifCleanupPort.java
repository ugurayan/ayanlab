package com.ayanlab.core.upload;

/**
 * Post-upload media hygiene (HRM TODO P0-03 / FR-ATT-007).
 * Strip EXIF / GPS and other sensitive metadata after client PUT to presigned URL.
 */
public interface ExifCleanupPort {

    /**
     * Best-effort strip. Implementations must be idempotent and must not fail the upload UX
     * if the object is missing or not an image (log and return).
     */
    void stripMetadata(String objectKey);
}
