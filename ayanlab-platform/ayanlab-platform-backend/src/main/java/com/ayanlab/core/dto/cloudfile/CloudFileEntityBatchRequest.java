package com.ayanlab.core.dto.cloudfile;

import java.util.List;
import java.util.UUID;

/**
 * Body of POST /core/api/files/entities/download-urls: one entity type and up to 200 entity ids (for example
 * the icons of all customers on a list page).
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileEntityBatchRequest(String entityType, List<UUID> entityIds) {}
