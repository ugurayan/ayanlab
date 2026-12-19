package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "delivery_note")
@Getter
@Setter
@NoArgsConstructor
public class DeliveryNote {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 32)
    private String number;

    @Column(nullable = false, length = 3)
    private String direction;

    @Column(length = 200)
    private String title;

    @Column(name = "warehouse_id", nullable = false)
    private Long warehouseId;

    @Column(name = "customer_id")
    private Long customerId;

    @Column(length = 200)
    private String counterparty;

    @Column(name = "ship_address", length = 300)
    private String shipAddress;

    @Column(name = "ship_city", length = 100)
    private String shipCity;

    @Column(name = "ship_zip", length = 10)
    private String shipZip;

    @Column(name = "ship_state", length = 2)
    private String shipState;

    @Column(name = "delivery_method", nullable = false, length = 20)
    private String deliveryMethod;

    @Column(name = "driver_name", length = 100)
    private String driverName;

    @Column(name = "vehicle_plate", length = 20)
    private String vehiclePlate;

    @Column(name = "issue_date", nullable = false)
    private LocalDate issueDate;

    @Column(name = "ship_at")
    private LocalDateTime shipAt;
}
