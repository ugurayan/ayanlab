package com.ayanlab.crm.backend.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.annotation.EnableScheduling;

/** Turns on {@code @Scheduled} for the background mailbox sync. */
@Configuration
@EnableScheduling
public class CrmSchedulingConfig {}
