package com.ayanlab.core.service.sms;

import com.ayanlab.core.enums.SmsTypeEnum;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;

/**
 * ISmsService backed by TextBelt. Active when twilio.enabled is false. The client writes the SMS log.
 *
 * @createdDate 2026-12-31
 * @updateDate 2027-01-01
 */
@Service
@ConditionalOnProperty(prefix = "twilio", name = "enabled", havingValue = "false", matchIfMissing = true)
@RequiredArgsConstructor
public class TextBeltSmsService implements ISmsService {

    private final TextBeltClient client;

    @Override
    public void sendSms(String phoneNumber, String message, SmsTypeEnum type) {
        client.send(phoneNumber, message, null, null, type);
    }

    /** The reference is accepted for the interface but not used here. */
    @Override
    public void sendVerification(String phoneNumber, String message, String reference) {
        sendSms(phoneNumber, message, SmsTypeEnum.PHONE_VALIDATION);
    }
}
