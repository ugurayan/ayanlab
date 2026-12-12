package com.ayanlab.hrm.backend.domain.review;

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
@Table(name = "ReviewItem")
public class ReviewItemEntity extends DomainEntity {

    @Column(name = "itemType", nullable = false)
    private String itemType;

    @Column(name = "subjectUserId")
    private UUID subjectUserId;

    @Column(name = "payloadKey")
    private String payloadKey;

    @Column(nullable = false)
    private String status = "queued";

    private int priority = 1;

    @Column(name = "assignedTo")
    private UUID assignedTo;

    @Column(name = "slaDueAt")
    private Instant slaDueAt;

    @Column(name = "decidedAt")
    private Instant decidedAt;

    @Column(name = "refEntityId")
    private UUID refEntityId;
}
