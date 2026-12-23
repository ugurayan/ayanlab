package com.ayanlab.core.entity;

import com.ayanlab.core.enums.MembershipRole;
import com.ayanlab.core.enums.MembershipStatus;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;
import java.util.UUID;

/**
 * A user's link to an organisation. REQUESTED rows are join requests waiting for the organisation's admin.
 *
 * @createdDate 2026-12-21
 */
@Entity
@Table(name = "OrganizationMembership", schema = "core",
        uniqueConstraints = @UniqueConstraint(columnNames = {"userId", "orgId"}))
@Getter
@Setter
@NoArgsConstructor
public class OrganizationMembership extends BaseEntity {

    @Column(nullable = false, name = "userId")
    private UUID userId;

    @Column(nullable = false, name = "orgId")
    private UUID orgId;

    /** App the request was made from; the organisation is attached to this app's profile on approval. */
    @Column(name = "appId")
    private UUID appId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "role", length = 32)
    private MembershipRole role = MembershipRole.MEMBER;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "status", length = 32)
    private MembershipStatus status = MembershipStatus.REQUESTED;

    @Column(name = "requestMessage", length = 1000)
    private String requestMessage;

    @Column(name = "decidedBy")
    private UUID decidedBy;

    @Column(name = "decidedAt")
    private Instant decidedAt;

    /** When the user accepted the sign-up agreements through this link (join request or organisation profile). */
    @Column(name = "agreementsAcceptedAt")
    private Instant agreementsAcceptedAt;
}
