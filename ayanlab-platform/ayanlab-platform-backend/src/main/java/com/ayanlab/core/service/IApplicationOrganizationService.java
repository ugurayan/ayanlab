package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.entity.ApplicationOrganization;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for ApplicationOrganization operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public interface IApplicationOrganizationService extends IBaseService<ApplicationOrganization> {

    List<ApplicationOrganization> list(UUID appId, boolean includeInactive, CoreContext context);
}
