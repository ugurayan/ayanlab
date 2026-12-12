package com.ayanlab.hrm.backend.config;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.notify.NotificationPort;
import com.ayanlab.hrm.backend.domain.ops.OpsProperties;
import com.ayanlab.hrm.backend.infra.InMemoryCachePort;
import com.ayanlab.hrm.backend.infra.LoggingNotificationAdapter;
import com.ayanlab.hrm.backend.infra.RedisCachePort;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.kafka.annotation.EnableKafka;

@Slf4j
@Configuration
@EnableKafka
@EnableConfigurationProperties({HrmInfraProperties.class, OpsProperties.class})
public class HrmInfraConfig {

    @Bean
    @ConditionalOnMissingBean(CachePort.class)
    public CachePort hrmCachePort(
            ObjectProvider<StringRedisTemplate> redis,
            ObjectMapper mapper,
            HrmInfraProperties props) {
        if (props.isCacheRedisEnabled()) {
            StringRedisTemplate template = redis.getIfAvailable();
            if (template != null) {
                log.info("HRM CachePort → Redis");
                return new RedisCachePort(template, mapper, "hrm:");
            }
            log.warn("hrm.infra.cache-redis-enabled=true but no StringRedisTemplate — using in-memory");
        }
        log.info("HRM CachePort → in-memory");
        return new InMemoryCachePort(mapper);
    }

    @Bean
    @ConditionalOnMissingBean(NotificationPort.class)
    public NotificationPort loggingNotificationPort() {
        return new LoggingNotificationAdapter();
    }
}
