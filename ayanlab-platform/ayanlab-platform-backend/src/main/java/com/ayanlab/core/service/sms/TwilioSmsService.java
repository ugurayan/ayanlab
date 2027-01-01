package com.ayanlab.core.service.sms;

import com.ayanlab.core.config.TwilioProperties;
import com.ayanlab.core.entity.SmsLog;
import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import com.ayanlab.core.repository.SmsLogRepository;
import com.ayanlab.core.util.IdGenerator;
import com.ayanlab.core.exception.CoreException;
import com.twilio.Twilio;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * Sends SMS through Twilio.
 *
 * Startup: if the account SID, auth token or sender number is missing, it logs a warning and does not
 * initialise Twilio. Sending then fails with SMS_NOT_CONFIGURED, so the rest of the app still starts.
 * Errors from Twilio are logged and rethrown as SMS_SEND_FAILED.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Slf4j
@Service
@ConditionalOnProperty(prefix = "twilio", name = "enabled", havingValue = "true")
@RequiredArgsConstructor
public class TwilioSmsService implements ISmsService {

    private final TwilioProperties twilioProperties;
    private final SmsLogRepository smsLogRepository;
    private volatile boolean initialized;

    @PostConstruct
    void init() {
        if (!StringUtils.hasText(twilioProperties.getAccountSid())
                || !StringUtils.hasText(twilioProperties.getAuthToken())
                || !StringUtils.hasText(twilioProperties.getFromNumber())) {
            log.warn("Twilio credentials incomplete — SMS will fail until configured");
            return;
        }
        Twilio.init(twilioProperties.getAccountSid(), twilioProperties.getAuthToken());
        initialized = true;
        log.info("Twilio SMS initialized (from={})", twilioProperties.getFromNumber());
    }

    @Override
    public void sendSms(String phoneNumber, String message, SmsTypeEnum type) {
        if (!initialized) {
            throw new CoreException("SMS_NOT_CONFIGURED", "Twilio is not configured");
        }
        if (!StringUtils.hasText(phoneNumber)) {
            throw new CoreException("VALIDATION_ERROR", "Phone number is required for SMS");
        }
        try {
            Message sent = Message.creator(
                    new PhoneNumber(phoneNumber),
                    new PhoneNumber(twilioProperties.getFromNumber()),
                    message
            ).create();
            log.info("Twilio SMS sent sid={} to={} status={}", sent.getSid(), phoneNumber, sent.getStatus());
            record(phoneNumber, message, type);
        } catch (Exception e) {
            log.error("Twilio SMS failed to={}: {}", phoneNumber, e.getMessage());
            throw new CoreException("SMS_SEND_FAILED", "Failed to send SMS: " + e.getMessage());
        }
    }

    /**
     * Sends a verification SMS. The reference argument is accepted for the interface but is not
     * used by this implementation; the message is sent as given.
     *
     * @createdDate 2026-11-14
     * @updateDate 2026-11-18
     */
    @Override
    public void sendVerification(String phoneNumber, String message, String reference) {
        sendSms(phoneNumber, message, SmsTypeEnum.PHONE_VALIDATION);
    }

    /** Logs a sent message. A logging failure is only warned about: the SMS has already been sent. */
    private void record(String to, String body, SmsTypeEnum type) {
        try {
            SmsLog row = SmsLog.builder()
                    .toNumber(to)
                    .fromNumber(twilioProperties.getFromNumber())
                    .message(body)
                    .provider(SmsProviderEnum.TWILIO)
                    .smsType(type)
                    .build();
            IdGenerator.assignIfAbsent(row);
            smsLogRepository.save(row);
        } catch (Exception e) {
            log.warn("SMS sent but not logged to={}: {}", to, e.getMessage());
        }
    }
}
