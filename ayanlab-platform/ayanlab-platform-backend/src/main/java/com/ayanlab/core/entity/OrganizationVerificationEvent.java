package com.ayanlab.core.entity;

import com.ayanlab.core.enums.OrganizationVerificationStatus;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.UUID;

/**
 * Audit row for every organisation approval state change: who moved it, from which state, and why.
 *
 * @createdDate 2026-12-21
 */
@Entity
@Table(name = "OrganizationVerificationEvent", schema = "core")
@Getter
@Setter
@NoArgsConstructor
public class OrganizationVerificationEvent extends BaseEntity {

    @Column(nullable = false, name = "orgId")
    private UUID orgId;

    @Enumerated(EnumType.STRING)
    @Column(name = "fromStatus", length = 32)
    private OrganizationVerificationStatus fromStatus;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "toStatus", length = 32)
    private OrganizationVerificationStatus toStatus;

    @Column(name = "actorId")
    private UUID actorId;

    @Column(name = "note", length = 1000)
    private String note;
}
