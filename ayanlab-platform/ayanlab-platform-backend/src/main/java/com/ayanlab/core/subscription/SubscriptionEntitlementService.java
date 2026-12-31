package com.ayanlab.core.subscription;

import com.ayanlab.core.entity.App;
import com.ayanlab.core.entity.OrganizationSubscription;
import com.ayanlab.core.entity.SubscriptionPlan;
import com.ayanlab.core.enums.BillingPeriodEnum;
import com.ayanlab.core.enums.SubscriptionStatusEnum;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.core.repository.AppRepository;
import com.ayanlab.core.repository.OrganizationSubscriptionRepository;
import com.ayanlab.core.repository.SubscriptionPlanPriceRepository;
import com.ayanlab.core.util.IdGenerator;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Decides whether an organisation may use an app, and writes the decision into the access token.
 *
 * Flow:
 * - Organisation created: ensureTrial starts a trial for the app that created it.
 * - Token issued for an org and app: tokenClaims ensures a trial exists, then writes entStatus and entEndsAt.
 * - Each app backend reads those claims (see JwtAuthenticationFilter), so no database call is needed there.
 *
 * The effective status is worked out when it is read, so no scheduled job is needed.
 *
 * @createdDate 2026-12-31
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class SubscriptionEntitlementService {

    public static final String NONE = "NONE";

    private final OrganizationSubscriptionRepository subscriptions;
    private final SubscriptionPlanPriceRepository planPrices;
    private final AppRepository apps;
    private final SubscriptionPlanProvisioner provisioner;
    private final SubscriptionProperties properties;

    /** Current entitlement of an organisation for an app, for the UI and the token. */
    public record Entitlement(String status, boolean canAccess, Instant endsAt, Long daysLeft) {
        static Entitlement none() {
            return new Entitlement(NONE, false, null, null);
        }
    }

    /** Starts a trial for the org and app if it has no subscription row yet. Returns the current row. */
    @Transactional
    public OrganizationSubscription ensureTrial(UUID orgId, UUID appId) {
        List<OrganizationSubscription> existing = subscriptions.findByOrganizationIdAndAppIdOrderByStartedAtDesc(orgId, appId);
        if (!existing.isEmpty()) {
            return existing.get(0);
        }
        App app = apps.findById(appId).orElseThrow(() -> new ResourceNotFoundException("App", "id", appId.toString()));
        int days = properties.trialDaysFor(app.getCode());
        SubscriptionPlan plan = provisioner.trialPlan(appId, days);
        Instant now = Instant.now();
        OrganizationSubscription row = OrganizationSubscription.builder()
                .organizationId(orgId)
                .appId(appId)
                .subscriptionPlanId(plan.getId())
                .status(SubscriptionStatusEnum.TRIALING)
                .startedAt(now)
                .currentPeriodStart(now)
                .trialEndsAt(now.plus(days, ChronoUnit.DAYS))
                .autoRenew(false)
                .build();
        IdGenerator.assignIfAbsent(row);
        return subscriptions.save(row);
    }

    /** Gives an existing organisation an unlimited ACTIVE subscription. Used once for organisations created before the cutoff. */
    @Transactional
    public OrganizationSubscription grantLegacy(UUID orgId, UUID appId, Instant startedAt) {
        SubscriptionPlan plan = provisioner.legacyPlan(appId);
        UUID priceId = planPrices.findBySubscriptionPlanIdAndBillingPeriod(plan.getId(), BillingPeriodEnum.LIFETIME)
                .map(p -> p.getId())
                .orElse(null);
        Instant start = startedAt != null ? startedAt : Instant.now();
        OrganizationSubscription row = OrganizationSubscription.builder()
                .organizationId(orgId)
                .appId(appId)
                .subscriptionPlanId(plan.getId())
                .subscriptionPlanPriceId(priceId)
                .status(SubscriptionStatusEnum.ACTIVE)
                .startedAt(start)
                .currentPeriodStart(start)
                .currentPeriodEnd(null)
                .autoRenew(false)
                .build();
        IdGenerator.assignIfAbsent(row);
        return subscriptions.save(row);
    }

    /** Current entitlement, read from the newest subscription row for the org and app. */
    @Transactional(readOnly = true)
    public Entitlement resolve(UUID orgId, UUID appId) {
        if (orgId == null || appId == null) {
            return Entitlement.none();
        }
        List<OrganizationSubscription> rows = subscriptions.findByOrganizationIdAndAppIdOrderByStartedAtDesc(orgId, appId);
        if (rows.isEmpty()) {
            return Entitlement.none();
        }
        OrganizationSubscription row = rows.get(0);
        Instant now = Instant.now();
        String status = effectiveStatus(row, now);
        Instant endsAt = accessEnd(row);
        boolean canAccess = EntitlementClaims.allows(status, endsAt, now);
        Long daysLeft = endsAt == null ? null : Math.max(0L, ChronoUnit.DAYS.between(now, endsAt));
        return new Entitlement(status, canAccess, endsAt, daysLeft);
    }

    /**
     * Claims for an access token. Starts a trial first when the org has none for the app. If that fails, for
     * example for an unknown app, the claims are left out and login still works.
     */
    public Map<String, Object> tokenClaims(UUID orgId, UUID appId) {
        Map<String, Object> claims = new LinkedHashMap<>();
        if (orgId == null || appId == null) {
            return claims;
        }
        try {
            ensureTrial(orgId, appId);
            Entitlement e = resolve(orgId, appId);
            claims.put(EntitlementClaims.STATUS, e.status());
            if (e.endsAt() != null) {
                claims.put(EntitlementClaims.ENDS_AT, e.endsAt().toString());
            }
        } catch (RuntimeException ex) {
            log.warn("Entitlement claims skipped for org {} app {}: {}", orgId, appId, ex.getMessage());
        }
        return claims;
    }

    /** Status as the user sees it: a trial or period past its end is EXPIRED, whatever the stored status says. */
    static String effectiveStatus(OrganizationSubscription row, Instant now) {
        SubscriptionStatusEnum status = row.getStatus();
        if (status == null) {
            return NONE;
        }
        return switch (status) {
            case TRIALING -> row.getTrialEndsAt() != null && !row.getTrialEndsAt().isAfter(now) ? "EXPIRED" : "TRIALING";
            case ACTIVE -> row.getCurrentPeriodEnd() != null && !row.getCurrentPeriodEnd().isAfter(now) ? "EXPIRED" : "ACTIVE";
            default -> status.name();
        };
    }

    /** The instant access ends for the current status, or null when it has no end. */
    static Instant accessEnd(OrganizationSubscription row) {
        SubscriptionStatusEnum status = row.getStatus();
        if (status == SubscriptionStatusEnum.TRIALING) {
            return row.getTrialEndsAt();
        }
        if (status == SubscriptionStatusEnum.ACTIVE || status == SubscriptionStatusEnum.PAST_DUE) {
            return row.getCurrentPeriodEnd();
        }
        return null;
    }
}
