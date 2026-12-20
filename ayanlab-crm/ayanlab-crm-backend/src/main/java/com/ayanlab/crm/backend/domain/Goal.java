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

    /** COMPANY, DEPARTMENT or USER. */

    @Column(length = 20) private String scopeType = "COMPANY";

    @Column private java.util.UUID scopeId;

    @Column private java.time.LocalDate startDate;

    /** Comma-separated tag names that restrict the goal. */

    @Column(length = 500) private String tagFilter;

    /** ANY or ALL, applied to tagFilter. */

    @Column(length = 3) private String tagMode = "ALL";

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
