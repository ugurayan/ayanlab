package com.ayanlab.hrm.backend.startup;

import com.ayanlab.hrm.backend.config.HrmDataProperties;
import com.ayanlab.hrm.backend.repository.JobRoleCategoryRepository;
import com.ayanlab.hrm.backend.repository.JobRoleRepository;
import com.ayanlab.hrm.backend.service.impl.MockDataSeeder;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.InputStream;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.core.io.Resource;
import org.springframework.core.io.ResourceLoader;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/** Loads {@code hrm-job-catalog.json} after mock truncate (own transaction). */
@Component
@Order(55)
@RequiredArgsConstructor
public class JobTaxonomySeedLoader implements ApplicationRunner {

    private final HrmDataProperties dataProperties;
    private final ResourceLoader resourceLoader;
    private final ObjectMapper objectMapper;
    private final MockDataSeeder mockDataSeeder;
    private final JobRoleRepository jobRoleRepository;
    private final JobRoleCategoryRepository jobRoleCategoryRepository;

    @Override
    @Transactional
    public void run(ApplicationArguments args) throws Exception {
        String location = dataProperties.getJobCatalogResource();
        if (location == null || location.isBlank()) {
            return;
        }
        Resource resource = resourceLoader.getResource(location);
        if (!resource.exists()) {
            System.out.println("[JobTaxonomySeedLoader] Missing: " + location);
            return;
        }
        jobRoleRepository.deleteAllInBatch();
        jobRoleCategoryRepository.deleteAllInBatch();
        try (InputStream in = resource.getInputStream()) {
            JsonNode catalog = objectMapper.readTree(in);
            mockDataSeeder.loadJobTaxonomy(catalog);
        }
        System.out.println("[JobTaxonomySeedLoader] Loaded industries + roles from " + location);
    }
}