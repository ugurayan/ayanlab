package com.ayanlab.core.entity;

import com.ayanlab.core.enums.SubscriptionStatusEnum;
import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;
import java.util.UUID;

/**
 * Active or historical subscription bound to a {@link UserProfile}.
 */
@Entity
@Table(
    name = "ProfileSubscription",
    schema = "core",
    indexes = {
        @Index(name = "idx_profile_sub_profile", columnList = "profileId"),
        @Index(name = "idx_profile_sub_status", columnList = "profileId,status")
    }
)
/**
 * The subscription of one profile to a plan (for profile-level apps): plan and price, status, period,
 * trial end, cancellation and the provider's id.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProfileSubscription extends BaseEntity {

    @Column(nullable = false, name = "profileId")
    private UUID profileId;

    @Column(nullable = false, name = "subscriptionPlanId")
    private UUID subscriptionPlanId;

    /** Null for complimentary / free tiers without a priced SKU. */
    @Column(name = "subscriptionPlanPriceId")
    private UUID subscriptionPlanPriceId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "status")
    private SubscriptionStatusEnum status;

    @Column(nullable = false, name = "startedAt")
    private Instant startedAt;

    @Column(name = "currentPeriodStart")
    private Instant currentPeriodStart;

    @Column(name = "currentPeriodEnd")
    private Instant currentPeriodEnd;

    @Column(name = "trialEndsAt")
    private Instant trialEndsAt;

    @Column(name = "cancelledAt")
    private Instant cancelledAt;

    @Column(name = "autoRenew")
    @Builder.Default
    private Boolean autoRenew = true;

    /** App Store / Play / Stripe reference for server-side verification (future). */
    @Column(name = "externalSubscriptionId")
    private String externalSubscriptionId;
}
