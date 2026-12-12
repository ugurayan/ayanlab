package com.ayanlab.hrm.backend.domain.ops;

import java.util.LinkedHashMap;
import java.util.Map;
import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@ConfigurationProperties(prefix = "hrm.ops")
public class OpsProperties {

    /** Semver minimum worker mobile version (TR-OBS-006). */
    private String minAppVersion = "1.0.0";

    private String latestAppVersion = "1.0.0";

    private boolean forceUpdate = false;

    /** Feature flags (TR-CI-005). */
    private Map<String, Boolean> featureFlags = defaultFlags();

    private static Map<String, Boolean> defaultFlags() {
        Map<String, Boolean> m = new LinkedHashMap<>();
        m.put("worker.shifts", true);
        m.put("worker.jobs", true);
        m.put("worker.onboarding", true);
        m.put("employer.auto_hire", true);
        m.put("payments.enabled", false);
        m.put("w2.market_pack", false);
        return m;
    }
}
