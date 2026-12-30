package com.ayanlab.core.service;

import com.ayanlab.core.entity.SubscriptionPlanPrice;

import java.util.List;
import java.util.UUID;

/**
 * Contract for subscription plan price operations. Implemented by SubscriptionPlanPriceService.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface ISubscriptionPlanPriceService extends IBaseService<SubscriptionPlanPrice> {

    List<SubscriptionPlanPrice> listByPlan(UUID subscriptionPlanId, boolean activeOnly);
}
