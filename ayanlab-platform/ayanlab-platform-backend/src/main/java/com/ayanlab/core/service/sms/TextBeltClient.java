package com.ayanlab.core.service.sms;

import com.ayanlab.core.config.TextBeltProperties;
import com.ayanlab.core.enums.SmsProviderEnum;
import com.ayanlab.core.enums.SmsTypeEnum;
import com.ayanlab.core.exception.CoreException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * Low-level TextBelt HTTP client (always present, independent of the SMS provider switch).
 *
 * Send:   POST {base}/text            form fields: phone, message, key, [replyWebhookUrl], [webhookData]
 * Status: GET  {base}/status/{textId} -> {"status": DELIVERED | SENT | SENDING | FAILED | UNKNOWN}
 * Replies are not polled. TextBelt POSTs them to replyWebhookUrl (US numbers only).
 *
 * @createdDate 2026-12-31
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class TextBeltClient {

    private final TextBeltProperties props;
    private final SmsLogWriter smsLog;
    private final ObjectMapper objectMapper;
    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(10))
            .build();

    public record SendResult(String textId, int quotaRemaining) {}

    public SendResult send(String phone, String message, String replyWebhookUrl, String webhookData) {
        return send(phone, message, replyWebhookUrl, webhookData, SmsTypeEnum.OTHER);
    }

    /** Sends through TextBelt and logs the attempt with TextBelt's response, or the error. */
    public SendResult send(String phone, String message, String replyWebhookUrl, String webhookData, SmsTypeEnum type) {
        if (!StringUtils.hasText(phone)) {
            throw new CoreException("VALIDATION_ERROR", "Phone number is required for SMS");
        }
        String body = message == null ? "" : message;
        SmsLogWriter.Attempt attempt = new SmsLogWriter.Attempt(SmsProviderEnum.TEXTBELT, null, phone, body, type);
        Map<String, String> form = new LinkedHashMap<>();
        form.put("phone", phone);
        form.put("message", body);
        form.put("key", props.getApiKey());
        if (StringUtils.hasText(replyWebhookUrl)) {
            form.put("replyWebhookUrl", replyWebhookUrl);
        }
        if (StringUtils.hasText(webhookData)) {
            form.put("webhookData", webhookData);
        }
        JsonNode json;
        try {
            json = post("/text", form);
        } catch (RuntimeException e) {
            smsLog.failed(attempt, "SMS_SEND_FAILED", e.getMessage(), null);
            throw e;
        }
        String raw = json.toString();
        if (!json.path("success").asBoolean(false)) {
            String error = json.path("error").asText("unknown error");
            log.error("TextBelt SMS failed to={}: {}", phone, error);
            smsLog.failed(attempt, "TEXTBELT_REJECTED", error, raw);
            throw new CoreException("SMS_SEND_FAILED", "Failed to send SMS: " + error);
        }
        String textId = json.path("textId").asText(null);
        int quota = json.path("quotaRemaining").asInt(-1);
        log.info("TextBelt SMS sent textId={} quotaRemaining={} to={}", textId, quota, phone);
        smsLog.sent(attempt, textId, null, quota >= 0 ? quota : null, raw);
        return new SendResult(textId, quota);
    }

    public String status(String textId) {
        if (!StringUtils.hasText(textId)) {
            throw new CoreException("VALIDATION_ERROR", "textId is required");
        }
        JsonNode json = get("/status/" + URLEncoder.encode(textId, StandardCharsets.UTF_8));
        return json.path("status").asText("UNKNOWN");
    }

    private JsonNode post(String path, Map<String, String> form) {
        String body = form.entrySet().stream()
                .map(e -> URLEncoder.encode(e.getKey(), StandardCharsets.UTF_8) + "="
                        + URLEncoder.encode(e.getValue(), StandardCharsets.UTF_8))
                .collect(Collectors.joining("&"));
        HttpRequest request = HttpRequest.newBuilder(URI.create(props.getBaseUrl() + path))
                .timeout(Duration.ofSeconds(30))
                .header("Content-Type", "application/x-www-form-urlencoded")
                .POST(HttpRequest.BodyPublishers.ofString(body))
                .build();
        return execute(request);
    }

    private JsonNode get(String path) {
        HttpRequest request = HttpRequest.newBuilder(URI.create(props.getBaseUrl() + path))
                .timeout(Duration.ofSeconds(15))
                .GET()
                .build();
        return execute(request);
    }

    private JsonNode execute(HttpRequest request) {
        try {
            HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
            return objectMapper.readTree(response.body());
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new CoreException("SMS_SEND_FAILED", "TextBelt request interrupted");
        } catch (CoreException e) {
            throw e;
        } catch (Exception e) {
            log.error("TextBelt request failed: {}", e.getMessage());
            throw new CoreException("SMS_SEND_FAILED", "TextBelt request failed: " + e.getMessage());
        }
    }
}
