package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Kasa (nakit) veya banka hesabı. Bakiye: açılış bakiyesi + hesaba bağlı ödemeler. */
@Entity
@Table(name = "cash_account")
@Getter
@Setter
@NoArgsConstructor
public class CashAccount {

    public static final String CASH = "CASH";
    public static final String BANK = "BANK";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 120)
    private String name;

    @Column(name = "account_type", nullable = false, length = 10)
    private String accountType = CASH;

    @Column(nullable = false, length = 3)
    private String currency = "USD";

    @Column(name = "opening_balance", nullable = false, precision = 14, scale = 2)
    private BigDecimal openingBalance = BigDecimal.ZERO;

    @Column(name = "opening_balance_date", nullable = false)
    private LocalDate openingBalanceDate;

    @Column(nullable = false)
    private boolean active = true;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();
}
