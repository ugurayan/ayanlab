package com.ayanlab.core.service.impl;

import com.ayanlab.core.config.GcpStorageProperties;
import com.ayanlab.core.infra.gcp.GcpServiceAccount;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.cloudfile.CloudFileBatchItem;
import com.ayanlab.core.dto.cloudfile.CloudFileEntityFiles;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignRequest;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignResult;
import com.ayanlab.core.dto.cloudfile.CloudFileStorageUsage;
import com.ayanlab.core.dto.cloudfile.CloudFileUpdateRequest;
import com.ayanlab.core.dto.cloudfile.CloudFileView;
import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.enums.DocumentTypeEnum;
import com.ayanlab.core.enums.EncryptionTypeEnum;
import com.ayanlab.core.enums.FileStatusEnum;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.CloudFileRepository;
import com.ayanlab.core.service.ICloudFileService;
import com.ayanlab.core.upload.ExifCleanupPort;
import com.ayanlab.core.upload.PresignedUploadPort;
import com.google.auth.oauth2.ServiceAccountCredentials;
import com.google.cloud.storage.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.net.URL;
import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Business logic for stored files.
 *
 * What: every file gets a CloudFile row. The object path is {appId}/{entityType}/{entityId}/{cloudFileId}.{ext}.
 * How upload works: presign creates the row (PENDING) and returns a signed PUT URL. The client uploads the bytes
 * straight to Google Cloud Storage. complete checks the object (size limit, EXIF strip, checksum) and marks the
 * row UPLOADED. Only uploaded files can be downloaded, approved or counted in storage usage.
 * How download works: a read URL is signed on request, valid for ayanlabs.storage.gcp.signed-url-duration-minutes.
 * The file must be UPLOADED, downloadable, and approved when approvalNeeded is set. URLs are never stored.
 * Delete is soft: the row is marked DELETED and the object is removed from the bucket.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-20
 */
@Service
@RequiredArgsConstructor
public class CloudFileService implements ICloudFileService {

    private static final Pattern ENTITY_TYPE = Pattern.compile("^[a-z][a-z0-9_]{1,49}$");
    private static final Pattern EXTENSION = Pattern.compile("^[a-z0-9]{1,10}$");
    private static final int MAX_USAGE_ENTITY_IDS = 500;
    private static final int MAX_BATCH_SIZE = 200;

    private final CloudFileRepository repository;
    private final GcpStorageProperties props;
    private final PresignedUploadPort presignedUploadPort;
    private final ExifCleanupPort exifCleanupPort;

    @Override
    @Transactional
    public CloudFilePresignResult presign(CloudFilePresignRequest request, CoreContext context) {
        UUID appId = requireAppId(context);
        if (request == null) {
            throw new CoreException("VALIDATION_ERROR", "Request body is required");
        }
        String originalFileName = requireText(request.originalFileName(), "originalFileName");
        String contentType = requireText(request.contentType(), "contentType");
        String entityType = normalizeEntityType(request.entityType());
        UUID entityId = Objects.requireNonNull(requireEntityId(request.entityId()));
        long maxBytes = props.getMaxUploadBytes();
        if (request.sizeBytes() != null && (request.sizeBytes() <= 0 || request.sizeBytes() > maxBytes)) {
            throw new CoreException("VALIDATION_ERROR", "sizeBytes must be between 1 and " + maxBytes);
        }
        String bucket = requiredBucketName();

        UUID cloudFileId = UUID.randomUUID();
        String ext = extractExtension(originalFileName);
        String folder = appId + "/" + entityType + "/" + entityId + "/";
        String objectKey = folder + cloudFileId + (ext.isBlank() ? "" : "." + ext);

        CloudFile row = CloudFile.builder()
                .originalFileName(originalFileName)
                .cloudFileName(cloudFileId.toString())
                .cloudFilePath(objectKey)
                .entityType(entityType)
                .entityId(entityId)
                .entityName(request.entityName())
                .appId(appId)
                .approvalNeeded(Boolean.TRUE.equals(request.approvalNeeded()))
                .approvalDescription(request.approvalDescription())
                .approvalReferenceId(truncate(request.approvalReferenceId(), 200))
                .bucketName(bucket)
                .bucketProjectId(props.getProjectId())
                .bucketFolder(folder)
                .sizeBytes(request.sizeBytes())
                .documentType(request.documentType() == null ? DocumentTypeEnum.OTHER : request.documentType())
                .downloadable(Boolean.TRUE.equals(request.downloadable()))
                .status(FileStatusEnum.PENDING)
                .isEncrypted(Boolean.TRUE.equals(request.encrypted()))
                .encryptionType(Boolean.TRUE.equals(request.encrypted())
                        ? (request.encryptionType() == null ? EncryptionTypeEnum.CUSTOM : request.encryptionType())
                        : EncryptionTypeEnum.NONE)
                .contentType(contentType)
                .fileExtension(ext)
                .build();
        row.setId(cloudFileId);
        row = map(row, context.getUserId(), ActionEnum.CREATE);
        repository.save(row);

        Duration ttl = request.ttlSeconds() == null ? null : Duration.ofSeconds(Math.max(60, request.ttlSeconds()));
        PresignedUploadPort.PresignResult signed =
                presignedUploadPort.createUploadUrl(objectKey, contentType, ttl, null);
        return new CloudFilePresignResult(
                cloudFileId,
                signed.uploadUrl(),
                "PUT",
                Map.of("Content-Type", contentType),
                objectKey,
                Instant.now().plus(signed.ttl()));
    }

    @Override
    @Transactional
    public CloudFile complete(UUID fileId, CoreContext context) {
        CloudFile row = requireFile(fileId, context);
        if (row.getStatus() == FileStatusEnum.UPLOADED) {
            return row;
        }
        BlobId blobId = BlobId.of(row.getBucketName(), row.getCloudFilePath());
        Storage storage = storageClient();
        Blob blob = storage.get(blobId);
        if (blob == null || !blob.exists()) {
            throw new CoreException("VALIDATION_ERROR", "The file has not been uploaded yet");
        }
        if (blob.getSize() != null && blob.getSize() > props.getMaxUploadBytes()) {
            storage.delete(blobId);
            throw new CoreException("VALIDATION_ERROR",
                    "File is larger than the allowed " + props.getMaxUploadBytes() + " bytes");
        }
        // Strip EXIF/GPS first (re-encodes images), then read the final size and checksum from the bucket.
        exifCleanupPort.stripMetadata(row.getCloudFilePath());
        blob = storage.get(blobId);

        row.setStatus(FileStatusEnum.UPLOADED);
        row.setSizeBytes(blob.getSize());
        row.setContentType(blob.getContentType() != null ? blob.getContentType() : row.getContentType());
        row.setChecksumMd5(blob.getMd5ToHexString());
        row.setChecksumCrc32c(blob.getCrc32cToHexString());
        row.setGcsGeneration(blob.getGeneration());
        row.setUploadedAt(Instant.now());
        row = map(row, context.getUserId(), ActionEnum.UPDATE);
        return repository.save(row);
    }

    @Override
    @Transactional(readOnly = true)
    public CloudFile get(UUID fileId, CoreContext context) {
        return requireFile(fileId, context);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CloudFileView> listForEntity(String entityType, UUID entityId, CoreContext context) {
        UUID appId = requireAppId(context);
        String type = normalizeEntityType(entityType);
        UUID id = requireEntityId(entityId);
        List<CloudFile> rows = repository.findUploadedForEntity(appId, type, id, FileStatusEnum.UPLOADED);
        Storage storage = null;
        List<CloudFileView> views = new ArrayList<>(rows.size());
        for (CloudFile row : rows) {
            String url = null;
            if (canDownload(row)) {
                if (storage == null) {
                    storage = storageClient();
                }
                url = signReadUrl(storage, row).toString();
            }
            views.add(CloudFileView.of(row, url));
        }
        return views;
    }

    @Override
    @Transactional(readOnly = true)
    public List<CloudFile> listByApp(CoreContext context) {
        UUID appId = requireAppId(context);
        return repository.findByAppIdOrderByUpdatedAtDesc(appId).stream()
                .filter(f -> f.getStatus() == null || f.getStatus() == FileStatusEnum.UPLOADED)
                .filter(f -> !Boolean.TRUE.equals(f.getIsDeleted()))
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public String createDownloadUrl(UUID fileId, CoreContext context) {
        CloudFile row = requireFile(fileId, context);
        if (!canDownload(row)) {
            throw new CoreException("FORBIDDEN", downloadBlockReason(row));
        }
        return signReadUrl(storageClient(), row).toString();
    }

    @Override
    @Transactional
    public CloudFile update(UUID fileId, CloudFileUpdateRequest request, CoreContext context) {
        CloudFile row = requireFile(fileId, context);
        if (request == null) {
            throw new CoreException("VALIDATION_ERROR", "Request body is required");
        }
        if (request.downloadable() != null) row.setDownloadable(request.downloadable());
        if (request.documentType() != null) row.setDocumentType(request.documentType());
        if (request.entityName() != null) row.setEntityName(request.entityName());
        if (request.approvalDescription() != null) row.setApprovalDescription(request.approvalDescription());
        if (request.approvalReferenceId() != null) row.setApprovalReferenceId(truncate(request.approvalReferenceId(), 200));
        if (request.approvalNeeded() != null) row.setApprovalNeeded(request.approvalNeeded());
        row = map(row, context.getUserId(), ActionEnum.UPDATE);
        return repository.save(row);
    }

    @Override
    @Transactional
    public CloudFile approve(UUID fileId, String approvalDescription, CoreContext context) {
        CloudFile row = requireFile(fileId, context);
        if (row.getStatus() != null && row.getStatus() != FileStatusEnum.UPLOADED) {
            throw new CoreException("VALIDATION_ERROR", "Only uploaded files can be approved");
        }
        row.setIsApproved(true);
        row.setApprovedBy(context != null ? context.getProfileId() : null);
        row.setApprovedAt(Instant.now());
        if (approvalDescription != null) {
            row.setApprovalDescription(approvalDescription);
        }
        row = map(row, context != null ? context.getUserId() : null, ActionEnum.UPDATE);
        return repository.save(row);
    }

    @Override
    @Transactional
    public CloudFile reject(UUID fileId, String reason, CoreContext context) {
        CloudFile row = requireFile(fileId, context);
        row.setIsApproved(false);
        row.setApprovedBy(null);
        row.setApprovedAt(null);
        if (reason != null) {
            row.setApprovalDescription(reason);
        }
        row = map(row, context != null ? context.getUserId() : null, ActionEnum.UPDATE);
        return repository.save(row);
    }

    @Override
    @Transactional
    public void delete(UUID fileId, CoreContext context) {
        CloudFile row = requireFile(fileId, context);
        if (row.getStatus() == FileStatusEnum.DELETED) {
            return;
        }
        row.setStatus(FileStatusEnum.DELETED);
        row.setIsDeleted(true);
        row.setIsActive(false);
        row = map(row, context != null ? context.getUserId() : null, ActionEnum.UPDATE);
        repository.save(row);
        // Object is removed last: if this fails the transaction rolls back and the row stays as it was.
        storageClient().delete(BlobId.of(row.getBucketName(), row.getCloudFilePath()));
    }

    @Override
    @Transactional(readOnly = true)
    public CloudFileStorageUsage storageUsage(List<UUID> entityIds, CoreContext context) {
        UUID appId = requireAppId(context);
        if (entityIds == null || entityIds.isEmpty()) {
            Object[] total = repository.sumUploadedForApp(appId, FileStatusEnum.UPLOADED).get(0);
            return new CloudFileStorageUsage(toLong(total[0]), toLong(total[1]), List.of());
        }
        if (entityIds.size() > MAX_USAGE_ENTITY_IDS) {
            throw new CoreException("VALIDATION_ERROR", "At most " + MAX_USAGE_ENTITY_IDS + " entityIds per request");
        }
        Map<UUID, long[]> perEntity = new LinkedHashMap<>();
        for (UUID id : entityIds) {
            perEntity.put(requireEntityId(id), new long[]{0L, 0L});
        }
        List<Object[]> rows = repository.sumUploadedByEntities(appId, perEntity.keySet(), FileStatusEnum.UPLOADED);
        long total = 0;
        long count = 0;
        for (Object[] r : rows) {
            UUID id = (UUID) r[0];
            long bytes = toLong(r[1]);
            long files = toLong(r[2]);
            perEntity.put(id, new long[]{bytes, files});
            total += bytes;
            count += files;
        }
        List<CloudFileStorageUsage.EntityUsage> byEntity = new ArrayList<>();
        perEntity.forEach((id, v) -> byEntity.add(new CloudFileStorageUsage.EntityUsage(id, v[0], v[1])));
        return new CloudFileStorageUsage(total, count, byEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public CloudFileView toView(CloudFile file, CoreContext context, boolean withDownloadUrl) {
        String url = withDownloadUrl && canDownload(file) ? signReadUrl(storageClient(), file).toString() : null;
        return CloudFileView.of(file, url);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CloudFileBatchItem> batchDownloadUrls(List<UUID> fileIds, CoreContext context) {
        requireAppId(context);
        List<UUID> ids = requireBatch(fileIds, "fileIds");
        Map<UUID, CloudFile> rows = new HashMap<>();
        repository.findAllById(ids).forEach(r -> rows.put(r.getId(), r));
        Instant expiresAt = Instant.now().plus(Duration.ofMinutes(props.getSignedUrlDurationMinutes()));
        Storage storage = null;
        List<CloudFileBatchItem> items = new ArrayList<>(ids.size());
        for (UUID id : ids) {
            CloudFile row = rows.get(id);
            if (row == null || row.getStatus() == FileStatusEnum.DELETED) {
                items.add(new CloudFileBatchItem(id, false, null, null, "NOT_FOUND", "File not found"));
                continue;
            }
            if (!sameAppOrSuperAdmin(row, context)) {
                items.add(new CloudFileBatchItem(id, false, null, null, "FORBIDDEN", "File belongs to a different app"));
                continue;
            }
            String reason = downloadBlockReason(row);
            if (reason != null) {
                items.add(new CloudFileBatchItem(id, false, null, null, "FORBIDDEN", reason));
                continue;
            }
            if (storage == null) {
                storage = storageClient();
            }
            items.add(new CloudFileBatchItem(id, true, signReadUrl(storage, row).toString(), expiresAt, null, null));
        }
        return items;
    }

    @Override
    @Transactional(readOnly = true)
    public List<CloudFileEntityFiles> entityFiles(String entityType, List<UUID> entityIds, CoreContext context) {
        UUID appId = requireAppId(context);
        String type = normalizeEntityType(entityType);
        List<UUID> ids = requireBatch(entityIds, "entityIds");
        Map<UUID, List<CloudFileView>> byEntity = new HashMap<>();
        ids.forEach(id -> byEntity.put(id, new ArrayList<>()));
        Instant expiresAt = Instant.now().plus(Duration.ofMinutes(props.getSignedUrlDurationMinutes()));
        Storage storage = null;
        for (CloudFile row : repository.findUploadedForEntities(appId, type, ids, FileStatusEnum.UPLOADED)) {
            String url = null;
            if (canDownload(row)) {
                if (storage == null) {
                    storage = storageClient();
                }
                url = signReadUrl(storage, row).toString();
            }
            byEntity.get(row.getEntityId()).add(CloudFileView.of(row, url));
        }
        return ids.stream()
                .map(id -> new CloudFileEntityFiles(id, byEntity.get(id), expiresAt))
                .toList();
    }

    private static List<UUID> requireBatch(List<UUID> values, String field) {
        if (values == null || values.isEmpty()) {
            throw new CoreException("VALIDATION_ERROR", field + " is required");
        }
        List<UUID> ids = values.stream().filter(Objects::nonNull).distinct().toList();
        if (ids.isEmpty()) {
            throw new CoreException("VALIDATION_ERROR", field + " is required");
        }
        if (ids.size() > MAX_BATCH_SIZE) {
            throw new CoreException("VALIDATION_ERROR", "At most " + MAX_BATCH_SIZE + " " + field + " per request");
        }
        return ids;
    }

    private static boolean sameAppOrSuperAdmin(CloudFile row, CoreContext context) {
        return com.ayanlab.core.provider.AppSecurityContext.isSuperAdmin()
               || context == null
               || context.getAppId() == null
               || context.getAppId().equals(row.getAppId());
    }

    private CloudFile requireFile(UUID fileId, CoreContext context) {
        CloudFile row = repository.findById(Objects.requireNonNull(fileId)).orElse(null);
        if (row == null || row.getStatus() == FileStatusEnum.DELETED) {
            throw new CoreException("NOT_FOUND", "File not found");
        }
        if (!com.ayanlab.core.provider.AppSecurityContext.isSuperAdmin()
            && context != null
            && context.getAppId() != null
            && !context.getAppId().equals(row.getAppId())) {
            throw new CoreException("FORBIDDEN", "File belongs to a different app");
        }
        return row;
    }

    private boolean canDownload(CloudFile row) {
        return downloadBlockReason(row) == null;
    }

    private String downloadBlockReason(CloudFile row) {
        if (row.getStatus() != null && row.getStatus() != FileStatusEnum.UPLOADED) {
            return "File is not uploaded yet";
        }
        if (!Boolean.TRUE.equals(row.getDownloadable())) {
            return "File is not downloadable";
        }
        if (Boolean.TRUE.equals(row.getApprovalNeeded()) && !Boolean.TRUE.equals(row.getIsApproved())) {
            return "File is not approved yet";
        }
        return null;
    }

    private URL signReadUrl(Storage storage, CloudFile row) {
        BlobInfo blobInfo = BlobInfo.newBuilder(row.getBucketName(), row.getCloudFilePath()).build();
        return storage.signUrl(
                blobInfo,
                props.getSignedUrlDurationMinutes(),
                TimeUnit.MINUTES,
                Storage.SignUrlOption.httpMethod(HttpMethod.GET),
                Storage.SignUrlOption.withV4Signature(),
                Storage.SignUrlOption.signWith(credentials())
        );
    }

    private UUID requireAppId(CoreContext context) {
        if (context == null || context.getAppId() == null) {
            throw new CoreException("VALIDATION_ERROR", "AppId is required from context");
        }
        return context.getAppId();
    }

    private static UUID requireEntityId(UUID entityId) {
        if (entityId == null) {
            throw new CoreException("VALIDATION_ERROR", "entityId is required");
        }
        return entityId;
    }

    private static String requireText(String value, String field) {
        if (value == null || value.isBlank()) {
            throw new CoreException("VALIDATION_ERROR", field + " is required");
        }
        return value.trim();
    }

    private static String normalizeEntityType(String entityType) {
        String value = requireText(entityType, "entityType").toLowerCase();
        if (!ENTITY_TYPE.matcher(value).matches()) {
            throw new CoreException("VALIDATION_ERROR",
                    "entityType must start with a letter and use only a-z, 0-9 and _ (max 50 characters)");
        }
        return value;
    }

    private static long toLong(Object value) {
        return value == null ? 0L : ((Number) value).longValue();
    }

    private static String extractExtension(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return "";
        }
        String ext = fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase();
        return EXTENSION.matcher(ext).matches() ? ext : "";
    }

    private static String truncate(String value, int max) {
        if (value == null) return null;
        return value.length() <= max ? value : value.substring(0, max);
    }

    private String requiredBucketName() {
        if (props.getBucketName() == null || props.getBucketName().isBlank()) {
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
        } catch (CoreException e) {
            throw e;
        } catch (Exception e) {
            throw new CoreException("GCP_CLIENT_ERROR", "Failed to create GCP storage client: " + e.getMessage());
        }
    }

    private ServiceAccountCredentials credentials() {
        return GcpServiceAccount.credentials(props.getCredentialsResource());
    }
}
