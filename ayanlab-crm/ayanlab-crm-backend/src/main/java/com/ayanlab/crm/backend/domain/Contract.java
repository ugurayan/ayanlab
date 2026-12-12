package com.ayanlab.crm.backend.domain;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_contract")
public class Contract extends CrmBaseEntity {

    @Column(nullable=false, length = 200)
    private String title;

    @Column(nullable=false, length = 20)
    private String status = "DRAFT";

    private UUID companyId;

    private UUID contactId;

    private LocalDate startDate;

    private LocalDate endDate;

    @Column(precision = 14, scale = 2)
    private BigDecimal value;

    @Column(length = 3)
    private String currency = "USD";

    @Column(columnDefinition = "text")
    private String notes;

}
