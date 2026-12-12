package com.ayanlab.hrm.backend.domain.employer;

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
        name = "FavoriteWorker",
        uniqueConstraints = @UniqueConstraint(columnNames = {"employerId", "workerId"}))
public class FavoriteWorkerEntity extends DomainEntity {

    @Column(name = "employerId", nullable = false)
    private UUID employerId;

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    private String role;

    private Double rating;

    private boolean eligible = true;

    private boolean invited;
}
