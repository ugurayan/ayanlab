package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.entity.Permission;

import java.util.List;

/**
 * Contract (interface) for Permission operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface IPermissionService extends IBaseService<Permission> {

    List<Permission> findAll(String appCode, boolean includeInactive, CoreContext context);
}

