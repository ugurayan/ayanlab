package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.condition.CoreBusinessApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.request.BankCardCreateRequest;
import com.ayanlab.core.dto.request.BankCardUpdateRequest;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.BankCard;
import com.ayanlab.core.service.IBankCardService;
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
 * REST endpoints for payment cards of profiles, under /core/api/bank-cards.
 * Create (POST), update (PUT /{id}), list (GET), get one (GET /{id}) and delete (DELETE /{id}) where the
 * controller defines them. Bodies and replies use ApiResponse. The caller's CoreContext comes from the
 * @ClientHeaders argument, and the work is done by the matching service.
 * Access: NO permission annotation. Any signed-in user can call these endpoints; the service does no role or permission check either. SECURITY NOTE: review before production use.
 * Cards are per profile; the service checks the profile belongs to the caller.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-10
 */
@Slf4j
@CoreBusinessApi
@RestController
@RequestMapping("/core/api/bank-cards")
@Tag(name = "Core · BankCardController", description = "Profile-scoped payment cards (no CVV persistence)")
@RequiredArgsConstructor
public class BankCardController extends BaseController {

    private static final String BASE_PATH = "/core/api/bank-cards";

    private final IBankCardService bankCardService;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<BankCard>> create(
            @Valid @RequestBody BankCardCreateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> safeBody = Map.of(
            "cardholderName", body.cardholderName(),
            "expiryMonth", body.expiryMonth(),
            "expiryYear", body.expiryYear()
        );
        TracedCall call = tracedCall(log, "create-bank-card", "POST", BASE_PATH, headers, safeBody, null);
        try {
            return ok(bankCardService.createFromRequest(body, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(value = "{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<BankCard>> update(
            @PathVariable UUID id,
            @Valid @RequestBody BankCardUpdateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "update-bank-card", "PUT", BASE_PATH + "/{id}", headers, body, Map.of("id", id));
        try {
            return ok(bankCardService.updateFromRequest(id, body, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<BankCard>> getById(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "get-bank-card", "GET", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            return ok(bankCardService.findById(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<BankCard>>> list(
            @RequestParam(required = false) UUID profileId,
            @RequestParam(required = false) UUID appId,
            @ClientHeaders ClientHeadersPayload headers) {
        Map<String, Object> params = new LinkedHashMap<>();
        params.put("profileId", profileId);
        params.put("appId", appId);
        TracedCall call = tracedCall(log, "list-bank-cards", "GET", BASE_PATH, headers, null, params);
        try {
            return ok(bankCardService.listByProfile(profileId, appId, call.context()), call.context());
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
        TracedCall call = tracedCall(log, "delete-bank-card", "DELETE", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            if (hard) {
                bankCardService.hardDeleteById(id, call.context());
            } else {
                bankCardService.deleteById(id, call.context());
            }
            return ok(null, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
