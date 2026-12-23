package com.ayanlab.core.enums;

/**
 * Organisation approval lifecycle. Only APPROVED organisations give their members access to work screens.
 *
 * @createdDate 2026-12-21
 */
public enum OrganizationVerificationStatus {
    DRAFT,
    SUBMITTED,
    IN_REVIEW,
    NEEDS_DOCUMENTS,
    APPROVED,
    REJECTED
}
