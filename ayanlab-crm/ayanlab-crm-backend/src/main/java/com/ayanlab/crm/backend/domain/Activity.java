package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_activity")
public class Activity extends CrmBaseEntity {

    @Column(nullable=false, length = 200)
    private String subject;

    @Column(nullable=false, length = 20)
    private String kind;

    @Column(nullable=false, length = 20)
    private String status = "OPEN";

    private Instant dueAt;

    private UUID assigneeProfileId;

    @Column(length = 20)
    private String relatedType;

    private UUID relatedId;

    private Integer durationMinutes;

    @Column(columnDefinition = "text")
    private String notes;

}
