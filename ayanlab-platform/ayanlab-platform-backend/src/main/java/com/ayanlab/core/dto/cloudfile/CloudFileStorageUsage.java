package com.ayanlab.core.dto.cloudfile;

import java.util.List;
import java.util.UUID;

/**
 * Storage used by uploaded files of the app, or by the given entities. totalBytes and fileCount cover all
 * requested entities; byEntity gives the split per entity id.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public record CloudFileStorageUsage(long totalBytes, long fileCount, List<EntityUsage> byEntity) {

    public record EntityUsage(UUID entityId, long bytes, long fileCount) {}
}
