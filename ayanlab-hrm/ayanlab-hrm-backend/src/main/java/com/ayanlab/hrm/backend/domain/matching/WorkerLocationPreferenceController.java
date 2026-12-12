package com.ayanlab.hrm.backend.domain.matching;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/hrm/api/me/location-preference")
@RequiredArgsConstructor
@Tag(name = "HRM · Location preference", description = "Worker home point and travel radius")
public class WorkerLocationPreferenceController extends BaseController {

    private static final String BASE = "/hrm/api/me/location-preference";

    private final WorkerLocationPreferenceRepository prefs;

    public record LocationPreferenceRequest(double latitude, double longitude, double radiusKm) {}

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:read")
    public ResponseEntity<ApiResponse<WorkerLocationPreference>> get(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "location-pref-get", "GET", BASE, headers, null, null);
        try {
            WorkerLocationPreference data = prefs.findByProfileId(requireProfile(call.context()))
                    .orElseThrow(() -> new BadRequestException("LOCATION_PREFERENCE_MISSING"));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:shifts:create")
    public ResponseEntity<ApiResponse<WorkerLocationPreference>> upsert(
            @RequestBody LocationPreferenceRequest body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "location-pref-put", "PUT", BASE, headers, null, null);
        try {
            if (body.latitude() < -90 || body.latitude() > 90 || body.longitude() < -180 || body.longitude() > 180) {
                throw new BadRequestException("invalid coordinates");
            }
            if (body.radiusKm() <= 0 || body.radiusKm() > 500) {
                throw new BadRequestException("radiusKm must be in (0, 500]");
            }
            UUID profileId = requireProfile(call.context());
            WorkerLocationPreference pref = prefs.findByProfileId(profileId).orElseGet(WorkerLocationPreference::new);
            pref.setProfileId(profileId);
            pref.setWorkerId(call.context().getUserId());
            pref.setLatitude(body.latitude());
            pref.setLongitude(body.longitude());
            pref.setRadiusKm(body.radiusKm());
            WorkerLocationPreference saved = prefs.save(pref);
            call.trace().success(Map.of("profileId", profileId));
            return ok(saved, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    private static UUID requireProfile(com.ayanlab.core.dto.CoreContext ctx) {
        if (ctx == null || ctx.getProfileId() == null) {
            throw new BadRequestException("profile context required");
        }
        return ctx.getProfileId();
    }
}
