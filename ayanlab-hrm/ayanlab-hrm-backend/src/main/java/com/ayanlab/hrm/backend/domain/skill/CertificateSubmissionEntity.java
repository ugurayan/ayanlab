package com.ayanlab.hrm.backend.domain.skill;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.time.LocalDate;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "CertificateSubmission")
public class CertificateSubmissionEntity extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    private String type;
    private String issuer;

    @Column(name = "documentKey")
    private String documentKey;

    /** pending | approved | rejected | expired */
    private String status = "pending";

    @Column(name = "expiresOn")
    private LocalDate expiresOn;
}
