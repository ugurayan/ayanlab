package com.ayanlab.core.dto.cloudfile;

import java.time.Instant;
import java.util.Map;
import java.util.UUID;

/**
 * Answer of POST /core/api/files/presign: the new file id and the signed upload request. The client sends an
 * HTTP PUT to uploadUrl with the given headers, then calls POST /core/api/files/{fileId}/complete.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFilePresignResult(
        UUID fileId,
        String uploadUrl,
        String method,
        Map<String, String> headers,
        String cloudFilePath,
        Instant expiresAt
) {}
