package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "stock_transfer")
@Getter
@Setter
@NoArgsConstructor
public class StockTransfer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 32)
    private String number;

    @Column(name = "from_warehouse_id", nullable = false)
    private Long fromWarehouseId;

    @Column(name = "to_warehouse_id", nullable = false)
    private Long toWarehouseId;

    @Column(name = "delivered_by", length = 100)
    private String deliveredBy;

    @Column(name = "received_by", length = 100)
    private String receivedBy;

    @Column(name = "issue_date", nullable = false)
    private LocalDate issueDate;

    @Column(name = "ship_at")
    private LocalDateTime shipAt;

    /** Hareket ismi (serbest metin). */
    @Column(length = 120)
    private String title;

    /** IN_PROGRESS, CHANGES_REQUESTED, APPROVED, REJECTED, COMPLETED. */
    @Column(nullable = false, length = 20)
    private String status = IN_PROGRESS;

    @Column(name = "status_note", length = 1000)
    private String statusNote;

    @Column(name = "created_by", length = 100)
    private String createdBy;

    @Column(name = "approved_by", length = 100)
    private String approvedBy;

    @Column(name = "approved_at")
    private LocalDateTime approvedAt;

    @Column(name = "completed_by", length = 100)
    private String completedBy;

    @Column(name = "completed_at")
    private LocalDateTime completedAt;

    public static final String IN_PROGRESS = "IN_PROGRESS";
    public static final String CHANGES_REQUESTED = "CHANGES_REQUESTED";
    public static final String APPROVED = "APPROVED";
    public static final String REJECTED = "REJECTED";
    public static final String COMPLETED = "COMPLETED";
}
