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

/** One shipment / split of a customer or supplier order (Teamgram: "Open split orders", "Fulfilled split orders"). */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_order_fulfillment")
public class OrderFulfillment extends CrmBaseEntity {

    @Column(nullable = false)
    private UUID orderId;

    /** OPEN, FULFILLED or CANCELLED. */
    @Column(nullable = false, length = 20)
    private String status = "OPEN";

    private LocalDate scheduledDate;

    private Instant fulfilledAt;

    @Column(columnDefinition = "text")
    private String notes;
}
