package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_email_template")
public class EmailTemplate extends CrmBaseEntity {

    @Column(nullable=false, length = 200)
    private String name;

    @Column(length = 300)
    private String subject;

    @Column(columnDefinition = "text")
    private String body;

}
