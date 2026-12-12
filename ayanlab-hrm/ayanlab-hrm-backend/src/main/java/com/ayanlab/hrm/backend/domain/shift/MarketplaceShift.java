package com.ayanlab.hrm.backend.domain.shift;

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
@Table(name = "MarketplaceShift")
public class MarketplaceShift extends DomainEntity {

    @Column(name = "employerId")
    private UUID employerId;

    @Column(name = "positionId")
    private UUID positionId;

    @Column(name = "locationId")
    private UUID locationId;

    @Column(name = "startsAt")
    private Instant startsAt;

    @Column(name = "endsAt")
    private Instant endsAt;

    @Column(name = "hourlyCents")
    private Long hourlyCents;

    @Column(name = "totalCents")
    private Long totalCents;

    /** single | long_term | interview | anywhere | paid_backup */
    @Column(name = "shiftType")
    private String shiftType = "single";

    /** draft | pending_review | published | filled | cancelled | closed */
    private String status = "draft";

    @Column(name = "requiresApproval")
    private boolean requiresApproval;

    @Column(name = "capacity")
    private int capacity = 1;

    /** manual | auto_matching | selected_workers */
    @Column(name = "hiringMode")
    private String hiringMode = "manual";

    @Column(name = "stopHiring")
    private boolean stopHiring;

    @Column(name = "cancelPolicyId")
    private UUID cancelPolicyId;

    @Column(columnDefinition = "text")
    private String title;

    /** Accumulated employer trust delta (e.g. −0.1 per late cancel). */
    @Column(name = "employerTrustScore")
    private Double employerTrustScore = 5.0;

    @Column(name = "cancelReason")
    private String cancelReason;
}
