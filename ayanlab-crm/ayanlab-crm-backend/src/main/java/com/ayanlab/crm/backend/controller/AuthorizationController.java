package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.dto.ClientHeadersPayload;

import com.ayanlab.core.annotation.ClientHeaders;

import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.provider.AuthorizationSnapshots;
import com.ayanlab.crm.backend.service.AccessModules;
import com.ayanlab.crm.backend.service.AccessProfileService;
import com.ayanlab.crm.backend.service.CrmScope;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Slf4j
@RestController("accountingAuthorizationController")
@RequestMapping("/crm/api/authorization")
@Tag(name = "CRM · AuthorizationController", description = "Current principal / auth context (CRM / accounting)")
public class AuthorizationController extends BaseController {

    private static final String BASE_PATH = "/crm/api/authorization";

    private final AccessProfileService accessProfiles;

    public AuthorizationController(AccessProfileService accessProfiles) {
        this.accessProfiles = accessProfiles;
    }

    /**
     * Which home the signed-in person gets: SYSTEM_ADMIN (platform super administrator), ORG_ADMIN
     * (organization administrator inside the CRM) or ORG_MEMBER (everyone else, including sales managers and viewers).
     */
    static String profileKind(Map<String, Object> principal, CrmScope scope) {
        Set<String> roles = new java.util.HashSet<>();
        Object raw = principal.get("roles");
        if (raw instanceof Collection<?> c) c.forEach(r -> roles.add(String.valueOf(r)));
        if (roles.contains("SUPER_ADMIN") || roles.contains("ADMIN")) return "SYSTEM_ADMIN";
        if (scope.admin() || roles.contains("ORGANIZATION_ADMINISTRATOR")) return "ORG_ADMIN";
        return "ORG_MEMBER";
    }

    @GetMapping("/context")
    public ResponseEntity<ApiResponse<Map<String, Object>>> context(
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "get-authorization-context", "GET", BASE_PATH + "/context", headers, null, null);
        try {
            Map<String, Object> data = new LinkedHashMap<>(AuthorizationSnapshots.currentPrincipal());
            if (call.context().getOrgId() == null) {
                // Sign-up wizard: the user has no organisation yet, so there is no CRM scope to check. Modules unlock
                // once an organisation is chosen and the user signs in again.
                data.put("modules", new ArrayList<>());
                data.put("restricted", true);
                data.put("moduleCatalog", AccessModules.CATALOG);
                data.put("profileKind", "ORG_MEMBER");
            } else {
                CrmScope scope = CrmScope.of(call.context());
                Set<String> allowed = accessProfiles.allowedModules(scope);
                List<String> modules = AccessModules.CATALOG.stream().map(AccessModules.Module::key)
                        .filter(k -> allowed == null || allowed.contains(k)).toList();
                data.put("modules", new ArrayList<>(modules));
                data.put("restricted", allowed != null);
                data.put("moduleCatalog", AccessModules.CATALOG);
                data.put("profileKind", profileKind(data, scope));
            }
            ResponseEntity<ApiResponse<Map<String, Object>>> response = okBody(data, call.context());
            call.trace().success(Map.of("success", true));
            return response;
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
