package com.ayanlab.core.repository;

import com.ayanlab.core.entity.SubscriptionPlanFeature;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for plan features. Lists a plan's features in sort order and title order.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface SubscriptionPlanFeatureRepository extends JpaRepository<SubscriptionPlanFeature, UUID> {

    List<SubscriptionPlanFeature> findBySubscriptionPlanIdAndIsActiveTrueOrderBySortOrderAscTitleAsc(
        UUID subscriptionPlanId
    );

    List<SubscriptionPlanFeature> findBySubscriptionPlanIdOrderBySortOrderAscTitleAsc(UUID subscriptionPlanId);
}
