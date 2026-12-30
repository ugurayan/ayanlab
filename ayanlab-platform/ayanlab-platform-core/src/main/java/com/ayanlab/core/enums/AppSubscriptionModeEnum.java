package com.ayanlab.core.enums;

/**
 * Whether an app sells subscriptions per organisation, per user, or both. Decides which subscription
 * endpoint a product uses and who the plan is attached to.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public enum AppSubscriptionModeEnum {
    /** Entitlement at organization level (e.g. vault org plan, geofencing). */
    ORGANIZATION,
    /** Entitlement per user / profile (single-tenant consumer apps). */
    USER,
    /** Both org and user-level plans (PMS, CRM, finance). */
    ORGANIZATION_AND_USER
}