package com.ayanlab.hrm.backend.domain.notification;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequiredArgsConstructor
@Tag(name = "HRM · Notifications", description = "B1-09 notifications")
public class NotificationController extends BaseController {

    private final NotificationService service;

    @GetMapping(value = "/hrm/api/notifications", produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:notifications:read")
    public ResponseEntity<ApiResponse<List<HrmNotificationEntity>>> list(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "notifications-list", "GET", "/hrm/api/notifications", headers, null, null);
        try {
            return ok(service.list(call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
