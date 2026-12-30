package com.ayanlab.core.service.email;

/**
 * Sends a plain text email. Implemented by SpringEmailServiceAdapter, which uses the mail service.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface IEmailService {
    void sendSimple(String to, String subject, String body);
}
