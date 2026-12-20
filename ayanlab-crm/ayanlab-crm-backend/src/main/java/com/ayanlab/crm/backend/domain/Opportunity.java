package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.util.UUID;
import com.ayanlab.crm.backend.domain.CrmEnums.*;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_opportunity")
public class Opportunity extends CrmBaseEntity {

    /** Start date of the opportunity (Teamgram: Start date). */

    @Column private LocalDate startDate;

    /** Related contacts/companies and products are stored in RecordLink. */

    @Column(nullable = false, length = 200)
    private String name;

    private UUID companyId;

    private UUID contactId;

    @Column(precision = 14, scale = 2)
    private BigDecimal expectedAmount = BigDecimal.ZERO;

    @Column(length = 3)
    private String currency = "USD";

    @Enumerated(EnumType.STRING)
    private OpportunityStatus status = OpportunityStatus.OPEN;

    @Column(length = 60)
    private String stage = "Lead";

    private Integer probability = 10;

    private LocalDate expectedCloseDate;

    @Column(columnDefinition = "text")
    private String details;
}
