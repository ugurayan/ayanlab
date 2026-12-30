package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.response.PagedResponse;
import com.ayanlab.core.entity.Organization;

import java.util.UUID;

/**
 * Contract (interface) for Organization operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface IOrganizationService extends IBaseService<Organization> {
    PagedResponse<Organization> findAll(int page, int size, CoreContext context);

    PagedResponse<Organization> findAll(int page, int size, UUID appId, String code, String name, CoreContext context);
}
