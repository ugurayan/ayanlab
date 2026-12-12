package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequestMapping("/hrm/api/profile-notifications")
@RequiredArgsConstructor
@Tag(name = "HRM · Profile notifications")
public class ProfileNotificationController extends BaseController {

    private final ProfileOnboardingService onboardingService;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<ProfileNotificationEntity>>> list(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "profile-notifications", "GET", "/hrm/api/profile-notifications", headers, null, null);
        try {
            if (!StringUtils.hasText(headers.profileId())) {
                throw new BadRequestException("X-Profile-Id required");
            }
            UUID profileId = UUID.fromString(headers.profileId());
            List<ProfileNotificationEntity> rows = onboardingService.listNotifications(profileId);
            call.trace().success(Map.of("count", rows.size()));
            return ok(rows, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
