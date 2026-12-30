package com.ayanlab.core.service;

import com.ayanlab.core.dto.SubscriptionDtos;
import com.ayanlab.core.dto.request.StartOrganizationSubscriptionRequest;
import com.ayanlab.core.dto.request.StartUserSubscriptionRequest;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for Subscription operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface ISubscriptionService {

    List<SubscriptionDtos.SubscriptionPlanView> listCatalog(UUID appId);

    List<SubscriptionDtos.ProfileSubscriptionView> listProfileSubscriptions(UUID profileId);

    List<SubscriptionDtos.UserSubscriptionView> listUserSubscriptions(UUID userId, UUID appId);

    SubscriptionDtos.UserSubscriptionView startUserSubscription(UUID userId, StartUserSubscriptionRequest request);

    List<SubscriptionDtos.OrganizationSubscriptionView> listOrganizationSubscriptions(UUID organizationId);

    SubscriptionDtos.OrganizationSubscriptionView startOrganizationSubscription(
        UUID organizationId,
        StartOrganizationSubscriptionRequest request
    );
}
