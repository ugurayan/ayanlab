package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Teklif: DRAFT → SENT → ACCEPTED/REJECTED → CONVERTED (faturaya dönüştürüldü). */
@Entity
@Table(name = "quote")
@Getter
@Setter
@NoArgsConstructor
public class Quote {

    public static final String DRAFT = "DRAFT";
    public static final String SENT = "SENT";
    public static final String ACCEPTED = "ACCEPTED";
    public static final String REJECTED = "REJECTED";
    public static final String CONVERTED = "CONVERTED";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 32)
    private String number;

    @Column(name = "customer_id", nullable = false)
    private Long customerId;

    @Column(length = 120)
    private String title;

    @Column(name = "issue_date", nullable = false)
    private LocalDate issueDate;

    @Column(name = "valid_until")
    private LocalDate validUntil;

    @Column(nullable = false, length = 12)
    private String status = DRAFT;

    @Column(length = 1000)
    private String conditions;

    @Column(name = "ship_state", length = 2)
    private String shipState;

    @Column(name = "locality_code", nullable = false, length = 64)
    private String localityCode;

    @Column(nullable = false)
    private boolean exempt;

    @Column(name = "subtotal", nullable = false, precision = 12, scale = 2)
    private BigDecimal subtotal = BigDecimal.ZERO;

    @Column(name = "state_tax", nullable = false, precision = 12, scale = 2)
    private BigDecimal stateTax = BigDecimal.ZERO;

    @Column(name = "local_tax", nullable = false, precision = 12, scale = 2)
    private BigDecimal localTax = BigDecimal.ZERO;

    @Column(name = "tax_total", nullable = false, precision = 12, scale = 2)
    private BigDecimal taxTotal = BigDecimal.ZERO;

    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal total = BigDecimal.ZERO;

    /** Belge para birimi (ISO 4217). Tutarlar bu para biriminde saklanır. */
    @Column(name = "currency_code", nullable = false, length = 3)
    private String currencyCode = "USD";

    /** 1 birim belge para biriminin USD karşılığı. USD tekliflerde 1. */
    @Column(name = "exchange_rate", nullable = false, precision = 12, scale = 6)
    private BigDecimal exchangeRate = BigDecimal.ONE;

    /** Toplamın USD karşılığı (raporlama için). */
    @Column(name = "total_usd", nullable = false, precision = 12, scale = 2)
    private BigDecimal totalUsd = BigDecimal.ZERO;

    @Column(name = "invoice_id")
    private Long invoiceId;

    @OneToMany(mappedBy = "quote", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("id ASC")
    private List<QuoteLine> lines = new ArrayList<>();
}
