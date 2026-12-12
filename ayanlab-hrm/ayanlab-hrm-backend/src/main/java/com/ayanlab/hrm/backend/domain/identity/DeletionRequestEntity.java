package com.ayanlab.hrm.backend.domain.identity;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.time.Instant;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "AccountDeletionRequest")
public class DeletionRequestEntity extends DomainEntity {

    @Column(name = "userId", nullable = false)
    private UUID userId;

    /** pending | processing | completed | cancelled */
    private String status = "pending";

    @Column(name = "requestedAt")
    private Instant requestedAt;

    @Column(name = "processedAt")
    private Instant processedAt;
}
