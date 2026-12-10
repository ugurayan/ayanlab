package com.ayanlab.hrm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.request.BankAccountCreateRequest;
import com.ayanlab.core.dto.request.BankAccountUpdateRequest;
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
@RequestMapping("/hrm/api/bank-accounts")
@RequiredArgsConstructor
@Tag(name = "HRM · BankAccount", description = "Profile-scoped bank accounts (proxied to Core)")
public class BankAccountController extends BaseController {

    private static final String BASE = "/hrm/api/bank-accounts";

    private final PlatformPaymentInstrumentsClient paymentClient;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:create")
    public ResponseEntity<ApiResponse<Map<String, Object>>> create(
            @Valid @RequestBody BankAccountCreateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> safe = Map.of(
                "bankName", body.bankName(),
                "accountType", body.accountType() != null ? body.accountType().name() : "");
        TracedCall call = tracedCall(log, "hrm-bank-account-create", "POST", BASE, headers, safe, null);
        try {
            Map<String, Object> created = paymentClient.createBankAccount(body, headers);
            call.trace().success(Map.of("id", String.valueOf(created.get("id"))));
            return createdBody(created, "Bank account created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(value = "/{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, Object>>> update(
            @PathVariable UUID id,
            @Valid @RequestBody BankAccountUpdateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "hrm-bank-account-update", "PUT", BASE + "/{id}", headers, body, Map.of("id", id));
        try {
            Map<String, Object> updated = paymentClient.updateBankAccount(id, body, headers);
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
        TracedCall call = tracedCall(log, "hrm-bank-account-get", "GET", BASE + "/{id}", headers, null, Map.of("id", id));
        try {
            return ok(paymentClient.getBankAccount(id, headers), call.context());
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
        TracedCall call = tracedCall(log, "hrm-bank-account-list", "GET", BASE, headers, null, params);
        try {
            List<Map<String, Object>> rows = paymentClient.listBankAccounts(profileId, appId, headers);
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
        TracedCall call = tracedCall(log, "hrm-bank-account-delete", "DELETE", BASE + "/{id}", headers, null, Map.of("id", id));
        try {
            paymentClient.deleteBankAccount(id, hard, headers);
            call.trace().success(Map.of("id", id));
            return ok(null, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
