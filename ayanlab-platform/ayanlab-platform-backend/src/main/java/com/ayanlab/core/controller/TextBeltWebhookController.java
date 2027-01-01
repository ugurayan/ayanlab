package com.ayanlab.core.controller;

import com.ayanlab.core.config.TextBeltProperties;
import com.ayanlab.core.service.sms.TextBeltWebhookVerifier;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

import java.time.Instant;

/**
 * Receives TextBelt reply webhooks (POST, JSON: textId, fromNumber, text, data). Public route; the
 * request is accepted only when X-textbelt-signature matches HMAC-SHA256(apiKey, timestamp + body)
 * and the timestamp is at most 15 minutes old. Replies are logged; storing them is not implemented yet.
 *
 * @createdDate 2026-12-31
 */
@Slf4j
@RestController
@RequestMapping("/core/api/sms/textbelt")
@ConditionalOnProperty(prefix = "twilio", name = "enabled", havingValue = "false", matchIfMissing = true)
@RequiredArgsConstructor
public class TextBeltWebhookController {

    private final TextBeltProperties props;
    private final ObjectMapper objectMapper;

    @PostMapping(value = "/webhook", consumes = "application/json")
    public ResponseEntity<Void> reply(
            @RequestHeader(value = "X-textbelt-signature", required = false) String signature,
            @RequestHeader(value = "X-textbelt-timestamp", required = false) String timestamp,
            @RequestBody String rawBody
    ) {
        if (!TextBeltWebhookVerifier.verify(props.getApiKey(), timestamp, rawBody, signature, Instant.now())) {
            log.warn("TextBelt webhook rejected: bad or expired signature");
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }
        JsonNode json = objectMapper.readTree(rawBody);
        log.info("TextBelt reply textId={} from={} data={} text={}",
                json.path("textId").asText(""), json.path("fromNumber").asText(""),
                json.path("data").asText(""), json.path("text").asText(""));
        return ResponseEntity.ok().build();
    }
}
