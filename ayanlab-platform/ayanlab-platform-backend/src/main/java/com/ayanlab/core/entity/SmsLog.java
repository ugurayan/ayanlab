package com.ayanlab.core.entity;

import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;
import lombok.*;

/**
 * A record of each SMS that a provider accepted: recipient, sender, text, the provider used and the reason it was sent.
 *
 * @createdDate 2026-05-14
 * @updateDate 2027-01-01
 */
@Entity
@Table(name = "SmsLog", schema = "core")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class SmsLog extends BaseEntity {

    @Column(nullable = false)
    private String toNumber;

    /** Sender number. Null for TEXTBELT, which sends without a sender number. */
    private String fromNumber;

    @Column(nullable = false)
    private String message;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private SmsProviderEnum provider;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private SmsTypeEnum smsType;
}
