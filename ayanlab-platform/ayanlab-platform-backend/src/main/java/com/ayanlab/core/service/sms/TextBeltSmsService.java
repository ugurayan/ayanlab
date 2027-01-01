package com.ayanlab.core.service.sms;

import com.ayanlab.core.entity.SmsLog;
import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import com.ayanlab.core.repository.SmsLogRepository;
import com.ayanlab.core.util.IdGenerator;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;

/**
 * ISmsService backed by TextBelt. Active when twilio.enabled is false.
 *
 * @createdDate 2026-12-31
 */
@Slf4j
@Service
@ConditionalOnProperty(prefix = "twilio", name = "enabled", havingValue = "false", matchIfMissing = true)
@RequiredArgsConstructor
public class TextBeltSmsService implements ISmsService {

    private final TextBeltClient client;
    private final SmsLogRepository smsLogRepository;

    @Override
    public void sendSms(String phoneNumber, String message, SmsTypeEnum type) {
        client.send(phoneNumber, message, null, null);
        record(phoneNumber, message, type);
    }

    /** TextBelt sends without a sender number, so the sender is left empty. A logging failure is only warned about. */
    private void record(String to, String body, SmsTypeEnum type) {
        try {
            SmsLog row = SmsLog.builder()
                    .toNumber(to)
                    .fromNumber(null)
                    .message(body)
                    .provider(SmsProviderEnum.TEXTBELT)
                    .smsType(type)
                    .build();
            IdGenerator.assignIfAbsent(row);
            smsLogRepository.save(row);
        } catch (Exception e) {
            log.warn("SMS sent but not logged to={}: {}", to, e.getMessage());
        }
    }

    /** The reference is accepted for the interface but not used here. */
    @Override
    public void sendVerification(String phoneNumber, String message, String reference) {
        sendSms(phoneNumber, message, SmsTypeEnum.PHONE_VALIDATION);
    }
}
