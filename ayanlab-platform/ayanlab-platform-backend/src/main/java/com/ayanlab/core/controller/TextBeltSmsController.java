package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.service.sms.TextBeltClient;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * Send and delivery-status API for TextBelt SMS. Active when twilio.enabled is false.
 * Requires a signed-in client (same as the other core APIs). Inbound replies arrive at
 * /core/api/sms/textbelt/webhook (see TextBeltWebhookController).
 *
 * @createdDate 2026-12-31
 */
@RestController
@RequestMapping("/core/api/sms/textbelt")
@ConditionalOnProperty(prefix = "twilio", name = "enabled", havingValue = "false", matchIfMissing = true)
@RequiredArgsConstructor
public class TextBeltSmsController {

    private final TextBeltClient textBeltClient;

    public record SendRequest(
            @NotBlank String phone,
            @NotBlank @Size(max = 1600) String message,
            String replyWebhookUrl,
            @Size(max = 100) String webhookData
    ) {}

    public record SendResponse(String textId, int quotaRemaining) {}

    public record StatusResponse(String textId, String status) {}

    @PostMapping("/send")
    public ApiResponse<SendResponse> send(
            @ClientHeaders ClientHeadersPayload headers,
            @Valid @RequestBody SendRequest body
    ) {
        TextBeltClient.SendResult result = textBeltClient.send(
                body.phone(), body.message(), body.replyWebhookUrl(), body.webhookData());
        return ApiResponse.ok(new SendResponse(result.textId(), result.quotaRemaining()), "SMS sent",
                headers != null ? headers.correlationId() : null);
    }

    @GetMapping("/status/{textId}")
    public ApiResponse<StatusResponse> status(
            @ClientHeaders ClientHeadersPayload headers,
            @PathVariable String textId
    ) {
        String status = textBeltClient.status(textId);
        return ApiResponse.ok(new StatusResponse(textId, status), "status",
                headers != null ? headers.correlationId() : null);
    }
}
