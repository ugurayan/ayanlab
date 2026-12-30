package com.ayanlab.core.enums;

/**
 * Life-cycle of an approval request: PENDING, APPROVED, REJECTED, or CHANGES_REQUESTED (the reviewer
 * asked for changes and the requester must resubmit).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public enum ApprovalStatusEnum {
    PENDING,
    APPROVED,
    REJECTED,
    CHANGES_REQUESTED
}
