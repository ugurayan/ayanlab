package com.ayanlab.core.enums;

/**
 * Life-cycle of a subscription: TRIALING, ACTIVE, PAST_DUE (payment failed), CANCELLED, or EXPIRED.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public enum SubscriptionStatusEnum {
    TRIALING,
    ACTIVE,
    PAST_DUE,
    CANCELLED,
    EXPIRED
}
