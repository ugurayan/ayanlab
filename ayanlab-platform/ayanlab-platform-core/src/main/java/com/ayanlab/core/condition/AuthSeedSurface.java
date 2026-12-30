package com.ayanlab.core.condition;

import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Marks identity and reference-data seed loaders. They run only when
 * platform.db.seed.surface=platform (the default). Seeding is therefore done once, by the
 * platform, and not repeated by every service.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@ConditionalOnProperty(name = "platform.db.seed.surface", havingValue = "platform", matchIfMissing = true)
public @interface AuthSeedSurface {
}