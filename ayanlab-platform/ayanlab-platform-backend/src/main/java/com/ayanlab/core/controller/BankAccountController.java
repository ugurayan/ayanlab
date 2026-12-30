package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.condition.CoreBusinessApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.request.BankAccountCreateRequest;
import com.ayanlab.core.dto.request.BankAccountUpdateRequest;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.BankAccount;
import com.ayanlab.core.service.IBankAccountService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * REST endpoints for bank accounts of profiles, under /core/api/bank-accounts.
 * Create (POST), update (PUT /{id}), list (GET), get one (GET /{id}) and delete (DELETE /{id}) where the
 * controller defines them. Bodies and replies use ApiResponse. The caller's CoreContext comes from the
 * @ClientHeaders argument, and the work is done by the matching service.
 * Access: NO permission annotation. Any signed-in user can call these endpoints; the service does no role or permission check either. SECURITY NOTE: review before production use.
 * Accounts are per profile; the service checks the profile belongs to the caller.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-10
 */
@Slf4j
@CoreBusinessApi
@RestController
@RequestMapping("/core/api/bank-accounts")
@Tag(name = "Core · BankAccountController", description = "Profile-scoped US bank accounts")
@RequiredArgsConstructor
public class BankAccountController extends BaseController {

    private static final String BASE_PATH = "/core/api/bank-accounts";

    private final IBankAccountService bankAccountService;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<BankAccount>> create(
            @Valid @RequestBody BankAccountCreateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> safeBody = Map.of(
            "bankName", body.bankName(),
            "accountType", body.accountType() != null ? body.accountType().name() : "",
            "currency", body.currency() != null ? body.currency() : "USD"
        );
        TracedCall call = tracedCall(log, "create-bank-account", "POST", BASE_PATH, headers, safeBody, null);
        try {
            BankAccount created = bankAccountService.createFromRequest(body, call.context());
            return ok(created, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(value = "{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<BankAccount>> update(
            @PathVariable UUID id,
            @Valid @RequestBody BankAccountUpdateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> params = Map.of("id", id);
        TracedCall call = tracedCall(log, "update-bank-account", "PUT", BASE_PATH + "/{id}", headers, body, params);
        try {
            return ok(bankAccountService.updateFromRequest(id, body, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<BankAccount>> getById(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "get-bank-account", "GET", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            return ok(bankAccountService.findById(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<BankAccount>>> list(
            @RequestParam(required = false) UUID profileId,
            @RequestParam(required = false) UUID appId,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> params = new LinkedHashMap<>();
        params.put("profileId", profileId);
        params.put("appId", appId);
        TracedCall call = tracedCall(log, "list-bank-accounts", "GET", BASE_PATH, headers, null, params);
        try {
            List<BankAccount> rows = bankAccountService.listByProfile(profileId, appId, call.context());
            return ok(rows, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @DeleteMapping("{id}")
    public ResponseEntity<ApiResponse<Object>> delete(
            @PathVariable UUID id,
            @RequestParam(name = "hard", defaultValue = "false") boolean hard,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "delete-bank-account", "DELETE", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            if (hard) {
                bankAccountService.hardDeleteById(id, call.context());
            } else {
                bankAccountService.deleteById(id, call.context());
            }
            return ok(null, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
