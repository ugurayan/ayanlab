package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.Member;
import com.ayanlab.crm.backend.dto.CrmDtos.AccessProfileRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.MemberAccessRequest;
import com.ayanlab.crm.backend.service.AccessModules;
import com.ayanlab.crm.backend.service.AccessProfileService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/** Access profiles: named sets of CRM modules, assigned to members to limit what they can open. */
@RestController
@RequestMapping("/crm/api")
@RequiredArgsConstructor
public class AccessProfileController extends CrmController {

    private final AccessProfileService service;

    @GetMapping("/access-profiles")
    @RequirePermission("crm:access:read")
    public ResponseEntity<ApiResponse<List<AccessProfileService.View>>> list(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-access-profiles", "GET", "/crm/api/access-profiles", headers, null, service::list);
    }

    @GetMapping("/access-profiles/modules")
    @RequirePermission("crm:access:read")
    public ResponseEntity<ApiResponse<List<AccessModules.Module>>> modules(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-access-modules", "GET", "/crm/api/access-profiles/modules", headers, null, s -> AccessModules.CATALOG);
    }

    @PostMapping("/access-profiles")
    @RequirePermission("crm:access:manage")
    public ResponseEntity<ApiResponse<AccessProfileService.View>> create(@ClientHeaders ClientHeadersPayload headers,
                                                                         @RequestBody AccessProfileRequest body) {
        return exec("create-access-profile", "POST", "/crm/api/access-profiles", headers, body,
                s -> service.create(s, body));
    }

    @PutMapping("/access-profiles/{id}")
    @RequirePermission("crm:access:manage")
    public ResponseEntity<ApiResponse<AccessProfileService.View>> update(@ClientHeaders ClientHeadersPayload headers,
                                                                         @PathVariable UUID id,
                                                                         @RequestBody AccessProfileRequest body) {
        return exec("update-access-profile", "PUT", "/crm/api/access-profiles/" + id, headers, body,
                s -> service.update(s, id, body));
    }

    @DeleteMapping("/access-profiles/{id}")
    @RequirePermission("crm:access:manage")
    public ResponseEntity<ApiResponse<Map<String, Object>>> delete(@ClientHeaders ClientHeadersPayload headers,
                                                                   @PathVariable UUID id) {
        return exec("delete-access-profile", "DELETE", "/crm/api/access-profiles/" + id, headers, null, s -> {
            service.delete(s, id);
            return Map.of("deleted", true);
        });
    }

    @PutMapping("/members/{id}/access-profile")
    @RequirePermission("crm:access:manage")
    public ResponseEntity<ApiResponse<Member>> assign(@ClientHeaders ClientHeadersPayload headers,
                                                      @PathVariable UUID id,
                                                      @RequestBody MemberAccessRequest body) {
        return exec("assign-access-profile", "PUT", "/crm/api/members/" + id + "/access-profile", headers, body,
                s -> service.assign(s, id, body.accessProfileId()));
    }
}
