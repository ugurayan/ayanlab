package com.ayanlab.core.condition;

import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Marks the demo business data seeder. Runs in the unified platform JVM only
 * (platform.db.seed.surface=platform), so demo data is created in one place.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@ConditionalOnProperty(name = "platform.db.seed.surface", havingValue = "platform", matchIfMissing = true)
public @interface CoreSeedSurface {
}