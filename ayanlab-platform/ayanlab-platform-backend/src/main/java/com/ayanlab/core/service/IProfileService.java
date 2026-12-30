package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.response.PagedResponse;
import com.ayanlab.core.entity.UserProfile;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for Profile operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface IProfileService extends IBaseService<UserProfile> {

    List<UserProfile> findByApp(UUID appId, CoreContext context);

    List<UserProfile> findByUser(UUID userId, CoreContext context);

    List<UserProfile> findByOrganization(UUID organizationId, UUID appId, CoreContext context);
}

