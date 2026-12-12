package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequestMapping("/hrm/api/profile-notification-preferences")
@RequiredArgsConstructor
@Tag(name = "HRM · Profile notification preferences")
public class ProfileNotificationPreferenceController extends BaseController {

    private static final String BASE = "/hrm/api/profile-notification-preferences";

    private final ProfileNotificationPreferenceService preferenceService;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:notifications:read")
    public ResponseEntity<ApiResponse<List<ProfileNotificationPreferenceDto>>> list(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "profile-notification-preferences", "GET", BASE, headers, null, null);
        try {
            UUID profileId = requireProfileId(headers);
            List<ProfileNotificationPreferenceDto> rows = preferenceService.listOrDefaults(profileId);
            call.trace().success(Map.of("count", rows.size()));
            return ok(rows, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:notifications:update")
    public ResponseEntity<ApiResponse<List<ProfileNotificationPreferenceDto>>> replace(
            @Valid @RequestBody List<ProfileNotificationPreferenceDto> body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(
                        log,
                        "profile-notification-preferences-put",
                        "PUT",
                        BASE,
                        headers,
                        Map.of("count", body != null ? body.size() : 0),
                        null);
        try {
            UUID profileId = requireProfileId(headers);
            List<ProfileNotificationPreferenceDto> rows = preferenceService.replaceAll(profileId, body);
            call.trace().success(Map.of("count", rows.size()));
            return ok(rows, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    private static UUID requireProfileId(ClientHeadersPayload headers) {
        if (!StringUtils.hasText(headers.profileId())) {
            throw new BadRequestException("X-Profile-Id required");
        }
        return UUID.fromString(headers.profileId());
    }
}
