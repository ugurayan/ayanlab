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

/** Draft invoice or order pushed to an accounting/ERP integration (Teamgram: Current accounts integrations). */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_invoice_draft")
public class InvoiceDraft extends CrmBaseEntity {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private DocumentType documentType;

    @Column(nullable = false)
    private UUID documentId;

    /** Provider key, e.g. LOGO_BULUT, PARASUT, MIKRO, QUICKBOOKS. */
    @Column(nullable = false, length = 40)
    private String provider;

    /** Identifier of the draft in the external system. */
    @Column(length = 120)
    private String externalId;

    @Column(nullable = false, length = 20)
    private String status = "DRAFT";

    @Column(precision = 14, scale = 2)
    private BigDecimal total;

    @Column(length = 3)
    private String currency = "USD";

    private Instant pushedAt;
}
