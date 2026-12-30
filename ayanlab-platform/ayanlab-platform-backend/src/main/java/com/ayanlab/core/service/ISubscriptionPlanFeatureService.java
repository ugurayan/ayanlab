package com.ayanlab.core.service;

import com.ayanlab.core.entity.SubscriptionPlanFeature;

import java.util.List;
import java.util.UUID;

/**
 * Contract for subscription plan feature operations. Implemented by SubscriptionPlanFeatureService.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface ISubscriptionPlanFeatureService extends IBaseService<SubscriptionPlanFeature> {

    List<SubscriptionPlanFeature> listByPlan(UUID subscriptionPlanId);
}
