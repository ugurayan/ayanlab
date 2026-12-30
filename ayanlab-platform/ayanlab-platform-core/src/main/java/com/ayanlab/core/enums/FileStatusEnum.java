package com.ayanlab.core.enums;

/**
 * Lifecycle of a stored file. PENDING: metadata row created, bytes not confirmed yet (presigned upload open).
 * UPLOADED: bytes exist in the bucket and were verified by complete. DELETED: soft-deleted, object removed.
 *
 * @createdDate 2026-12-20
 * @updateDate 2026-12-20
 */
public enum FileStatusEnum {
    PENDING,
    UPLOADED,
    DELETED
}
