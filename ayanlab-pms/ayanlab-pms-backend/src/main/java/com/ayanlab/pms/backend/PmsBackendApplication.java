package com.ayanlab.pms.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(basePackages = {
    "com.ayanlab.core",
    "com.ayanlab.security",
    "com.ayanlab.pms.backend"
})
// Platform core entities/repositories (AppRepository, UserRepository, organizations…) are shared with
// the platform auth layer that PMS scans via com.ayanlab.security; they must be registered here too,
// otherwise OauthService cannot be wired (AppRepository bean missing).
@EntityScan(basePackages = {"com.ayanlab.core", "com.ayanlab.pms.backend"})
@EnableJpaRepositories(basePackages = {"com.ayanlab.core.repository", "com.ayanlab.pms.backend.repository"})
public class PmsBackendApplication {
    public static void main(String[] args) {
        SpringApplication.run(PmsBackendApplication.class, args);
    }
}
