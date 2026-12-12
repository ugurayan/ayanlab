package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.Company;
import com.ayanlab.crm.backend.dto.CrmDtos.CompanyRequest;
import com.ayanlab.crm.backend.service.CompanyService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequiredArgsConstructor
@RequestMapping("/crm/api/companies")
public class CompanyController extends CrmController {

    private static final String BASE = "/crm/api/companies";
    private final CompanyService service;

    @GetMapping
    @RequirePermission("crm:companies:read")
    public ResponseEntity<ApiResponse<List<Company>>> list(@ClientHeaders ClientHeadersPayload headers,
                                                           @RequestParam(required = false) String q) {
        return exec("list-companies", "GET", BASE, headers, null, s -> service.list(s, q));
    }

    @GetMapping("/{id}")
    @RequirePermission("crm:companies:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> get(@ClientHeaders ClientHeadersPayload headers,
                                                                @PathVariable UUID id) {
        return exec("get-company", "GET", BASE + "/" + id, headers, null, s -> Map.of(
                "company", service.get(s, id), "tags", service.tagsOf(s, id)));
    }

    @PostMapping
    @RequirePermission("crm:companies:create")
    public ResponseEntity<ApiResponse<Company>> create(@ClientHeaders ClientHeadersPayload headers,
                                                       @RequestBody CompanyRequest body) {
        return exec("create-company", "POST", BASE, headers, body, s -> service.create(s, body));
    }

    @PutMapping("/{id}")
    @RequirePermission("crm:companies:update")
    public ResponseEntity<ApiResponse<Company>> update(@ClientHeaders ClientHeadersPayload headers,
                                                       @PathVariable UUID id, @RequestBody CompanyRequest body) {
        return exec("update-company", "PUT", BASE + "/" + id, headers, body, s -> service.update(s, id, body));
    }

    @DeleteMapping("/{id}")
    @RequirePermission("crm:companies:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> delete(@ClientHeaders ClientHeadersPayload headers,
                                                                   @PathVariable UUID id) {
        return exec("delete-company", "DELETE", BASE + "/" + id, headers, null, s -> {
            service.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }
}
