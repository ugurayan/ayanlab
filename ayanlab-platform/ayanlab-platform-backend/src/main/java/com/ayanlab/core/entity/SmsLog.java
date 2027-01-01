package com.ayanlab.core.entity;

import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsStatusEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;
import lombok.*;

/**
 * One SMS attempt, successful or not: recipient, sender, text, provider, reason, outcome, and the provider's response.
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

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private SmsStatusEnum status;

    /** Twilio message SID, or TextBelt textId. Null when the provider did not accept the message. */
    private String providerMessageId;

    /** Twilio's status for the message (for example queued or sent). */
    private String providerStatus;

    /** Provider error code, or a platform code such as SMS_NOT_CONFIGURED. */
    private String errorCode;

    @Column(length = 1000)
    private String errorMessage;

    /** TextBelt quota left after the send, when the provider reports it. */
    private Integer quotaRemaining;

    /** The provider's response as JSON, kept as received (or the summary the platform built from it). */
    @Column(columnDefinition = "TEXT")
    private String rawResponse;
}
