package com.ayanlab.core.service.gcp;

import java.io.InputStream;

/**
 * Uploads a file to a Google Cloud Storage bucket and returns the location of the object.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public interface IGcpStorageService {
    String uploadFile(String bucketName, String objectName, InputStream content, String contentType);
}
