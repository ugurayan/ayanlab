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
@Table(name = "crm_sales_order")
public class SalesOrder extends CrmBaseEntity {

    @Column private UUID contactId;

    @Column private UUID opportunityId;

    @Column(columnDefinition = "text") private String openingText;

    @Column(columnDefinition = "text") private String closingText;

    @Column private LocalDate scheduledFulfillmentDate;

    /** PENDING, PROCESSING or SHIPPED (Teamgram order stage). */

    @Column(length = 20) private String fulfillmentStage = "PENDING";

    @Column(nullable = false, length = 40)
    private String orderNumber;

    @Enumerated(EnumType.STRING)
    private OrderDirection direction = OrderDirection.CUSTOMER;

    @Enumerated(EnumType.STRING)
    private OrderStatus status = OrderStatus.NEW;

    private UUID companyId;

    private UUID quoteId;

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

    private LocalDate orderDate;

    private LocalDate dueDate;

    @Column(columnDefinition = "text")
    private String notes;
}
