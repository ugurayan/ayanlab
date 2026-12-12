package com.ayanlab.hrm.backend.domain.matching;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.time.Instant;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

/** One offer of a shift to one worker. Status: offered | accepted | declined | expired | lost. */
@Getter
@Setter
@Entity
@Table(name = "ShiftOffer")
public class ShiftOffer extends DomainEntity {

    public static final String OFFERED = "offered";
    public static final String ACCEPTED = "accepted";
    public static final String DECLINED = "declined";
    public static final String EXPIRED = "expired";
    public static final String LOST = "lost";

    @Column(name = "shiftId", nullable = false)
    private UUID shiftId;

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(name = "round", nullable = false)
    private int round;

    @Column(name = "status", nullable = false)
    private String status = OFFERED;

    @Column(name = "offeredAt", nullable = false)
    private Instant offeredAt;

    @Column(name = "expiresAt", nullable = false)
    private Instant expiresAt;

    @Column(name = "respondedAt")
    private Instant respondedAt;

    public boolean isOutstanding(Instant now) {
        return OFFERED.equals(status) && expiresAt.isAfter(now);
    }
}
