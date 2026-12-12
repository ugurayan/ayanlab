package com.ayanlab.hrm.backend.domain.review;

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
@Table(name = "ReviewDecision")
public class ReviewDecisionEntity extends DomainEntity {

    @Column(name = "reviewItemId", nullable = false)
    private UUID reviewItemId;

    @Column(name = "reviewerId")
    private UUID reviewerId;

    @Column(nullable = false)
    private String decision;

    @Column(name = "reasonCode")
    private String reasonCode;

    @Column(columnDefinition = "text")
    private String note;
}
