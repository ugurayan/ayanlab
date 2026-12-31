package com.ayanlab.core.repository;

import com.ayanlab.core.entity.OrganizationSubscription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for organisation subscriptions. Lists an organisation's subscriptions, newest first.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface OrganizationSubscriptionRepository extends JpaRepository<OrganizationSubscription, UUID> {
    List<OrganizationSubscription> findByOrganizationIdOrderByStartedAtDesc(UUID organizationId);

    List<OrganizationSubscription> findByOrganizationIdAndAppIdOrderByStartedAtDesc(UUID organizationId, UUID appId);
}
