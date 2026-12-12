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

    @Column(nullable=false)
    private UUID formId;

    @Column(columnDefinition = "text")
    private String payloadJson;

    private UUID submittedByProfileId;

}
