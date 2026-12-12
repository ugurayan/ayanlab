package com.ayanlab.core.infra.upload;

import com.ayanlab.core.upload.ExifCleanupPort;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class NoOpExifCleanupAdapter implements ExifCleanupPort {

    private static final Logger log = LoggerFactory.getLogger(NoOpExifCleanupAdapter.class);

    @Override
    public void stripMetadata(String objectKey) {
        log.debug("EXIF cleanup disabled — skip object={}", objectKey);
    }
}
