package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "product")
@Getter
@Setter
@NoArgsConstructor
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(name = "unit_price", nullable = false, precision = 12, scale = 2)
    private BigDecimal unitPrice;

    @Column(nullable = false)
    private boolean taxable = true;

    @Column(nullable = false)
    private boolean active = true;

    @Column(length = 64, unique = true)
    private String sku;

    @Column(length = 64)
    private String barcode;

    @Column(length = 100)
    private String category;

    @Column(nullable = false, length = 20)
    private String unit = "Each";

    @Column(name = "track_stock", nullable = false)
    private boolean trackStock = true;

    @Column(name = "purchase_price", nullable = false, precision = 12, scale = 2)
    private BigDecimal purchasePrice = BigDecimal.ZERO;

    @Column(name = "critical_stock", precision = 12, scale = 3)
    private BigDecimal criticalStock;

    @Column(name = "critical_alert", nullable = false)
    private boolean criticalAlert = false;
}
