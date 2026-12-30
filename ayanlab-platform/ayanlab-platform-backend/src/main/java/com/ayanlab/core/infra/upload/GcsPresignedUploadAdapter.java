package com.ayanlab.core.infra.upload;

import com.ayanlab.core.config.GcpStorageProperties;
import com.ayanlab.core.infra.gcp.GcpServiceAccount;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.upload.PresignedUploadPort;
import com.google.auth.oauth2.ServiceAccountCredentials;
import com.google.cloud.storage.BlobId;
import com.google.cloud.storage.BlobInfo;
import com.google.cloud.storage.HttpMethod;
import com.google.cloud.storage.Storage;
import com.google.cloud.storage.StorageOptions;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.StringUtils;

import java.net.URL;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * Creates signed URLs that let a client upload a file straight to Google Cloud Storage with an HTTP PUT.
 *
 * How: it builds a blob (bucket and object key, with content type and metadata), then signs a V4 PUT URL with
 * the service-account credentials. The URL lasts for the requested time, or the configured default (30 minutes)
 * when none is given. If a content type is set, it is part of the signature, so the client must send the same
 * type.
 * Why: the bytes never pass through the platform's servers.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class GcsPresignedUploadAdapter implements PresignedUploadPort {

    private static final Logger log = LoggerFactory.getLogger(GcsPresignedUploadAdapter.class);

    private final GcpStorageProperties props;

    public GcsPresignedUploadAdapter(GcpStorageProperties props) {
        this.props = props;
    }

    /**
     * Returns a signed PUT URL for the object key, with the effective lifetime. Throws VALIDATION_ERROR for an
     * empty key or a missing bucket, and GCS_PRESIGN_FAILED when Google refuses to sign.
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @Override
    public PresignResult createUploadUrl(
            String objectKey,
            String contentType,
            Duration ttl,
            Map<String, String> metadata
    ) {
        if (!StringUtils.hasText(objectKey)) {
            throw new CoreException("VALIDATION_ERROR", "objectKey is required");
        }
        String bucket = requiredBucket();
        Duration effectiveTtl = ttl == null || ttl.isZero() || ttl.isNegative()
                ? Duration.ofMinutes(Math.max(1, props.getSignedUrlDurationMinutes()))
                : ttl;

        try {
            Storage storage = storageClient();
            BlobInfo.Builder builder = BlobInfo.newBuilder(BlobId.of(bucket, objectKey));
            if (StringUtils.hasText(contentType)) {
                builder.setContentType(contentType);
            }
            if (metadata != null && !metadata.isEmpty()) {
                builder.setMetadata(metadata);
            }
            BlobInfo blobInfo = builder.build();

            long minutes = Math.max(1, effectiveTtl.toMinutes());
            List<Storage.SignUrlOption> options = new ArrayList<>();
            options.add(Storage.SignUrlOption.httpMethod(HttpMethod.PUT));
            options.add(Storage.SignUrlOption.withV4Signature());
            options.add(Storage.SignUrlOption.signWith(credentials()));
            if (StringUtils.hasText(contentType)) {
                options.add(Storage.SignUrlOption.withExtHeaders(Map.of("Content-Type", contentType)));
            }

            URL url = storage.signUrl(
                    blobInfo,
                    minutes,
                    TimeUnit.MINUTES,
                    options.toArray(Storage.SignUrlOption[]::new)
            );
            log.debug("GCS presign PUT object={} ttlMin={}", objectKey, minutes);
            return new PresignResult(url.toString(), objectKey, Duration.ofMinutes(minutes));
        } catch (CoreException e) {
            throw e;
        } catch (Exception e) {
            throw new CoreException("GCS_PRESIGN_FAILED", "Failed to create upload URL: " + e.getMessage());
        }
    }

    private String requiredBucket() {
        if (!StringUtils.hasText(props.getBucketName())) {
            throw new CoreException("VALIDATION_ERROR", "ayanlabs.storage.gcp.bucket-name must be configured");
        }
        return props.getBucketName();
    }

    private Storage storageClient() {
        try {
            return StorageOptions.newBuilder()
                    .setProjectId(GcpServiceAccount.projectId(props.getProjectId(), props.getCredentialsResource()))
                    .setCredentials(credentials())
                    .build()
                    .getService();
        } catch (Exception e) {
            throw new CoreException("GCP_CLIENT_ERROR", "Failed to create GCS client: " + e.getMessage());
        }
    }

    private ServiceAccountCredentials credentials() {
        return GcpServiceAccount.credentials(props.getCredentialsResource());
    }
}
