package com.ayanlab.core.service.gcp;

import com.ayanlab.core.config.GcpProperties;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.io.InputStream;

/**
 * Helper that builds a gs:// location for a bucket and object.
 *
 * IMPORTANT: this does NOT upload anything. It only formats a string (gs://bucket/object?project=...). The
 * real Cloud Storage integration is CloudFileService and the presigned upload adapter. Check this before
 * relying on uploadFile() to store data.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Service
@RequiredArgsConstructor
public class GoogleCloudStorageService implements IGcpStorageService {

    private final GcpProperties gcpProperties;

    /**
     * Returns a gs:// location string for the bucket and object. The content and content type are ignored,
     * and no data is sent to Google Cloud. See the class note.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-11-18
     */
    @Override
    public String uploadFile(String bucketName, String objectName, InputStream content, String contentType) {
        // Lightweight helper; CloudFileService remains the primary GCS integration.
        String project = gcpProperties.getProjectId() == null || gcpProperties.getProjectId().isBlank()
                ? "<project>"
                : gcpProperties.getProjectId();
        return String.format("gs://%s/%s?project=%s",
                bucketName == null ? "<bucket>" : bucketName,
                objectName == null ? "<object>" : objectName,
                project);
    }
}
