package com.ayanlab.hrm.backend.domain.position;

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
@Table(name = "PositionRequirement")
public class PositionRequirement extends DomainEntity {

    @Column(name = "positionId", nullable = false)
    private UUID positionId;

    /** quiz | skill | certificate | attire | onboarding | verification */
    @Column(name = "requirementType", nullable = false)
    private String requirementType;

    @Column(name = "requirementRef")
    private UUID requirementRef;

    /** Text key for requirements without a catalog id, e.g. certificate type name ("TIPS"). */
    @Column(name = "requirementCode")
    private String requirementCode;

    @Column(name = "isRequired")
    private boolean required = true;

    private String label;
}
