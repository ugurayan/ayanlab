package com.ayanlab.crm.backend.demo;

import com.ayanlab.crm.backend.domain.AccessProfile;
import com.ayanlab.crm.backend.domain.Member;
import com.ayanlab.crm.backend.repository.AccessProfileRepository;
import com.ayanlab.crm.backend.repository.MemberRepository;
import com.ayanlab.crm.backend.service.AccessModules;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.UUID;

import static com.ayanlab.crm.backend.demo.DemoDataSeeder.*;

/**
 * Demo access profiles: a finance user sees only money-related modules, a catalogue user only products,
 * a field rep the sales workflow. The administrator and sales manager stay unrestricted.
 */
@Slf4j
@Component
@Order(120)
@RequiredArgsConstructor
public class AccessProfileDemoSeeder implements ApplicationRunner {

    @Value("${crm.demo.reset-on-startup:true}")
    private boolean resetOnStartup;

    private final AccessProfileRepository profiles;
    private final MemberRepository members;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!resetOnStartup) {
            return;
        }
        profiles.findByOrgIdOrderByNameAsc(ORG_ID).forEach(profiles::delete);
        AccessProfile finance = profile("Finance", "Invoices, quotes, customer orders, contracts and reports.",
                List.of("dashboard", "reports", "quotes", "orders", "contracts", "companies", "contacts", "attachments", "tags"));
        AccessProfile field = profile("Field Sales", "Own leads, opportunities, activities and the news feed.",
                List.of("dashboard", "leads", "contacts", "companies", "opportunities", "activities", "feed", "attachments", "tags"));
        AccessProfile catalogue = profile("Product Catalogue", "Maintains products and tags only.",
                List.of("dashboard", "products", "tags", "attachments"));
        assign(REP2, finance);
        assign(REP, field);
        assign(VIEWER, catalogue);
        log.info("Seeded access profiles for demo org: Finance, Field Sales, Product Catalogue");
    }

    private AccessProfile profile(String name, String description, List<String> modules) {
        AccessProfile p = new AccessProfile();
        p.setOrgId(ORG_ID);
        p.setOwnerProfileId(ADMIN);
        p.setCreatedBy(ADMIN);
        p.setUpdatedBy(ADMIN);
        p.setName(name);
        p.setDescription(description);
        p.setModules(AccessModules.join(modules));
        return profiles.save(p);
    }

    private void assign(UUID profileId, AccessProfile p) {
        members.findByOrgIdAndProfileId(ORG_ID, profileId).ifPresent(m -> {
            m.setAccessProfileId(p.getId());
            members.save(m);
        });
    }
}
