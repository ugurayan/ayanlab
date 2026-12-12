package com.ayanlab.hrm.backend.domain.employer;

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
@Table(name = "EmployerVerification")
public class EmployerVerificationEntity extends DomainEntity {

    @Column(name = "orgId")
    private UUID orgId;

    @Column(name = "companyName", nullable = false)
    private String companyName;

    @Column(name = "taxId")
    private String taxId;

    @Column(name = "contactEmail")
    private String contactEmail;

    @Column(name = "documentKey")
    private String documentKey;

    /** pending | in_review | approved | rejected | needs_info */
    private String status = "pending";

    @Column(name = "submittedBy")
    private UUID submittedBy;

    @Column(name = "reviewItemId")
    private UUID reviewItemId;
}
