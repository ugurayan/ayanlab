package com.ayanlab.hrm.backend.domain.job;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(
        name = "MarketplaceJobApplication",
        uniqueConstraints = @UniqueConstraint(columnNames = {"jobId", "workerId"}))
public class MarketplaceJobApplication extends DomainEntity {

    @Column(name = "jobId", nullable = false)
    private UUID jobId;

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    /** applied | interviewing | offered | rejected | withdrawn */
    private String status = "applied";

    @Column(name = "easyApply")
    private boolean easyApply;
}
