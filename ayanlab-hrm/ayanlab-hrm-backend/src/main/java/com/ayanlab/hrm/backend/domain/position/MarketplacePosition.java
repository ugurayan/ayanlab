package com.ayanlab.hrm.backend.domain.position;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "MarketplacePosition")
public class MarketplacePosition extends DomainEntity {

    @Column(nullable = false)
    private String name;

    private String category;

    @Column(name = "avgHourlyCents")
    private Long avgHourlyCents;

    @Column(name = "isActive")
    private boolean active = true;

    /**
     * Job definition: the worker's job profile must include this role to see or apply to
     * the position. Null = open to any profile (no job-profile gate).
     */
    @Column(name = "jobRoleId")
    private UUID jobRoleId;
}
