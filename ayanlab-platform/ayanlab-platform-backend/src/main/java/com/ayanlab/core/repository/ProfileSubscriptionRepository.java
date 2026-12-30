package com.ayanlab.core.repository;

import com.ayanlab.core.enums.SubscriptionStatusEnum;
import com.ayanlab.core.entity.ProfileSubscription;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for profile subscriptions. Lists a profile's subscriptions (optionally by status), newest
 * first, and finds the latest one whose status is in a given set.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface ProfileSubscriptionRepository extends JpaRepository<ProfileSubscription, UUID> {

    List<ProfileSubscription> findByProfileIdOrderByStartedAtDesc(UUID profileId);

    List<ProfileSubscription> findByProfileIdAndStatusOrderByStartedAtDesc(
        UUID profileId,
        SubscriptionStatusEnum status
    );

    Optional<ProfileSubscription> findFirstByProfileIdAndStatusInOrderByStartedAtDesc(
        UUID profileId,
        List<SubscriptionStatusEnum> statuses
    );
}
