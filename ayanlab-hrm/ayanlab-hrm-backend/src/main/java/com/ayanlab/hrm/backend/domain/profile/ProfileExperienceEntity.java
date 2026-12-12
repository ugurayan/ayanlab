package com.ayanlab.hrm.backend.domain.profile;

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
@Table(name = "ProfileExperience")
public class ProfileExperienceEntity extends DomainEntity {

    @Column(name = "profileId", nullable = false)
    private UUID profileId;

    @Column(name = "jobRoleId")
    private UUID jobRoleId;

    private Integer years;
    private Integer months;
    private Integer days;

    @Column(columnDefinition = "text")
    private String notes;
}
