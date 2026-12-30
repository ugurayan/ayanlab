package com.ayanlab.core.entity;

import com.ayanlab.core.enums.DocumentTypeEnum;
import com.ayanlab.core.enums.EncryptionTypeEnum;
import com.ayanlab.core.enums.FileStatusEnum;
import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "CloudFile", schema = "core",
        indexes = {
                @Index(name = "idx_cloud_file_app", columnList = "appId"),
                @Index(name = "idx_cloud_file_doc_type", columnList = "documentType"),
                @Index(name = "idx_cloud_file_approval_ref", columnList = "approvalReferenceId"),
                @Index(name = "idx_cloud_file_entity", columnList = "appId,entityType,entityId")
        })
/**
 * Metadata of a file stored in Google Cloud Storage. The bytes are not in the database.
 * Object path: {appId}/{entityType}/{entityId}/{cloudFileId}.{ext}.
 * Approval (isApproved, approvedBy, approvedAt) comes from BaseEntity. Download rights come from downloadable,
 * approvalNeeded and status. Signed URLs are never stored; they are created on request.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-20
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CloudFile extends BaseEntity {

    @Column(nullable = false, name = "originalFileName")
    private String originalFileName;

    @Column(nullable = false, name = "cloudFileName")
    private String cloudFileName;

    @Column(nullable = false, name = "cloudFilePath")
    private String cloudFilePath;

    @Column(name = "entityType", length = 50)
    private String entityType;

    @Column(name = "entityId")
    private UUID entityId;

    @Column(name = "entityName")
    private String entityName;

    @Column(nullable = false, name = "appId")
    private UUID appId;

    @Builder.Default
    @Column(nullable = false, name = "approvalNeeded")
    private Boolean approvalNeeded = false;

    @Column(name = "approvalDescription", columnDefinition = "text")
    private String approvalDescription;

    @Column(name = "approvalReferenceId", length = 200)
    private String approvalReferenceId;

    @Column(nullable = false, name = "bucketName")
    private String bucketName;

    @Column(name = "bucketProjectId")
    private String bucketProjectId;

    @Column(name = "bucketFolder")
    private String bucketFolder;

    @Column(name = "sizeBytes")
    private Long sizeBytes;

    @Enumerated(EnumType.STRING)
    @Column(name = "documentType")
    private DocumentTypeEnum documentType;

    @Builder.Default
    @Column(name = "downloadable")
    private Boolean downloadable = false;

    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    private FileStatusEnum status;

    @Builder.Default
    @Column(nullable = false, name = "isEncrypted")
    private Boolean isEncrypted = false;

    @Enumerated(EnumType.STRING)
    @Column(name = "encryptionType")
    private EncryptionTypeEnum encryptionType;

    @Column(name = "contentType")
    private String contentType;

    @Column(name = "fileExtension")
    private String fileExtension;

    @Column(name = "checksumMd5")
    private String checksumMd5;

    @Column(name = "checksumCrc32c")
    private String checksumCrc32c;

    @Column(name = "gcsGeneration")
    private Long gcsGeneration;

    @Column(name = "uploadedAt")
    private Instant uploadedAt;
}
