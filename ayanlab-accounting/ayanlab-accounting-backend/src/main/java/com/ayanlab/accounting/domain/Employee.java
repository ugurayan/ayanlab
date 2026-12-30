package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "employee")
@Getter
@Setter
@NoArgsConstructor
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "full_name", nullable = false, length = 200)
    private String fullName;
    @Column(length = 200)
    private String email;
    /** Yalnızca son 4 hane. Tam SSN saklanmaz. */
    @Column(name = "ssn_last4", length = 4)
    private String ssnLast4;
    @Column(name = "routing_number", length = 9)
    private String routingNumber;
    @Column(name = "account_number", length = 34)
    private String accountNumber;
    @Column(length = 100)
    private String category;
    @Column(nullable = false)
    private boolean active = true;
    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();
}
