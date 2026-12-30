package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BillingPeriodEnum;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

/**
 * Body for starting a subscription for one user: app, plan price and billing period.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public record StartUserSubscriptionRequest(
    @NotNull UUID planId,
    UUID appId,
    UUID planPriceId,
    BillingPeriodEnum billingPeriod
) {}
