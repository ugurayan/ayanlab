package com.ayanlab.core.dto.cloudfile;

import java.time.Instant;
import java.util.UUID;

/**
 * One result of a batch download request. When ok is true, downloadUrl is a signed URL valid until expiresAt.
 * When ok is false, error holds a code (NOT_FOUND, FORBIDDEN) and message says why.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileBatchItem(
        UUID fileId,
        boolean ok,
        String downloadUrl,
        Instant expiresAt,
        String error,
        String message
) {}
