package com.ayanlab.core.config;

import com.ayanlab.core.provider.AppSecurityContext;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.domain.AuditorAware;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;

import java.util.Optional;
import java.util.UUID;

/**
 * Turns on JPA auditing so createdBy and updatedBy are filled automatically.
 *
 * How: the auditor is the current user id from AppSecurityContext. Outside a request (for example in
 * startup jobs) there is no user, and the audit fields stay empty.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Configuration
@EnableJpaAuditing
public class JpaAuditingConfig {
    @Bean
    public AuditorAware<UUID> auditorProvider() {
        return () -> Optional.ofNullable(AppSecurityContext.currentUserId());
    }
}
