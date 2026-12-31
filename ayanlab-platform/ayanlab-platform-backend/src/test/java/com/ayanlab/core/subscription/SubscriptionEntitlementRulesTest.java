package com.ayanlab.core.subscription;

import com.ayanlab.core.entity.OrganizationSubscription;
import com.ayanlab.core.enums.SubscriptionStatusEnum;
import org.junit.jupiter.api.Test;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

class SubscriptionEntitlementRulesTest {

    private static final Instant NOW = Instant.parse("2027-01-10T12:00:00Z");

    private static OrganizationSubscription row(SubscriptionStatusEnum status, Instant trialEndsAt, Instant periodEnd) {
        return OrganizationSubscription.builder()
                .organizationId(java.util.UUID.randomUUID())
                .appId(java.util.UUID.randomUUID())
                .subscriptionPlanId(java.util.UUID.randomUUID())
                .status(status)
                .startedAt(NOW)
                .trialEndsAt(trialEndsAt)
                .currentPeriodEnd(periodEnd)
                .build();
    }

    @Test
    void trialInTheFutureAllowsAccess() {
        var r = row(SubscriptionStatusEnum.TRIALING, NOW.plus(2, ChronoUnit.DAYS), null);
        assertEquals("TRIALING", SubscriptionEntitlementService.effectiveStatus(r, NOW));
        assertTrue(EntitlementClaims.allows("TRIALING", SubscriptionEntitlementService.accessEnd(r), NOW));
    }

    @Test
    void expiredTrialBecomesExpiredEvenIfStoredAsTrialing() {
        var r = row(SubscriptionStatusEnum.TRIALING, NOW.minus(1, ChronoUnit.SECONDS), null);
        assertEquals("EXPIRED", SubscriptionEntitlementService.effectiveStatus(r, NOW));
        assertFalse(EntitlementClaims.allows("EXPIRED", SubscriptionEntitlementService.accessEnd(r), NOW));
    }

    @Test
    void trialEndingExactlyNowIsExpired() {
        var r = row(SubscriptionStatusEnum.TRIALING, NOW, null);
        assertEquals("EXPIRED", SubscriptionEntitlementService.effectiveStatus(r, NOW));
    }

    @Test
    void legacyUnlimitedActiveHasNoEndAndAllows() {
        var r = row(SubscriptionStatusEnum.ACTIVE, null, null);
        assertEquals("ACTIVE", SubscriptionEntitlementService.effectiveStatus(r, NOW));
        assertNull(SubscriptionEntitlementService.accessEnd(r));
        assertTrue(EntitlementClaims.allows("ACTIVE", null, NOW));
    }

    @Test
    void activeWithPastPeriodEndIsExpired() {
        var r = row(SubscriptionStatusEnum.ACTIVE, null, NOW.minus(1, ChronoUnit.DAYS));
        assertEquals("EXPIRED", SubscriptionEntitlementService.effectiveStatus(r, NOW));
    }

    @Test
    void cancelledAndExpiredStatusesNeverAllow() {
        for (SubscriptionStatusEnum s : new SubscriptionStatusEnum[]{SubscriptionStatusEnum.CANCELLED, SubscriptionStatusEnum.EXPIRED}) {
            var r = row(s, null, null);
            assertFalse(EntitlementClaims.allows(SubscriptionEntitlementService.effectiveStatus(r, NOW), null, NOW));
        }
    }

    @Test
    void pastDueStillAllowsAccess() {
        assertTrue(EntitlementClaims.allows("PAST_DUE", NOW.plus(1, ChronoUnit.DAYS), NOW));
    }

    @Test
    void missingOrUnknownStatusIsDenied() {
        assertFalse(EntitlementClaims.allows(null, null, NOW));
        assertFalse(EntitlementClaims.allows("NONE", null, NOW));
    }

    @Test
    void parseEndsAtAcceptsIsoAndRejectsGarbage() {
        assertEquals(NOW, EntitlementClaims.parseEndsAt(NOW.toString()));
        assertNull(EntitlementClaims.parseEndsAt("not-a-date"));
        assertNull(EntitlementClaims.parseEndsAt(null));
    }

    @Test
    void trialDaysUsePerAppOverrideThenDefault() {
        var props = new SubscriptionProperties(3, Map.of("crm", 7), null, null);
        assertEquals(7, props.trialDaysFor("crm"));
        assertEquals(3, props.trialDaysFor("hrm"));
        assertEquals(3, props.trialDaysFor(null));
    }

    @Test
    void propertiesFallBackWhenUnset() {
        var props = new SubscriptionProperties(null, null, null, null);
        assertEquals(SubscriptionProperties.FALLBACK_TRIAL_DAYS, props.defaultTrialDays());
        assertEquals(SubscriptionProperties.FALLBACK_LEGACY_CUTOFF, props.legacyCutoff());
    }
}
