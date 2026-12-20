package com.ayanlab.crm.backend.domain;

import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_form_submission")
public class FormSubmission extends CrmBaseEntity {

    /** PENDING, APPROVED or REJECTED when the form requires approval; null otherwise. */

    @Column(length = 20) private String approvalStatus;

    @Column(nullable=false)
    private UUID formId;

    @Column(columnDefinition = "text")
    private String payloadJson;

    private UUID submittedByProfileId;

}
