package com.ayanlab.hrm.backend.domain.position;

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
        name = "WorkerPositionAccess",
        uniqueConstraints = @UniqueConstraint(columnNames = {"workerId", "positionId"}))
public class WorkerPositionAccess extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(name = "positionId", nullable = false)
    private UUID positionId;

    /**
     * available | applied | in_review | eligible | not_eligible | needs_more_info
     */
    @Column(nullable = false)
    private String state = "available";

    @Column(name = "reasonCode")
    private String reasonCode;
}
