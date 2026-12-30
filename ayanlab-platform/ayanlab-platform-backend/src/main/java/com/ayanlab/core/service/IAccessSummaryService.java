package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.dto.response.AccessSummary;
import com.ayanlab.core.entity.UserProfile;

import java.util.UUID;

/**
 * Contract (interface) for AccessSummary operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface IAccessSummaryService {
    AccessSummary buildForProfile(UUID profileId, CoreContext context);

    AccessSummary build(EffectiveAuthorization authorization, UserProfile profile, String orgCodeHint);
}
