package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Transfer olay geçmişi: CREATED, UPDATED, APPROVED, CHANGES_REQUESTED, REJECTED, COMPLETED. */
@Entity
@Table(name = "stock_transfer_event")
@Getter
@Setter
@NoArgsConstructor
public class StockTransferEvent {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "transfer_id", nullable = false)
    private Long transferId;

    @Column(nullable = false, length = 30)
    private String action;

    @Column(length = 100)
    private String actor;

    @Column(length = 1000)
    private String note;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();
}
