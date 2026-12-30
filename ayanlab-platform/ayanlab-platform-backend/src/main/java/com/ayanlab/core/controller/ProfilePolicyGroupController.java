package com.ayanlab.core.controller;

import com.ayanlab.core.condition.AuthPlatformApi;
import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.ProfilePolicyGroup;
import com.ayanlab.core.service.IProfilePolicyGroupService;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * REST endpoints for policy groups given to a profile, under /core/api/profile-policy-groups.
 * Create (POST), update (PUT /{id}), list (GET), get one (GET /{id}) and delete (DELETE /{id}) where the
 * controller defines them. Bodies and replies use ApiResponse. The caller's CoreContext comes from the
 * @ClientHeaders argument, and the work is done by the matching service.
 * Access: protected by @RequirePermission on each method (see the annotations for the exact permission codes).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Slf4j
@AuthPlatformApi
@RestController
@RequestMapping(ApiPathPrefixes.AUTH + "/profile-policy-groups")
@RequirePermission("core:profiles:manage")
@Tag(name = "Auth · ProfilePolicyGroupController", description = "Profile to policy group assignments")
@RequiredArgsConstructor
public class ProfilePolicyGroupController extends BaseController {

    private static final String BASE_PATH = ApiPathPrefixes.AUTH + "/profile-policy-groups";
    private final IProfilePolicyGroupService profilePolicyGroupService;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<ProfilePolicyGroup>> create(
            @RequestBody ProfilePolicyGroup item,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "create-profile-policy-group", "POST", BASE_PATH, headers, item, null);
        try {
            return ok(profilePolicyGroupService.create(item, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PutMapping(value = "{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<ProfilePolicyGroup>> update(
            @PathVariable UUID id,
            @RequestBody ProfilePolicyGroup item,
            @ClientHeaders ClientHeadersPayload headers) {
        item.setId(id);
        TracedCall call = tracedCall(log, "update-profile-policy-group", "PUT", BASE_PATH + "/{id}", headers, item, Map.of("id", id));
        try {
            return ok(profilePolicyGroupService.update(item, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @RequirePermission({"core:profiles:read", "core:profiles:manage"})

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<ProfilePolicyGroup>>> listByProfile(
            @RequestParam UUID profileId,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "list-profile-policy-groups", "GET", BASE_PATH, headers, null, Map.of("profileId", profileId));
        try {
            List<ProfilePolicyGroup> data = profilePolicyGroupService.findByProfileId(profileId, call.context());
            call.trace().success(Map.of("count", data.size(), "success", true));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @RequirePermission({"core:profiles:read", "core:profiles:manage"})

    @GetMapping(value = "{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<ProfilePolicyGroup>> getById(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "get-profile-policy-group", "GET", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            return ok(profilePolicyGroupService.findById(id, call.context()), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @DeleteMapping("{id}")
    public ResponseEntity<ApiResponse<Object>> deleteById(
            @PathVariable UUID id,
            @RequestParam(name = "hard", defaultValue = "false") boolean hard,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "delete-profile-policy-group", "DELETE", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            if (hard) {
            profilePolicyGroupService.hardDeleteById(id, call.context());
            } else {
            profilePolicyGroupService.deleteById(id, call.context());
            }
            return ok(null, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
