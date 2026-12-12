package com.ayanlab.hrm.backend.domain.shift;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import java.time.Instant;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(
        name = "MarketplaceBooking",
        uniqueConstraints = @UniqueConstraint(columnNames = {"shiftId", "workerId"}))
public class MarketplaceBooking extends DomainEntity {

    @Column(name = "shiftId", nullable = false)
    private UUID shiftId;

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    /**
     * pending_employer | booked | checked_in | completed | cancelled_by_worker |
     * cancelled_by_employer | no_show | declined
     */
    private String status = "booked";

    @Column(name = "cancelledAt")
    private Instant cancelledAt;

    @Column(name = "priorityPenalty")
    private boolean priorityPenalty;

    @Column(name = "declineReason")
    private String declineReason;

    @Column(name = "declineNote", columnDefinition = "text")
    private String declineNote;

    @Column(name = "checkedInAt")
    private Instant checkedInAt;

    @Column(name = "completedAt")
    private Instant completedAt;

    /** 1–5 employer rating after completed (optional). */
    @Column(name = "employerRating")
    private Integer employerRating;

    @Column(name = "employerRatingNote", columnDefinition = "text")
    private String employerRatingNote;
}
