package com.ayanlab.core.repository;

import com.ayanlab.core.entity.SubscriptionPlan;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for subscription plans. Finds a plan by app and code, and lists an app's plans (optionally
 * only the catalog ones) in sort order and name.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public interface SubscriptionPlanRepository extends JpaRepository<SubscriptionPlan, UUID> {

    Optional<SubscriptionPlan> findByAppIdAndCode(UUID appId, String code);

    List<SubscriptionPlan> findByAppIdAndCatalogActiveTrueOrderBySortOrderAscNameAsc(UUID appId);

    List<SubscriptionPlan> findByAppIdOrderBySortOrderAscNameAsc(UUID appId);
}
