package com.ayanlab.hrm.backend.config;

import java.time.Duration;
import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@ConfigurationProperties(prefix = "hrm.infra")
public class HrmInfraProperties {

    private String platformBaseUrl = "http://localhost:8102";
    private String kafkaTopic = "hrm.domain.events";
    private boolean cacheRedisEnabled = false;
    private String shiftListCachePrefix = "hrm:shifts:list:";
    private Duration shiftListCacheTtl = Duration.ofMinutes(5);
}
