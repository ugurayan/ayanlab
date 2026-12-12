package com.ayanlab.hrm.backend.domain.skill;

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
@Table(name = "SkillAssessment")
public class SkillAssessmentEntity extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(name = "skillId", nullable = false)
    private UUID skillId;

    /** phone | video */
    private String method;

    @Column(name = "mediaKey")
    private String mediaKey;

    /** submitted | in_review | approved | rejected */
    private String status = "submitted";

    @Column(name = "submittedAt")
    private Instant submittedAt;
}
