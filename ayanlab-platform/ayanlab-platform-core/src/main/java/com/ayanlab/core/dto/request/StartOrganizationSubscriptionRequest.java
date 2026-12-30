package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BillingPeriodEnum;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

/**
 * Body for starting a subscription at organisation level: app, plan price and billing period.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public record StartOrganizationSubscriptionRequest(
    @NotNull UUID planId,
    UUID appId,
    UUID planPriceId,
    BillingPeriodEnum billingPeriod
) {}
