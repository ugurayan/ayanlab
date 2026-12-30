package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "supplier")
@Getter
@Setter
@NoArgsConstructor
public class Supplier {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String name;
    @Column(name = "company_name", length = 200)
    private String companyName;
    @Column(name = "supplier_type", nullable = false, length = 12)
    private String supplierType = "BUSINESS";
    @Column(name = "tax_id", length = 9)
    private String taxId;
    /** Bireysel tedarikçi SSN'inin yalnızca son 4 hanesi. Tam SSN saklanmaz. */
    @Column(name = "tax_id_last4", length = 4)
    private String taxIdLast4;
    @Column(length = 200)
    private String email;
    @Column(length = 20)
    private String phone;
    @Column(length = 20)
    private String fax;
    @Column(name = "address_line1", length = 200)
    private String addressLine1;
    @Column(length = 100)
    private String city;
    @Column(name = "state_code", length = 2)
    private String stateCode;
    @Column(name = "postal_code", length = 10)
    private String postalCode;
    @Column(name = "country_code", nullable = false, length = 2)
    private String countryCode = "US";
    @Column(name = "routing_number", length = 9)
    private String routingNumber;
    @Column(name = "account_number", length = 34)
    private String accountNumber;
    @Column(name = "currency_code", nullable = false, length = 3)
    private String currencyCode = "USD";
    @Column(name = "rate_type", nullable = false, length = 4)
    private String rateType = "BUY";
    @Column(name = "opening_balance", nullable = false, precision = 12, scale = 2)
    private BigDecimal openingBalance = BigDecimal.ZERO;
    @Column(nullable = false)
    private boolean active = true;
    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();
}
