package com.ayanlab.pms.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.persistence.autoconfigure.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.FilterType;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(
    basePackages = {
        "com.ayanlab.core",
        "com.ayanlab.security",
        "com.ayanlab.pms.backend"
    },
    // The platform backend jar's own application class (scanned via com.ayanlab.core) declares
    // @EnableJpaRepositories("com.ayanlab"), which registers every repository a second time -> bean name clashes.
    // Platform startup jobs (schema creation, authorization migrations, demo/catalog seeders) belong to the
    // platform backend only. PMS's DB role cannot write the platform "core" schema, and the seeders would
    // re-create demo users on every PMS start.
    excludeFilters = {
        @ComponentScan.Filter(
            type = FilterType.ASSIGNABLE_TYPE,
            classes = com.ayanlab.core.backend.PlatformApplication.class),
        @ComponentScan.Filter(
            type = FilterType.REGEX,
            pattern = {"com\\.ayanlab\\.core\\.startup\\..*", "com\\.ayanlab\\.core\\.backend\\.startup\\..*"})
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
