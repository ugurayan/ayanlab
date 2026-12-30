package com.ayanlab.core.service;

import com.ayanlab.core.dto.SubscriptionDtos;
import com.ayanlab.core.dto.request.StartProfileSubscriptionRequest;
import com.ayanlab.core.entity.ProfileSubscription;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Contract (interface) for ProfileSubscription operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface IProfileSubscriptionService extends IBaseService<ProfileSubscription> {

    List<ProfileSubscription> listByProfile(UUID profileId);

    Optional<ProfileSubscription> findActiveForProfile(UUID profileId);

    SubscriptionDtos.ProfileSubscriptionView start(StartProfileSubscriptionRequest request);
}
