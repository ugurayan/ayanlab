package com.ayanlab.hrm.backend.domain.profile;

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
        name = "ProfileJobRole",
        uniqueConstraints = @UniqueConstraint(
                name = "UK_ProfileJobRole_profile_jobRole",
                columnNames = {"profileId", "jobRoleId"}))
public class ProfileJobRoleEntity extends DomainEntity {

    @Column(name = "profileId", nullable = false)
    private UUID profileId;

    @Column(name = "jobRoleId", nullable = false)
    private UUID jobRoleId;

    /** Optional industry / category id from signup. */
    @Column(name = "industryId")
    private UUID industryId;
}
