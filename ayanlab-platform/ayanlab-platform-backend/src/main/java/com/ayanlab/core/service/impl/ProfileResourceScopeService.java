package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.ProfileResourceScope;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.ProfileResourceScopeRepository;
import com.ayanlab.core.service.IProfileResourceScopeService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for resource scopes of profiles.
 * Business logic for resource scopes of profiles: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: each endpoint is protected by a permission annotation in the controller. This class does no further app-scope check.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class ProfileResourceScopeService implements IProfileResourceScopeService {

    private final ProfileResourceScopeRepository profileResourceScopeRepository;

    @Override
    @Transactional
    public ProfileResourceScope create(ProfileResourceScope item, CoreContext context) {
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return profileResourceScopeRepository.save(item);
    }

    @Override
    @Transactional
    public ProfileResourceScope update(ProfileResourceScope item, CoreContext context) {
        if (item.getId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "ProfileResourceScope id required");
        }
        if (!profileResourceScopeRepository.existsById(item.getId())) {
            throw new CoreException("NOT_FOUND", "ProfileResourceScope not found");
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return profileResourceScopeRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(ProfileResourceScope item, CoreContext context) {
        item.setIsActive(false);
        item = map(item, context.getUserId(), ActionEnum.DELETE);
        profileResourceScopeRepository.save(item);
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        ProfileResourceScope item = findById(id, context);
        if (item != null) {
            delete(item, context);
        }
    }

    @Override
    public ProfileResourceScope findById(UUID id, CoreContext context) {
        return profileResourceScopeRepository.findById(id).orElse(null);
    }

    @Override
    public List<ProfileResourceScope> findByProfile(UUID profileId, CoreContext context) {
        return profileResourceScopeRepository.findByProfileIdAndIsActiveTrue(profileId);
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        ProfileResourceScope found = findById(id, context);
        if (found != null) {
            profileResourceScopeRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public ProfileResourceScope setActive(UUID id, boolean active, CoreContext context) {
        ProfileResourceScope found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "ProfileResourceScope not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return profileResourceScopeRepository.save(found);
    }
}
