package com.ayanlab.accounting.domain;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** İrsaliye olay geçmişi (oluşturuldu, düzenlendi, onaylandı, düzeltme istendi, reddedildi, tamamlandı). */
@Entity
@Table(name = "delivery_note_event")
@Getter
@Setter
@NoArgsConstructor
public class DeliveryNoteEvent {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "delivery_note_id", nullable = false)
    private Long deliveryNoteId;

    @Column(nullable = false, length = 30)
    private String action;

    @Column(length = 100)
    private String actor;

    @Column(length = 1000)
    private String note;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();
}
