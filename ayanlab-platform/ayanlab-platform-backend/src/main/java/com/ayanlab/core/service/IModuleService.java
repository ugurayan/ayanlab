package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.response.PagedResponse;
import com.ayanlab.core.entity.Module;

import java.util.UUID;

/**
 * Contract (interface) for Module operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface IModuleService extends IBaseService<Module> {
    PagedResponse<Module> findAll(int page, int size, CoreContext context);

    PagedResponse<Module> findAll(int page, int size, UUID appId, String code, String name, CoreContext context);
}
