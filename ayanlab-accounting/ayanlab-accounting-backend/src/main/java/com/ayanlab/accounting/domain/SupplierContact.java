package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "supplier_contact")
@Getter
@Setter
@NoArgsConstructor
public class SupplierContact {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "supplier_id", nullable = false)
    private Long supplierId;
    @Column(nullable = false, length = 200)
    private String name;
    @Column(length = 200)
    private String email;
    @Column(length = 20)
    private String phone;
    @Column(length = 500)
    private String notes;
}
