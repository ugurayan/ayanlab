package com.ayanlab.core.service.support;

/**
 * Simplest email contract (to, subject, body) used by support flows such as notifications.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface IEmailSender {
    void send(String to, String subject, String body);
}
