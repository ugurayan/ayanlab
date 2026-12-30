package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "check_item")
@Getter
@Setter
@NoArgsConstructor
public class CheckItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** RECEIVED (alınan) veya ISSUED (verilen). */
    @Column(nullable = false, length = 8)
    private String direction;
    @Column(name = "check_number", nullable = false, length = 40)
    private String checkNumber;
    @Column(name = "bank_name", length = 200)
    private String bankName;
    @Column(name = "party_name", length = 200)
    private String partyName;
    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal amount;
    @Column(name = "due_date", nullable = false)
    private LocalDate dueDate;
    @Column(name = "account_id")
    private Long accountId;
    /** PENDING, CLEARED, BOUNCED. */
    @Column(nullable = false, length = 12)
    private String status = "PENDING";
    @Column(name = "cleared_on")
    private LocalDate clearedOn;
}
