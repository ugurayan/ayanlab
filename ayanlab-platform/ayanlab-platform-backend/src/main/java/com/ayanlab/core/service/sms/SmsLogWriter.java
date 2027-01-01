package com.ayanlab.core.service.sms;

import com.ayanlab.core.entity.SmsLog;
import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsStatusEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import com.ayanlab.core.repository.SmsLogRepository;
import com.ayanlab.core.util.IdGenerator;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import tools.jackson.databind.ObjectMapper;

import java.util.Map;

/**
 * Writes one SmsLog row for every SMS attempt. A failure to write is only warned about, so it never changes the
 * outcome of the send itself.
 *
 * @createdDate 2027-01-01
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class SmsLogWriter {

    private static final int MAX_ERROR_LENGTH = 1000;
    private static final ObjectMapper JSON = new ObjectMapper();

    private final SmsLogRepository repository;

    /** Describes the SMS being sent, before the provider answers. */
    public record Attempt(SmsProviderEnum provider, String from, String to, String message, SmsTypeEnum type) {}

    /**
     * Runs in its own transaction: the SMS log row must survive when the caller's transaction is rolled back, which
     * happens when a failed send throws.
     */
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void sent(Attempt a, String providerMessageId, String providerStatus, Integer quotaRemaining, String rawResponse) {
        save(a, SmsStatusEnum.SENT, providerMessageId, providerStatus, null, null, quotaRemaining, rawResponse);
    }

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void failed(Attempt a, String errorCode, String errorMessage, String rawResponse) {
        save(a, SmsStatusEnum.FAILED, null, null, errorCode, errorMessage, null, rawResponse);
    }

    /** Turns a map of provider fields into the JSON stored in rawResponse. */
    public static String json(Map<String, ?> fields) {
        return JSON.writeValueAsString(fields);
    }

    private void save(Attempt a, SmsStatusEnum status, String providerMessageId, String providerStatus,
                      String errorCode, String errorMessage, Integer quotaRemaining, String rawResponse) {
        try {
            SmsLog row = SmsLog.builder()
                    .toNumber(a.to())
                    .fromNumber(a.from())
                    .message(a.message())
                    .provider(a.provider())
                    .smsType(a.type())
                    .status(status)
                    .providerMessageId(providerMessageId)
                    .providerStatus(providerStatus)
                    .errorCode(errorCode)
                    .errorMessage(truncate(errorMessage))
                    .quotaRemaining(quotaRemaining)
                    .rawResponse(rawResponse)
                    .build();
            IdGenerator.assignIfAbsent(row);
            repository.save(row);
        } catch (Exception e) {
            log.warn("SMS attempt not logged to={}: {}", a.to(), e.getMessage());
        }
    }

    private static String truncate(String value) {
        if (value == null || value.length() <= MAX_ERROR_LENGTH) return value;
        return value.substring(0, MAX_ERROR_LENGTH);
    }
}
