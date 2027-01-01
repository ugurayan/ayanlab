package com.ayanlab.core.service.sms;

import com.ayanlab.core.config.TwilioProperties;
import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import com.ayanlab.core.exception.CoreException;
import com.twilio.Twilio;
import com.twilio.exception.ApiException;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Sends SMS through Twilio. Every attempt is written to the SMS log, with Twilio's response or the error.
 *
 * Startup: if the account SID, auth token or sender number is missing, it logs a warning and does not
 * initialise Twilio. Sending then fails with SMS_NOT_CONFIGURED, so the rest of the app still starts.
 *
 * @createdDate 2026-11-14
 * @updateDate 2027-01-01
 */
@Slf4j
@Service
@ConditionalOnProperty(prefix = "twilio", name = "enabled", havingValue = "true")
@RequiredArgsConstructor
public class TwilioSmsService implements ISmsService {

    private final TwilioProperties twilioProperties;
    private final SmsLogWriter smsLog;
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
        SmsLogWriter.Attempt attempt = new SmsLogWriter.Attempt(
                SmsProviderEnum.TWILIO, twilioProperties.getFromNumber(), phoneNumber, message, type);
        if (!initialized) {
            smsLog.failed(attempt, "SMS_NOT_CONFIGURED", "Twilio is not configured", null);
            throw new CoreException("SMS_NOT_CONFIGURED", "Twilio is not configured");
        }
        if (!StringUtils.hasText(phoneNumber)) {
            throw new CoreException("VALIDATION_ERROR", "Phone number is required for SMS");
        }
        Message sent;
        try {
            sent = Message.creator(
                    new PhoneNumber(phoneNumber),
                    new PhoneNumber(twilioProperties.getFromNumber()),
                    message
            ).create();
        } catch (ApiException e) {
            log.error("Twilio SMS failed to={} code={}: {}", phoneNumber, e.getCode(), e.getMessage());
            smsLog.failed(attempt, String.valueOf(e.getCode()), e.getMessage(),
                    SmsLogWriter.json(Map.of("code", String.valueOf(e.getCode()), "message", String.valueOf(e.getMessage()))));
            throw new CoreException("SMS_SEND_FAILED", "Failed to send SMS: " + e.getMessage());
        } catch (Exception e) {
            log.error("Twilio SMS failed to={}: {}", phoneNumber, e.getMessage());
            smsLog.failed(attempt, "SMS_SEND_FAILED", e.getMessage(), null);
            throw new CoreException("SMS_SEND_FAILED", "Failed to send SMS: " + e.getMessage());
        }
        log.info("Twilio SMS sent sid={} to={} status={}", sent.getSid(), phoneNumber, sent.getStatus());
        Map<String, String> response = new LinkedHashMap<>();
        response.put("sid", String.valueOf(sent.getSid()));
        response.put("status", String.valueOf(sent.getStatus()));
        response.put("errorCode", String.valueOf(sent.getErrorCode()));
        response.put("errorMessage", String.valueOf(sent.getErrorMessage()));
        response.put("numSegments", String.valueOf(sent.getNumSegments()));
        response.put("price", String.valueOf(sent.getPrice()));
        response.put("priceUnit", String.valueOf(sent.getPriceUnit()));
        smsLog.sent(attempt, sent.getSid(), String.valueOf(sent.getStatus()), null, SmsLogWriter.json(response));
    }

    /**
     * Sends a verification SMS. The reference argument is accepted for the interface but is not
     * used by this implementation; the message is sent as given.
     *
     * @createdDate 2026-11-14
     * @updateDate 2027-01-01
     */
    @Override
    public void sendVerification(String phoneNumber, String message, String reference) {
        sendSms(phoneNumber, message, SmsTypeEnum.PHONE_VALIDATION);
    }
}
