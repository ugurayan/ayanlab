package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_lookup")
public class LookupValue extends CrmBaseEntity {

    @Column(nullable=false, length = 40)
    private String kind;

    @Column(nullable=false, length = 60)
    private String code;

    @Column(nullable=false, length = 120)
    private String label;

    private Integer sortOrder = 0;

    private Boolean active = true;

}
