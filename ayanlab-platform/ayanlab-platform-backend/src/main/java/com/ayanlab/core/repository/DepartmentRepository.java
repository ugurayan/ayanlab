package com.ayanlab.core.repository;

import com.ayanlab.core.entity.Department;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for departments. Finds a department by code within an organisation, and lists an
 * organisation's active departments by name.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface DepartmentRepository extends JpaRepository<Department, UUID> {
    Optional<Department> findFirstByCodeAndOrganizationId(String code, UUID organizationId);

    List<Department> findByOrganizationIdAndIsActiveTrueOrderByNameAsc(UUID organizationId);
}