package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "expense")
@Getter
@Setter
@NoArgsConstructor
public class Expense {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 32)
    private String number;
    @Column(nullable = false, length = 200)
    private String title;
    @Column(name = "supplier_id")
    private Long supplierId;
    @Column(name = "employee_id")
    private Long employeeId;
    @Column(length = 100)
    private String category;
    @Column(length = 200)
    private String tags;
    @Column(name = "expense_date", nullable = false)
    private LocalDate expenseDate;
    @Column(name = "due_date")
    private LocalDate dueDate;
    @Column(name = "tax_rate", nullable = false, precision = 7, scale = 4)
    private BigDecimal taxRate = BigDecimal.ZERO;
    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal subtotal = BigDecimal.ZERO;
    @Column(name = "tax_amount", nullable = false, precision = 12, scale = 2)
    private BigDecimal taxAmount = BigDecimal.ZERO;
    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal total = BigDecimal.ZERO;
    @Column(name = "amount_paid", nullable = false, precision = 12, scale = 2)
    private BigDecimal amountPaid = BigDecimal.ZERO;
    /** UNPAID (Ödenecek), PAID (Ödendi), EMPLOYEE_PAID (Çalışan cebinden ödedi). */
    @Column(name = "payment_status", nullable = false, length = 20)
    private String paymentStatus = "UNPAID";
    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();
}
