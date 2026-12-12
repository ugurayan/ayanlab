package com.ayanlab.hrm.backend.domain.matching;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

/** Worker's home point and the radius (km) they are willing to travel. One row per profile. */
@Getter
@Setter
@Entity
@Table(
        name = "WorkerLocationPreference",
        uniqueConstraints = @UniqueConstraint(name = "UK_WorkerLocationPreference_profile", columnNames = "profileId"))
public class WorkerLocationPreference extends DomainEntity {

    @Column(name = "profileId", nullable = false)
    private UUID profileId;

    /** Platform user id; bookings and offers are keyed by this. */
    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(name = "latitude", nullable = false)
    private double latitude;

    @Column(name = "longitude", nullable = false)
    private double longitude;

    @Column(name = "radiusKm", nullable = false)
    private double radiusKm;
}
