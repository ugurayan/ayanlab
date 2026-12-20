package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_form_template")
public class FormTemplate extends CrmBaseEntity {

    /** NONE, REQUIRED or MUST_BE_APPROVED_FIRST. */

    @Column(length = 30) private String approvalMode = "NONE";

    @Column(nullable=false, length = 200)
    private String name;

    @Column(length = 500)
    private String description;

    @Column(length = 60)
    private String category;

    @Column(columnDefinition = "text")
    private String fieldsJson;

    private Boolean published = true;

}
