package com.ayanlab.core.service.sms;

/**
 * Sends SMS messages. sendSms() sends a plain message. sendVerification() sends a code and takes a
 * reference string that identifies the verification.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface ISmsService {
    void sendSms(String phoneNumber, String message);

    /**
     * Sends a verification code by SMS, tagged with the given reference.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-11-18
     */
    void sendVerification(String phoneNumber, String message, String reference);
}
