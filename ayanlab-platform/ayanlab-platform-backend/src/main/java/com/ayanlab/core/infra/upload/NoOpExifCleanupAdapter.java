package com.ayanlab.core.infra.upload;

import com.ayanlab.core.upload.ExifCleanupPort;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * EXIF cleanup adapter used when exif-strip-enabled is false. It does nothing, and only logs at debug
 * level that the object was skipped.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class NoOpExifCleanupAdapter implements ExifCleanupPort {

    private static final Logger log = LoggerFactory.getLogger(NoOpExifCleanupAdapter.class);

    @Override
    public void stripMetadata(String objectKey) {
        log.debug("EXIF cleanup disabled — skip object={}", objectKey);
    }
}
