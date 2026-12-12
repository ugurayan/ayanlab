package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.time.Instant;
import java.util.UUID;

/** Common columns: tenant (org), owner profile, audit fields and optimistic-lock version. */
@Getter
@Setter
@MappedSuperclass
public abstract class CrmBaseEntity {
    @Id
    private UUID id = UUID.randomUUID();

    @Column(nullable = false)
    private UUID orgId;

    private UUID ownerProfileId;

    @Column(nullable = false, updatable = false)
    private Instant createdAt = Instant.now();

    @Column(nullable = false)
    private Instant updatedAt = Instant.now();

    private UUID createdBy;
    private UUID updatedBy;

    @Version
    private Long version;

    @PreUpdate
    void touchUpdatedAt() {
        this.updatedAt = Instant.now();
    }
}
