package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** A named set of CRM modules. Members assigned to a profile only see the modules listed here. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_access_profile")
public class AccessProfile extends CrmBaseEntity {

    @Column(nullable = false, length = 120)
    private String name;

    @Column(length = 500)
    private String description;

    /** Comma separated module keys, e.g. "contacts,companies,quotes". */
    @Column(nullable = false, length = 1000)
    private String modules = "";
}
