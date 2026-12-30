package com.ayanlab.core.config;

import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

/**
 * Provides the password encoder: BCrypt with strength 12 (about 4096 rounds). Registered only when no
 * other PasswordEncoder bean exists, so a product can replace it.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Configuration
public class PasswordConfig {

    @Bean
    @ConditionalOnMissingBean(PasswordEncoder.class)
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }
}
