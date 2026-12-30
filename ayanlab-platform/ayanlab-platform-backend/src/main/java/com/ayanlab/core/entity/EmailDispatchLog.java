package com.ayanlab.core.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;
import java.util.UUID;

/**
 * A record of each template email sent: recipient, template, rendered subject, status (for example
 * sent or failed), error message and time.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Entity
@Table(name = "EmailDispatchLog", schema = "core")
@Getter
@Setter
@NoArgsConstructor
public class EmailDispatchLog extends BaseEntity {

    @Column(nullable = false, name = "appId")
    private UUID appId;

    @Column(nullable = false, name = "toEmail")
    private String toEmail;

    @Column(name = "templateId")
    private UUID templateId;

    @Column(name = "templateCode")
    private String templateCode;

    @Column(name = "requestPayloadJson", columnDefinition = "text")
    private String requestPayloadJson;

    @Column(name = "renderedSubject")
    private String renderedSubject;

    @Column(name = "status")
    private String status;

    @Column(name = "errorMessage", columnDefinition = "text")
    private String errorMessage;

    @Column(name = "sentAt")
    private Instant sentAt;
}

