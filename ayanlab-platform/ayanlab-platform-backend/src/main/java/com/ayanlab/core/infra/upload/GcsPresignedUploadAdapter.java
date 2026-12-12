package com.ayanlab.core.infra.upload;

import com.ayanlab.core.config.GcpStorageProperties;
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
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.util.StringUtils;

import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * GCS V4 signed PUT URLs (HRM TODO P0-03). Clients upload directly to the object key.
 */
public class GcsPresignedUploadAdapter implements PresignedUploadPort {

    private static final Logger log = LoggerFactory.getLogger(GcsPresignedUploadAdapter.class);

    private final GcpStorageProperties props;

    public GcsPresignedUploadAdapter(GcpStorageProperties props) {
        this.props = props;
    }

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
                    .setProjectId(props.getProjectId())
                    .setCredentials(credentials())
                    .build()
                    .getService();
        } catch (Exception e) {
            throw new CoreException("GCP_CLIENT_ERROR", "Failed to create GCS client: " + e.getMessage());
        }
    }

    private ServiceAccountCredentials credentials() {
        try {
            Resource resource = resolveCredentialsResource();
            try (InputStream in = resource.getInputStream()) {
                return ServiceAccountCredentials.fromStream(in);
            }
        } catch (IOException e) {
            throw new CoreException("GCP_AUTH_ERROR", "Failed to load GCS credentials: " + e.getMessage());
        }
    }

    private Resource resolveCredentialsResource() {
        String location = props.getCredentialsResource();
        if (!StringUtils.hasText(location)) {
            String envPath = System.getenv("GOOGLE_APPLICATION_CREDENTIALS");
            if (StringUtils.hasText(envPath)) {
                return new FileSystemResource(envPath);
            }
            throw new CoreException(
                    "GCP_CONFIG_MISSING",
                    "Set ayanlabs.storage.gcp.credentials-resource or GOOGLE_APPLICATION_CREDENTIALS");
        }
        if (location.startsWith("classpath:")) {
            return new ClassPathResource(location.substring("classpath:".length()));
        }
        return new FileSystemResource(location);
    }
}
