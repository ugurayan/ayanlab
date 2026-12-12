package com.ayanlab.hrm.backend.startup;

import com.ayanlab.hrm.backend.config.HrmDataProperties;
import com.ayanlab.hrm.backend.domain.demo.DomainDemoSeedService;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;

/** Loads marketplace/demo domain rows after CRUD mock seed. */
@Component
@Order(60)
@RequiredArgsConstructor
public class DomainDemoSeedLoader implements ApplicationRunner {

    private final HrmDataProperties dataProperties;
    private final DomainDemoSeedService demoSeedService;

    @Override
    public void run(ApplicationArguments args) {
        if (!dataProperties.isLoadDomainDemo()) {
            System.out.println("[DomainDemoSeed] Disabled (hrm.db.load-domain-demo=false)");
            return;
        }
        demoSeedService.seedIfEmpty();
    }
}
