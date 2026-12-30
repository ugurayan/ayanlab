package com.ayanlab.core.dto.request;

import com.ayanlab.core.enums.BillingPeriodEnum;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

/**
 * Body for starting a subscription for one profile: plan price and billing period.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public record StartProfileSubscriptionRequest(
    @NotNull UUID profileId,
    @NotNull UUID planId,
    UUID planPriceId,
    BillingPeriodEnum billingPeriod
) {}
