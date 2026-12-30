package com.ayanlab.core.dto.cloudfile;

import com.ayanlab.core.enums.DocumentTypeEnum;

/**
 * Body of PATCH /core/api/files/{id}. Only non-null fields are changed.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileUpdateRequest(
        Boolean downloadable,
        DocumentTypeEnum documentType,
        String entityName,
        String approvalDescription,
        String approvalReferenceId,
        Boolean approvalNeeded
) {}
