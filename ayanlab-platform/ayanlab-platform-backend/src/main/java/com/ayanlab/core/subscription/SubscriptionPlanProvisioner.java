package com.ayanlab.core.subscription;

import com.ayanlab.core.entity.SubscriptionPlan;
import com.ayanlab.core.entity.SubscriptionPlanPrice;
import com.ayanlab.core.enums.BillingPeriodEnum;
import com.ayanlab.core.repository.SubscriptionPlanPriceRepository;
import com.ayanlab.core.repository.SubscriptionPlanRepository;
import com.ayanlab.core.util.IdGenerator;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.Objects;
import java.util.UUID;

/**
 * Creates the two internal plans each app needs for entitlements. Both are hidden from the catalog
 * (catalogActive = false), so they cannot be bought from the subscription page.
 *
 * - TRIAL: the plan a new organisation's trial runs on. Its trialDays follow the configured length.
 * - LEGACY: the unlimited plan for organisations that existed before the cutoff. It has a LIFETIME price row
 *   and no period end.
 *
 * Both are idempotent: a second call finds the plan by app and code and reuses it.
 *
 * @createdDate 2026-12-31
 */
@Component
@RequiredArgsConstructor
public class SubscriptionPlanProvisioner {

    public static final String TRIAL_CODE = "TRIAL";
    public static final String LEGACY_CODE = "LEGACY";

    private final SubscriptionPlanRepository plans;
    private final SubscriptionPlanPriceRepository prices;

    @Transactional
    public SubscriptionPlan trialPlan(UUID appId, int trialDays) {
        SubscriptionPlan plan = plans.findByAppIdAndCode(appId, TRIAL_CODE).orElseGet(() -> {
            SubscriptionPlan created = SubscriptionPlan.builder()
                    .appId(appId)
                    .code(TRIAL_CODE)
                    .name("Trial")
                    .description("Time-limited trial started on sign-up.")
                    .sortOrder(999)
                    .isFree(false)
                    .trialDays(trialDays)
                    .catalogActive(false)
                    .build();
            IdGenerator.assignIfAbsent(created);
            return plans.save(created);
        });
        if (!Objects.equals(plan.getTrialDays(), trialDays)) {
            plan.setTrialDays(trialDays);
            plan = plans.save(plan);
        }
        return plan;
    }

    @Transactional
    public SubscriptionPlan legacyPlan(UUID appId) {
        SubscriptionPlan plan = plans.findByAppIdAndCode(appId, LEGACY_CODE).orElseGet(() -> {
            SubscriptionPlan created = SubscriptionPlan.builder()
                    .appId(appId)
                    .code(LEGACY_CODE)
                    .name("Legacy (unlimited)")
                    .description("Existing customer before subscriptions. No end date.")
                    .sortOrder(998)
                    .isFree(false)
                    .trialDays(0)
                    .catalogActive(false)
                    .build();
            IdGenerator.assignIfAbsent(created);
            return plans.save(created);
        });
        prices.findBySubscriptionPlanIdAndBillingPeriod(plan.getId(), BillingPeriodEnum.LIFETIME).orElseGet(() -> {
            SubscriptionPlanPrice price = SubscriptionPlanPrice.builder()
                    .subscriptionPlanId(plan.getId())
                    .billingPeriod(BillingPeriodEnum.LIFETIME)
                    .amountCents(0L)
                    .listAmountCents(0L)
                    .currency("USD")
                    .catalogActive(false)
                    .build();
            IdGenerator.assignIfAbsent(price);
            return prices.save(price);
        });
        return plan;
    }
}
