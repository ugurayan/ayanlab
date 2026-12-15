package com.ayanlab.crm.backend.dto;

import java.time.Instant;
import java.util.UUID;

/** Request and response shapes for the company mailbox connection. */
public final class MailDtos {

    private MailDtos() {}

    /** Partial update. A null or blank {@code password} keeps the stored one. */
    public record MailAccountRequest(Boolean enabled, String host, Integer port, Boolean ssl,
                                     String username, String password, String folder) {}

    /** Never carries the password itself; {@code passwordSet} says whether one is stored. */
    public record MailAccountView(boolean enabled, String host, int port, boolean ssl, String username,
                                  String folder, boolean passwordSet, boolean encryptionConfigured,
                                  Instant lastSyncAt, String lastError) {}

    public record MailMessageView(UUID id, String folder, String from, String to, String subject,
                                  String body, Instant sentAt) {}

    public record MailSyncResult(int fetched, Instant syncedAt) {}
}
