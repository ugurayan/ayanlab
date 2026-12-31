package com.ayanlab.core.subscription;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.time.Instant;
import java.util.List;
import java.util.Map;

/**
 * Trial and legacy settings, bound from ayanlab.subscription in application.yml.
 *
 * - defaultTrialDays: trial length for every app that has no entry in trialDays (3 for now).
 * - trialDays: per app code override, e.g. crm: 3. Lets each app choose its own length later.
 * - orgChoiceApps: apps whose sign-up wizard asks for an organisation (create one or request to join). Login does not
 *   attach such users to the shared DEMO_ORG.
 * - legacyCutoff: organisations created before this instant are existing customers. They get an unlimited
 *   ACTIVE subscription, once, at startup. Organisations created after it start with a trial.
 *
 * @createdDate 2026-12-31
 */
@ConfigurationProperties(prefix = "ayanlab.subscription")
public record SubscriptionProperties(
        Integer defaultTrialDays,
        Map<String, Integer> trialDays,
        Instant legacyCutoff,
        List<String> orgChoiceApps
) {

    /** Role given to the user who creates an organisation (ORG ADMIN in the app catalog). */
    public static final String ORG_ADMIN_ROLE = "ORG_ADMIN";
    public static final int FALLBACK_TRIAL_DAYS = 3;
    public static final Instant FALLBACK_LEGACY_CUTOFF = Instant.parse("2027-01-01T00:00:00Z");

    public SubscriptionProperties {
        if (defaultTrialDays == null || defaultTrialDays < 0) {
            defaultTrialDays = FALLBACK_TRIAL_DAYS;
        }
        if (trialDays == null) {
            trialDays = Map.of();
        }
        if (legacyCutoff == null) {
            legacyCutoff = FALLBACK_LEGACY_CUTOFF;
        }
        if (orgChoiceApps == null) {
            orgChoiceApps = List.of();
        } else {
            orgChoiceApps = orgChoiceApps.stream().map(a -> a.trim().toLowerCase()).toList();
        }
    }

    /** Trial length in days for an app code, with the default when the app has no override. */
    public int trialDaysFor(String appCode) {
        if (appCode != null) {
            Integer override = trialDays.get(appCode.toLowerCase());
            if (override != null && override >= 0) {
                return override;
            }
        }
        return defaultTrialDays;
    }
}
