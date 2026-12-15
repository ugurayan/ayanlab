package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;

/**
 * The company's own mailbox, read over IMAP. One per organization. The password is stored only
 * encrypted ({@link #passwordCipher}); {@code enabled} switches background sync on or off.
 */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_mail_account")
public class MailAccount extends CrmBaseEntity {

    @Column(nullable = false)
    private boolean enabled;

    @Column(length = 200)
    private String host;

    private int port = 993;

    private boolean ssl = true;

    @Column(length = 200)
    private String username;

    @Column(columnDefinition = "text")
    private String passwordCipher;

    @Column(length = 100)
    private String folder = "INBOX";

    private Instant lastSyncAt;

    @Column(length = 500)
    private String lastError;
}
