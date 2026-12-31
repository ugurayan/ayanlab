package com.ayanlab.hrm.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.persistence.autoconfigure.EntityScan;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

/**
 * HRM (HRM) backend — domain API under {@code /hrm/api/**}.
 * Auth/JWT: always {@code ayanlab-platform-backend} ({@code /core/api/**}); token validation via platform-core.
 */
@SpringBootApplication
@EnableScheduling
@EntityScan(basePackages = {"com.ayanlab.hrm.backend.entity", "com.ayanlab.hrm.backend.domain"})
@EnableJpaRepositories(basePackages = {"com.ayanlab.hrm.backend.repository", "com.ayanlab.hrm.backend.domain"})
@ComponentScan(
        basePackages = {
            "com.ayanlab.core.config",
            "com.ayanlab.core.authz",
            "com.ayanlab.security",
            "com.ayanlab.hrm.backend"
        })
public class HrmBackendApplication {
    public static void main(String[] args) {
        SpringApplication.run(HrmBackendApplication.class, args);
    }
}