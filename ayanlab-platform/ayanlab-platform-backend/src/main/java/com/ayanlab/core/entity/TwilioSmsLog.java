package com.ayanlab.core.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.*;

/**
 * A record of each SMS sent through Twilio: recipient number and message text.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Entity
@Table(name = "TwilioSmsLog", schema = "core")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class TwilioSmsLog extends BaseEntity {

    @Column(nullable = false)
    private String toNumber;

    @Column(nullable = false)
    private String message;
}

