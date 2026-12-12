package com.ayanlab.hrm.backend.service.impl;

import com.ayanlab.hrm.backend.entity.JobRole;
import com.ayanlab.hrm.backend.repository.JobRoleRepository;
import com.ayanlab.hrm.backend.service.JobRoleService;
import com.ayanlab.hrm.backend.service.platform.HrmPlatformAuthorizationService;
import com.ayanlab.hrm.backend.util.HrmProfileContextSupport;
import com.ayanlab.core.dto.CoreContext;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;


@Service
@RequiredArgsConstructor
public class JobRoleServiceImpl implements JobRoleService {

    private static final String PERM_READ = "hrm:job_roles:read";
    private static final String PERM_CREATE = "hrm:job_roles:create";
    private static final String PERM_UPDATE = "hrm:job_roles:update";
    private static final String PERM_DELETE = "hrm:job_roles:delete";

    private final JobRoleRepository repository;
    private final HrmPlatformAuthorizationService platformAuthorization;


    @Override
    public List<JobRole> findAll(CoreContext context) {
        // Public catalog for signup wizard (anonymous). Mutating ops still require permission.
        return repository.findAll();
    }

    @Override
    public JobRole findById(UUID id, CoreContext context) {
        platformAuthorization.requirePermission(context, PERM_READ);
        JobRole row = repository
                .findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "JobRole not found"));
        HrmProfileContextSupport.assertReadable(row, context);
        return row;
    }

    @Override
    @Transactional
    public JobRole create(JobRole body, CoreContext context) {
        platformAuthorization.requirePermission(context, PERM_CREATE);
        if (body.getId() == null) {
            body.setId(UUID.randomUUID());
        }
        HrmProfileContextSupport.stampFromContext(body, context);
        return repository.save(body);
    }

    @Override
    @Transactional
    public JobRole update(JobRole body, CoreContext context) {
        platformAuthorization.requirePermission(context, PERM_UPDATE);
        JobRole existing = repository
                .findById(body.getId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "JobRole not found"));
        HrmProfileContextSupport.assertReadable(existing, context);
        HrmProfileContextSupport.stampFromContext(body, context);
        return repository.save(body);
    }

    @Override
    @Transactional
    public void deleteById(UUID id, CoreContext context) {
        platformAuthorization.requirePermission(context, PERM_DELETE);
        JobRole existing = repository
                .findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "JobRole not found"));
        HrmProfileContextSupport.assertReadable(existing, context);
        repository.deleteById(id);
    }
}
