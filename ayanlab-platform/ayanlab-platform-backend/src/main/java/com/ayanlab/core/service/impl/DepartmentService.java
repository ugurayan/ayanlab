package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.Department;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.DepartmentRepository;
import com.ayanlab.core.service.IDepartmentService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for departments of an organisation.
 * Business logic for departments of an organisation: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class DepartmentService implements IDepartmentService {

    private final DepartmentRepository departmentRepository;

    @Override
    @Transactional
    public Department create(Department item, CoreContext context) {
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return departmentRepository.save(item);
    }

    @Override
    @Transactional
    public Department update(Department item, CoreContext context) {
        if (item.getId() == null) throw new CoreException("INVALID_ARGUMENT", "Department id required");
        if (departmentRepository.findById(item.getId()).isEmpty()) {
            throw new CoreException("NOT_FOUND", "Department not found");
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return departmentRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(Department item, CoreContext context) {
        item.setIsActive(false);
        item = map(item, context.getUserId(), ActionEnum.DELETE);
        departmentRepository.save(item);
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        Department d = findById(id, context);
        if (d != null) delete(d, context);
    }

    @Override
    public Department findById(UUID id, CoreContext context) {
        return departmentRepository.findById(id).orElse(null);
    }

    @Override
    public List<Department> findByOrganizationId(UUID organizationId, CoreContext context) {
        if (organizationId == null) throw new CoreException("VALIDATION_ERROR", "organizationId required");
        return departmentRepository.findByOrganizationIdAndIsActiveTrueOrderByNameAsc(organizationId);
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        Department found = findById(id, context);
        if (found != null) {
            departmentRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public Department setActive(UUID id, boolean active, CoreContext context) {
        Department found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "Department not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return departmentRepository.save(found);
    }
}