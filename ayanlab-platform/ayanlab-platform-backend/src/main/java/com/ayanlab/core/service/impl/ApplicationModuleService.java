package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.ApplicationModule;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.ApplicationModuleRepository;
import com.ayanlab.core.service.IApplicationModuleService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for application-to-module links.
 * Business logic for application-to-module links: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class ApplicationModuleService implements IApplicationModuleService {

    private final ApplicationModuleRepository applicationModuleRepository;

    @Override
    @Transactional
    public ApplicationModule create(ApplicationModule item, CoreContext context) {
        if (item.getAppId() == null) {
            item.setAppId(context.getAppId());
        }
        if (item.getModuleId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "moduleId required");
        }
        if (applicationModuleRepository.existsByAppIdAndModuleId(item.getAppId(), item.getModuleId())) {
            throw new CoreException("CONFLICT", "ApplicationModule already exists");
        }
        item = map(item, context.getUserId(), ActionEnum.CREATE);
        return applicationModuleRepository.save(item);
    }

    @Override
    @Transactional
    public ApplicationModule update(ApplicationModule item, CoreContext context) {
        if (item.getId() == null) {
            throw new CoreException("INVALID_ARGUMENT", "ApplicationModule id required");
        }
        if (!applicationModuleRepository.existsById(item.getId())) {
            throw new CoreException("NOT_FOUND", "ApplicationModule not found");
        }
        item = map(item, context.getUserId(), ActionEnum.UPDATE);
        return applicationModuleRepository.save(item);
    }

    @Override
    @Transactional
    public void delete(ApplicationModule item, CoreContext context) {
        item.setIsActive(false);
        item = map(item, context.getUserId(), ActionEnum.DELETE);
        applicationModuleRepository.save(item);
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        ApplicationModule item = findById(id, context);
        if (item != null) {
            delete(item, context);
        }
    }

    @Override
    public ApplicationModule findById(UUID id, CoreContext context) {
        return applicationModuleRepository.findById(id).orElse(null);
    }

    @Override
    public List<ApplicationModule> list(UUID appId, boolean includeInactive, CoreContext context) {
        if (appId != null) {
            return includeInactive
                    ? applicationModuleRepository.findByAppId(appId)
                    : applicationModuleRepository.findByAppIdAndIsActiveTrue(appId);
        }
        return includeInactive
                ? applicationModuleRepository.findAll()
                : applicationModuleRepository.findByIsActiveTrue();
    }

    @Override
    @Transactional
    public void hardDeleteById(UUID id, CoreContext context) {
        ApplicationModule found = findById(id, context);
        if (found != null) {
            applicationModuleRepository.delete(found);
        }
    }

    @Override
    @Transactional
    public ApplicationModule setActive(UUID id, boolean active, CoreContext context) {
        ApplicationModule found = findById(id, context);
        if (found == null) {
            throw new CoreException("NOT_FOUND", "ApplicationModule not found");
        }
        found.setIsActive(active);
        found = map(found, context.getUserId(), ActionEnum.UPDATE);
        found.setIsActive(active);
        return applicationModuleRepository.save(found);
    }
}
