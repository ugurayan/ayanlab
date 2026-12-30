package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "cash_transaction")
@Getter
@Setter
@NoArgsConstructor
public class CashTransaction {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "account_id", nullable = false)
    private Long accountId;
    /** IN (giriş) veya OUT (çıkış). */
    @Column(nullable = false, length = 3)
    private String direction;
    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal amount;
    @Column(name = "txn_date", nullable = false)
    private LocalDate txnDate;
    @Column(length = 300)
    private String description;
    @Column(nullable = false, length = 20)
    private String source = "MANUAL";
}
