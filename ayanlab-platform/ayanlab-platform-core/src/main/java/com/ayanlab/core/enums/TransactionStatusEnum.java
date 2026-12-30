package com.ayanlab.core.enums;

/**
 * Life-cycle of a payment transaction: PENDING, AUTHORIZED (funds held), CAPTURED (funds taken), FAILED,
 * CANCELLED, or REFUNDED.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public enum TransactionStatusEnum {
    PENDING,
    AUTHORIZED,
    CAPTURED,
    FAILED,
    CANCELLED,
    REFUNDED
}
