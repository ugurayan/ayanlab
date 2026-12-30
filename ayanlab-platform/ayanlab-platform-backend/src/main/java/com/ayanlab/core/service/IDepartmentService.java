package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.entity.Department;

import java.util.List;
import java.util.UUID;

/**
 * Contract for department operations. Implemented by DepartmentService.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public interface IDepartmentService extends IBaseService<Department> {

    List<Department> findByOrganizationId(UUID organizationId, CoreContext context);
}