package com.ayanlab.core.dto.cloudfile;

import com.ayanlab.core.enums.DocumentTypeEnum;
import com.ayanlab.core.enums.EncryptionTypeEnum;

import java.util.UUID;

/**
 * Body of POST /core/api/files/presign. The file is not sent through the backend: the client uploads it to the
 * returned URL. originalFileName, contentType, entityType and entityId are required. sizeBytes is optional
 * and checked against the configured maximum; complete checks the real size again.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFilePresignRequest(
        String originalFileName,
        String contentType,
        Long sizeBytes,
        String entityType,
        UUID entityId,
        String entityName,
        DocumentTypeEnum documentType,
        Boolean downloadable,
        Boolean approvalNeeded,
        String approvalDescription,
        String approvalReferenceId,
        Boolean encrypted,
        EncryptionTypeEnum encryptionType,
        Long ttlSeconds
) {}
