package com.ayanlab.hrm.backend.domain.attire;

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
@Table(name = "AttireSubmission")
public class AttireSubmissionEntity extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(name = "attireTypeId", nullable = false)
    private UUID attireTypeId;

    @Column(name = "photoKey")
    private String photoKey;

    /** submitted | in_review | approved | rejected */
    private String status = "submitted";
}
