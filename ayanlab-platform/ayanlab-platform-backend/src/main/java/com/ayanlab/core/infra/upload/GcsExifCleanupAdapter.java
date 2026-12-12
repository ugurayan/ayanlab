package com.ayanlab.core.infra.upload;

import com.ayanlab.core.config.GcpStorageProperties;
import com.ayanlab.core.upload.ExifCleanupPort;
import com.google.auth.oauth2.ServiceAccountCredentials;
import com.google.cloud.storage.Blob;
import com.google.cloud.storage.BlobId;
import com.google.cloud.storage.BlobInfo;
import com.google.cloud.storage.Storage;
import com.google.cloud.storage.StorageOptions;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.util.StringUtils;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;

/**
 * Re-encodes JPEG/PNG via ImageIO (drops EXIF/GPS). Non-images are left untouched.
 */
public class GcsExifCleanupAdapter implements ExifCleanupPort {

    private static final Logger log = LoggerFactory.getLogger(GcsExifCleanupAdapter.class);

    private final GcpStorageProperties props;
    private final boolean enabled;

    public GcsExifCleanupAdapter(GcpStorageProperties props, boolean enabled) {
        this.props = props;
        this.enabled = enabled;
    }

    @Override
    public void stripMetadata(String objectKey) {
        if (!enabled || !StringUtils.hasText(objectKey)) {
            return;
        }
        if (!StringUtils.hasText(props.getBucketName())) {
            log.debug("EXIF strip skipped — bucket not configured");
            return;
        }
        try {
            Storage storage = storageClient();
            Blob blob = storage.get(BlobId.of(props.getBucketName(), objectKey));
            if (blob == null || !blob.exists()) {
                log.warn("EXIF strip skipped — object missing key={}", objectKey);
                return;
            }
            String contentType = blob.getContentType() == null ? "" : blob.getContentType().toLowerCase();
            String format = formatFor(contentType, objectKey);
            if (format == null) {
                log.debug("EXIF strip skipped — not an image key={}", objectKey);
                return;
            }
            byte[] raw = blob.getContent();
            BufferedImage image = ImageIO.read(new ByteArrayInputStream(raw));
            if (image == null) {
                log.warn("EXIF strip skipped — unreadable image key={}", objectKey);
                return;
            }
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            if (!ImageIO.write(image, format, out)) {
                log.warn("EXIF strip skipped — ImageIO write failed key={} format={}", objectKey, format);
                return;
            }
            BlobInfo info = BlobInfo.newBuilder(blob.getBlobId())
                    .setContentType(contentType.isBlank() ? "image/" + format : contentType)
                    .build();
            storage.create(info, out.toByteArray());
            log.info("EXIF stripped object={} format={} bytesIn={} bytesOut={}",
                    objectKey, format, raw.length, out.size());
        } catch (Exception e) {
            log.warn("EXIF strip failed key={}: {}", objectKey, e.getMessage());
        }
    }

    private static String formatFor(String contentType, String objectKey) {
        if (contentType.contains("jpeg") || contentType.contains("jpg") || objectKey.toLowerCase().endsWith(".jpg")
                || objectKey.toLowerCase().endsWith(".jpeg")) {
            return "jpg";
        }
        if (contentType.contains("png") || objectKey.toLowerCase().endsWith(".png")) {
            return "png";
        }
        return null;
    }

    private Storage storageClient() throws Exception {
        return StorageOptions.newBuilder()
                .setProjectId(props.getProjectId())
                .setCredentials(credentials())
                .build()
                .getService();
    }

    private ServiceAccountCredentials credentials() throws Exception {
        Resource resource = resolveCredentialsResource();
        try (InputStream in = resource.getInputStream()) {
            return ServiceAccountCredentials.fromStream(in);
        }
    }

    private Resource resolveCredentialsResource() {
        String location = props.getCredentialsResource();
        if (!StringUtils.hasText(location)) {
            String envPath = System.getenv("GOOGLE_APPLICATION_CREDENTIALS");
            if (StringUtils.hasText(envPath)) {
                return new FileSystemResource(envPath);
            }
            throw new IllegalStateException("GCS credentials missing for EXIF strip");
        }
        if (location.startsWith("classpath:")) {
            return new ClassPathResource(location.substring("classpath:".length()));
        }
        return new FileSystemResource(location);
    }
}
