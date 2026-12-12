package com.ayanlab.hrm.backend.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@ConfigurationProperties(prefix = "hrm.db")
public class HrmDataProperties {
    private boolean reloadMockDataOnStartup = true;
    private String mockDataResource = "classpath:db/hrm-mock-data.json";
    private boolean reloadNavigationOnStartup = true;
    private String navigationSeedResource = "classpath:db/hrm-navigation-seed.json";
    /** Industries + job roles; reloaded on every startup with mock data. */
    private String jobCatalogResource = "classpath:db/hrm-job-catalog.json";
    /** Marketplace shifts/bookings/reviews demo for worker+employer+admin slice. */
    private boolean loadDomainDemo = true;
}