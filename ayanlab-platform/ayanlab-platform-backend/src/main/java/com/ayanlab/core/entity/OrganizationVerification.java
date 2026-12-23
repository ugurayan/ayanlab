package com.ayanlab.core.entity;

import com.ayanlab.core.enums.OrganizationVerificationStatus;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;
import java.util.UUID;

/**
 * Current approval state of one organisation. The history of changes is kept in OrganizationVerificationEvent.
 *
 * @createdDate 2026-12-21
 */
@Entity
@Table(name = "OrganizationVerification", schema = "core",
        uniqueConstraints = @UniqueConstraint(columnNames = {"orgId"}))
@Getter
@Setter
@NoArgsConstructor
public class OrganizationVerification extends BaseEntity {

    @Column(nullable = false, name = "orgId")
    private UUID orgId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "status", length = 32)
    private OrganizationVerificationStatus status = OrganizationVerificationStatus.DRAFT;

    @Column(name = "decidedBy")
    private UUID decidedBy;

    @Column(name = "decidedAt")
    private Instant decidedAt;

    @Column(name = "decisionNote", length = 1000)
    private String decisionNote;
}
