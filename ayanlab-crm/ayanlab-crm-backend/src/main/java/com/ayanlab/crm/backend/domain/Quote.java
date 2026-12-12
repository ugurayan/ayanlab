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
@Table(name = "crm_quote")
public class Quote extends CrmBaseEntity {

    @Column(nullable = false, length = 40)
    private String quoteNumber;

    @Column(length = 200)
    private String subject;

    private UUID companyId;

    private UUID contactId;

    private UUID opportunityId;

    @Enumerated(EnumType.STRING)
    private QuoteStatus status = QuoteStatus.DRAFT;

    private Boolean pricesIncludeTax = false;

    @Enumerated(EnumType.STRING)
    private DiscountType discountType = DiscountType.PERCENT;

    @Column(precision = 14, scale = 2)
    private BigDecimal discountValue = BigDecimal.ZERO;

    @Column(precision = 14, scale = 2)
    private BigDecimal subtotal = BigDecimal.ZERO;

    @Column(precision = 14, scale = 2)
    private BigDecimal discountAmount = BigDecimal.ZERO;

    @Column(precision = 14, scale = 2)
    private BigDecimal taxTotal = BigDecimal.ZERO;

    @Column(precision = 14, scale = 2)
    private BigDecimal total = BigDecimal.ZERO;

    @Column(length = 3)
    private String currency = "USD";

    private LocalDate validUntil;
}
