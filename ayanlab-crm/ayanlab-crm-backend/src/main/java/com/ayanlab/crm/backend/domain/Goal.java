package com.ayanlab.crm.backend.domain;

import java.math.BigDecimal;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_goal")
public class Goal extends CrmBaseEntity {

    @Column(nullable=false, length = 200)
    private String name;

    @Column(nullable=false, length = 30)
    private String metric;

    @Column(precision = 14, scale = 2)
    private BigDecimal target;

    @Column(nullable=false, length = 20)
    private String period;

    private Boolean active = true;

}
