package com.ayanlab.core.entity;

import com.ayanlab.core.authz.AuthzChangeListener;

import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;
import java.util.UUID;

@Entity
@EntityListeners(AuthzChangeListener.class)
@Table(
    name = "ProfilePolicyGroup",
    schema = "core",
    uniqueConstraints = @UniqueConstraint(columnNames = {"profileId", "policyGroupId"}),
    indexes = @Index(name = "idx_profile_policy_group_profile", columnList = "profileId")
)
/**
 * Gives a profile a policy group, with the date granted, who granted it and an optional expiry.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProfilePolicyGroup extends BaseEntity {

    @Column(nullable = false, name = "profileId")
    private UUID profileId;

    @Column(nullable = false, name = "policyGroupId")
    private UUID policyGroupId;

    @Column(name = "grantedAt")
    private Instant grantedAt;

    @Column(name = "grantedBy")
    private UUID grantedBy;

    @Column(name = "expiresAt")
    private Instant expiresAt;
}
