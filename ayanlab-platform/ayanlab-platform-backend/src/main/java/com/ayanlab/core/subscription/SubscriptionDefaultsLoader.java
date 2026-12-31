package com.ayanlab.core.subscription;

import com.ayanlab.core.entity.App;
import com.ayanlab.core.entity.Organization;
import com.ayanlab.core.enums.AppSubscriptionModeEnum;
import com.ayanlab.core.repository.AppRepository;
import com.ayanlab.core.repository.OrganizationRepository;
import com.ayanlab.core.repository.OrganizationSubscriptionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;

/**
 * Startup step that prepares subscriptions. It is safe to run on every start.
 *
 * 1. For each organisation-level app, makes sure the TRIAL and LEGACY plans exist.
 * 2. Gives every organisation created before ayanlab.subscription.legacy-cutoff an unlimited LEGACY
 *    subscription for each such app, where it has none yet. Organisations created after the cutoff are left
 *    alone, because they start with a trial when they are created.
 *
 * User-only apps (mode USER) have no organisation subscriptions and are skipped.
 *
 * @createdDate 2026-12-31
 */
@Slf4j
@Component
@EnableConfigurationProperties(SubscriptionProperties.class)
@RequiredArgsConstructor
public class SubscriptionDefaultsLoader implements ApplicationRunner {

    private final AppRepository apps;
    private final OrganizationRepository organizations;
    private final OrganizationSubscriptionRepository subscriptions;
    private final SubscriptionPlanProvisioner provisioner;
    private final SubscriptionEntitlementService entitlements;
    private final SubscriptionProperties properties;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        Instant cutoff = properties.legacyCutoff();
        List<Organization> legacyOrgs = organizations.findAll().stream()
                .filter(o -> o.getCreatedAt() != null && o.getCreatedAt().isBefore(cutoff))
                .toList();
        int granted = 0;
        for (App app : apps.findAll()) {
            if (app.getSubscriptionMode() == AppSubscriptionModeEnum.USER) {
                continue;
            }
            provisioner.trialPlan(app.getId(), properties.trialDaysFor(app.getCode()));
            provisioner.legacyPlan(app.getId());
            for (Organization org : legacyOrgs) {
                if (subscriptions.findByOrganizationIdAndAppIdOrderByStartedAtDesc(org.getId(), app.getId()).isEmpty()) {
                    entitlements.grantLegacy(org.getId(), app.getId(), org.getCreatedAt());
                    granted++;
                }
            }
        }
        log.info("Subscription defaults ready: {} legacy subscriptions granted", granted);
    }
}
