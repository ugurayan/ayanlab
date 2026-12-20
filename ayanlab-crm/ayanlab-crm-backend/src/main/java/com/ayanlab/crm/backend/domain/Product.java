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
@Table(name = "crm_product")
public class Product extends CrmBaseEntity {

    /** Purchase cost, excl. tax (Teamgram: Unit cost). */

    @Column(precision = 14, scale = 2) private BigDecimal unitCost = BigDecimal.ZERO;

    @Column(length = 3) private String costCurrency = "USD";

    @Column(length = 60)
    private String sku;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(length = 120)
    private String brand;

    @Column(length = 120)
    private String model;

    /** Unit of measure, e.g. pcs, m2, hour. */
    @Column(length = 40)
    private String measurementUnit;

    /** Optional product category (crm_product_category). */
    private UUID categoryId;

    /** Product image stored as a record attachment (RecordType PRODUCT). */
    private UUID imageAttachmentId;

    @Column(precision = 14, scale = 2)
    private BigDecimal unitPrice = BigDecimal.ZERO;

    @Column(length = 3)
    private String currency = "USD";

    @Column(precision = 5, scale = 2)
    private BigDecimal taxRate = BigDecimal.ZERO;

    @Column(columnDefinition = "text")
    private String description;

    private Boolean active = true;
}
