package com.ayanlab.hrm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.request.BankCardCreateRequest;
import com.ayanlab.core.dto.request.BankCardUpdateRequest;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.hrm.backend.infra.PlatformPaymentInstrumentsClient;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/hrm/api/bank-cards")
@RequiredArgsConstructor
@Tag(name = "HRM · BankCard", description = "Profile-scoped payment cards (proxied to Core; CVV never stored)")
public class BankCardController extends BaseController {

    private static final String BASE = "/hrm/api/bank-cards";

    private final PlatformPaymentInstrumentsClient paymentClient;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:create")
    public ResponseEntity<ApiResponse<Map<String, Object>>> create(
            @Valid @RequestBody BankCardCreateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> safe = Map.of(
                "cardholderName", body.cardholderName(),
                "expiryMonth", body.expiryMonth(),
                "expiryYear", body.expiryYear());
        TracedCall call = tracedCall(log, "hrm-bank-card-create", "POST", BASE, headers, safe, null);
        try {
            Map<String, Object> created = paymentClient.createBankCard(body, headers);
            call.trace().success(Map.of("id", String.valueOf(created.get("id"))));
            return createdBody(created, "Bank card created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(value = "/{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, Object>>> update(
            @PathVariable UUID id,
            @Valid @RequestBody BankCardUpdateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-bank-card-update", "PUT", BASE + "/{id}", headers, body, Map.of("id", id));
        try {
            Map<String, Object> updated = paymentClient.updateBankCard(id, body, headers);
            call.trace().success(Map.of("id", id));
            return ok(updated, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> get(
            @PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-bank-card-get", "GET", BASE + "/{id}", headers, null, Map.of("id", id));
        try {
            return ok(paymentClient.getBankCard(id, headers), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> list(
            @RequestParam(required = false) UUID profileId,
            @RequestParam(required = false) UUID appId,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> params = new LinkedHashMap<>();
        params.put("profileId", profileId);
        params.put("appId", appId);
        TracedCall call = tracedCall(log, "hrm-bank-card-list", "GET", BASE, headers, null, params);
        try {
            List<Map<String, Object>> rows = paymentClient.listBankCards(profileId, appId, headers);
            call.trace().success(Map.of("count", rows.size()));
            return ok(rows, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @DeleteMapping("/{id}")
    @RequirePermission("hrm:settings:delete")
    public ResponseEntity<ApiResponse<Object>> delete(
            @PathVariable UUID id,
            @RequestParam(name = "hard", defaultValue = "false") boolean hard,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-bank-card-delete", "DELETE", BASE + "/{id}", headers, null, Map.of("id", id));
        try {
            paymentClient.deleteBankCard(id, hard, headers);
            call.trace().success(Map.of("id", id));
            return ok(null, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
