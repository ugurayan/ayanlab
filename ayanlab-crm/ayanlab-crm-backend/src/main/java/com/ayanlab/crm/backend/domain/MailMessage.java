package com.ayanlab.crm.backend.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;

/** A message copied from the company's IMAP mailbox. {@code uidValue} is the IMAP UID inside {@code folder}. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_mail_message")
public class MailMessage extends CrmBaseEntity {

    @Column(nullable = false, length = 100)
    private String folder;

    @Column(nullable = false)
    private long uidValue;

    @Column(length = 500)
    private String fromAddress;

    @Column(length = 1000)
    private String toAddresses;

    @Column(length = 500)
    private String subject;

    @Column(columnDefinition = "text")
    private String body;

    private Instant sentAt;
}
