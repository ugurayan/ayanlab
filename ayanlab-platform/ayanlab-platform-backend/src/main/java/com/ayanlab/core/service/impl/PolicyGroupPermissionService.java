package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.PolicyGroupPermission;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.PolicyGroupPermissionRepository;
import com.ayanlab.core.service.IPolicyGroupPermissionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for permissions inside a policy group.
 * Business logic for permissions inside a policy group: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: each endpoint is protected by a permission annotation in the controller. This class does no further app-scope check.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class PolicyGroupPermissionService implements IPolicyGroupPermissionService {

    private final PolicyGroupPermissionRepository policyGroupPermissionRepository;

    @Override
    @Transactional
    public PolicyGroupPermission create(PolicyGroupPermission item, CoreContext context) {
        if (policyGroupPermissionRepository.existsByPolicyGroupIdAndPermissionId(
            item.getPolicyGroupId(), item.getPermissionId())) {
            throw new CoreException("CONFLICT", "PolicyGroupPermission already exists");
        }
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return policyGroupPermissionRepository.save(item);
    }

    @Override
    @Transactional
    public PolicyGroupPermission update(PolicyGroupPermission item, CoreContext context) {
        if (item.getId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "PolicyGroupPermission id required");
        }
        if (!policyGroupPermissionRepository.existsById(item.getId())) {
            throw new CoreException("NOT_FOUND", "PolicyGroupPermission not found");
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return policyGroupPermissionRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(PolicyGroupPermission item, CoreContext context) {
        item.setIsActive(false);
        item = map(item, context.getUserId(), ActionEnum.DELETE);
        policyGroupPermissionRepository.save(item);
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        PolicyGroupPermission item = findById(id, context);
        if (item != null) {
            delete(item, context);
        }
    }

    @Override
    public PolicyGroupPermission findById(UUID id, CoreContext context) {
        return policyGroupPermissionRepository.findById(id).orElse(null);
    }

    @Override
    public List<PolicyGroupPermission> findByPolicyGroupId(UUID policyGroupId, CoreContext context) {
        if (policyGroupId == null) {
            throw new CoreException("INVALID_ARGUMENT", "policyGroupId required");
        }
        return policyGroupPermissionRepository.findByPolicyGroupIdAndIsActiveTrue(policyGroupId);
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        PolicyGroupPermission found = findById(id, context);
        if (found != null) {
            policyGroupPermissionRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public PolicyGroupPermission setActive(UUID id, boolean active, CoreContext context) {
        PolicyGroupPermission found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "PolicyGroupPermission not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return policyGroupPermissionRepository.save(found);
    }
}
