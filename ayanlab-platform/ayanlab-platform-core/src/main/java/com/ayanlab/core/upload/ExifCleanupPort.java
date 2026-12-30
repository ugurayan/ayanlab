package com.ayanlab.core.upload;

/**
 * Port that removes privacy-sensitive metadata (EXIF, GPS location, camera details) from an
 * uploaded file after the client has uploaded it to storage.
 *
 * Why: photos taken on phones carry location data that must not be shared by accident.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public interface ExifCleanupPort {

    /**
     * Best-effort strip. Implementations must be idempotent and must not fail the upload UX
     * if the object is missing or not an image (log and return).
     */
    void stripMetadata(String objectKey);
}
