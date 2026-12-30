package com.ayanlab.core.service.mail;

/**
 * Low-level mail sending (plain text), used by the email adapters.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface IMailService {
    void sendSimpleEmail(String to, String subject, String body);
}
