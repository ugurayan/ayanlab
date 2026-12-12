package com.ayanlab.hrm.backend.domain.identity;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequiredArgsConstructor
@Tag(name = "HRM · Account", description = "B1-11 account deletion")
public class AccountDeletionController extends BaseController {

    private final AccountDeletionService service;

    @PostMapping(value = "/hrm/api/me/account/deletion-requests", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:profile:update")
    public ResponseEntity<ApiResponse<DeletionRequestEntity>> requestDeletion(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(
                log, "account-delete", "POST", "/hrm/api/me/account/deletion-requests", headers, null, null);
        try {
            DeletionRequestEntity req = service.requestDeletion(call.context());
            call.trace().success(Map.of("id", req.getId()));
            return createdBody(req, "Deletion requested", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
