package com.ayanlab.core.dto.cloudfile;

import java.util.List;
import java.util.UUID;

/**
 * Body of POST /core/api/files/download-urls: up to 200 file ids.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileBatchRequest(List<UUID> fileIds) {}
