package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Message between two members of the same company. Works as chat (no subject) and as mail
 * (subject, reply). Each side can hide a message from its own folders.
 */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_internal_message")
public class InternalMessage extends CrmBaseEntity {

    @Column(nullable = false)
    private UUID senderProfileId;

    @Column(nullable = false)
    private UUID recipientProfileId;

    @Column(length = 200)
    private String subject;

    @Column(nullable = false, columnDefinition = "text")
    private String body;

    /** The message this one replies to, if any. */
    private UUID parentId;

    private Instant readAt;

    private boolean hiddenBySender;

    private boolean hiddenByRecipient;
}
