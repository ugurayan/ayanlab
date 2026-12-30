package com.ayanlab.core.service;

import com.ayanlab.core.entity.SubscriptionPlan;

import java.util.List;
import java.util.UUID;

/**
 * Contract for subscription plan operations. Implemented by SubscriptionPlanService.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface ISubscriptionPlanService extends IBaseService<SubscriptionPlan> {

    List<SubscriptionPlan> listByApp(UUID appId, boolean activeOnly);
}
