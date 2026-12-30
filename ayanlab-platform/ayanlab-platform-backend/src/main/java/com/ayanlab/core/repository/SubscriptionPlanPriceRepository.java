package com.ayanlab.core.repository;

import com.ayanlab.core.enums.BillingPeriodEnum;
import com.ayanlab.core.entity.SubscriptionPlanPrice;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for plan prices. Lists a plan's prices by billing period, optionally only those in the
 * catalog, and finds the price for one billing period.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface SubscriptionPlanPriceRepository extends JpaRepository<SubscriptionPlanPrice, UUID> {

    List<SubscriptionPlanPrice> findBySubscriptionPlanIdAndCatalogActiveTrueOrderByBillingPeriodAsc(
        UUID subscriptionPlanId
    );

    List<SubscriptionPlanPrice> findBySubscriptionPlanIdOrderByBillingPeriodAsc(UUID subscriptionPlanId);

    Optional<SubscriptionPlanPrice> findBySubscriptionPlanIdAndBillingPeriod(
        UUID subscriptionPlanId,
        BillingPeriodEnum billingPeriod
    );
}
