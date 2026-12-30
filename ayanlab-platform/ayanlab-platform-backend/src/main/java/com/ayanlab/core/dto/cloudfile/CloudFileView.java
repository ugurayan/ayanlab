package com.ayanlab.core.dto.cloudfile;

import com.ayanlab.core.entity.CloudFile;

import java.time.Instant;
import java.util.UUID;

/**
 * API view of a file's metadata. downloadUrl is set only when the caller may download the file now; it is a
 * short-lived signed URL and is never stored.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileView(
        UUID id,
        String originalFileName,
        String cloudFileName,
        String cloudFilePath,
        String entityType,
        UUID entityId,
        String entityName,
        UUID appId,
        String status,
        boolean downloadable,
        boolean approvalNeeded,
        boolean approved,
        UUID approvedBy,
        Instant approvedAt,
        String approvalDescription,
        String approvalReferenceId,
        String documentType,
        Long sizeBytes,
        String contentType,
        String fileExtension,
        String checksumMd5,
        String checksumCrc32c,
        Long gcsGeneration,
        Instant uploadedAt,
        Instant createdAt,
        Instant updatedAt,
        String downloadUrl
) {
    public static CloudFileView of(CloudFile f, String downloadUrl) {
        return new CloudFileView(
                f.getId(),
                f.getOriginalFileName(),
                f.getCloudFileName(),
                f.getCloudFilePath(),
                f.getEntityType(),
                f.getEntityId(),
                f.getEntityName(),
                f.getAppId(),
                f.getStatus() == null ? "UPLOADED" : f.getStatus().name(),
                Boolean.TRUE.equals(f.getDownloadable()),
                Boolean.TRUE.equals(f.getApprovalNeeded()),
                Boolean.TRUE.equals(f.getIsApproved()),
                f.getApprovedBy(),
                f.getApprovedAt(),
                f.getApprovalDescription(),
                f.getApprovalReferenceId(),
                f.getDocumentType() == null ? null : f.getDocumentType().name(),
                f.getSizeBytes(),
                f.getContentType(),
                f.getFileExtension(),
                f.getChecksumMd5(),
                f.getChecksumCrc32c(),
                f.getGcsGeneration(),
                f.getUploadedAt(),
                f.getCreatedAt(),
                f.getUpdatedAt(),
                downloadUrl
        );
    }
}
