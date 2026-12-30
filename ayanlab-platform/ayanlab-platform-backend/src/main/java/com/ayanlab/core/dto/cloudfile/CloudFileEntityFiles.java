package com.ayanlab.core.dto.cloudfile;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

/**
 * The uploaded files of one entity. Each file in files has downloadUrl set when the caller may download it;
 * those URLs are valid until downloadUrlsExpireAt. Entities without files get an empty list.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileEntityFiles(
        UUID entityId,
        List<CloudFileView> files,
        Instant downloadUrlsExpireAt
) {}
