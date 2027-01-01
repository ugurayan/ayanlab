package com.ayanlab.core.service.sms;

import com.ayanlab.core.enums.SmsTypeEnum;

/**
 * Sends SMS messages. sendSms() sends a plain message. sendVerification() sends a code and takes a
 * reference string that identifies the verification.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface ISmsService {
    /** Sends a plain message and logs it with the reason it was sent. */
    void sendSms(String phoneNumber, String message, SmsTypeEnum type);

    /**
     * Sends a verification code by SMS, tagged with the given reference.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-11-18
     */
    void sendVerification(String phoneNumber, String message, String reference);
}
