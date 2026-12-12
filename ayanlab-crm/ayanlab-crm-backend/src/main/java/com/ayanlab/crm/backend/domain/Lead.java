package com.ayanlab.crm.backend.domain;

import java.math.BigDecimal;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_lead")
public class Lead extends CrmBaseEntity {

    @Column(nullable=false, length = 200)
    private String name;

    @Column(length = 200)
    private String companyName;

    @Column(length = 200)
    private String contactName;

    @Column(length = 200)
    private String email;

    @Column(length = 60)
    private String phone;

    @Column(length = 40)
    private String source;

    @Column(nullable=false, length = 20)
    private String status = "NEW";

    @Column(length = 10)
    private String rating;

    @Column(length = 80)
    private String industry;

    @Column(length = 80)
    private String region;

    @Column(precision = 14, scale = 2)
    private BigDecimal estimatedValue;

    @Column(length = 3)
    private String currency = "USD";

    @Column(length = 80)
    private String lossReason;

    private UUID companyId;

    private UUID convertedOpportunityId;

    @Column(columnDefinition = "text")
    private String description;

}
