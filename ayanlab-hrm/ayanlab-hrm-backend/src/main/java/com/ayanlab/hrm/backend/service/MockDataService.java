package com.ayanlab.hrm.backend.service;

/**
 * Loads HRM demo/mock rows from {@code hrm-mock-data.json} (truncate then insert).
 */
public interface MockDataService {
    void reloadFromClasspathResource() throws Exception;
}