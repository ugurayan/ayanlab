package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.util.UUID;
import com.ayanlab.crm.backend.domain.CrmEnums.*;

/** Approval decision on a form submission (Teamgram form settings: "Approval required" / "Must be approved first"). */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_form_approval")
public class FormApproval extends CrmBaseEntity {

    @Column(nullable = false)
    private UUID submissionId;

    private UUID approverProfileId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private ApprovalStatus status = ApprovalStatus.PENDING;

    private Instant decidedAt;

    @Column(columnDefinition = "text")
    private String comment;
}
