package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.condition.AuthPlatformApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.Department;
import com.ayanlab.core.service.IDepartmentService;
import com.ayanlab.core.constant.ApiPathPrefixes;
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
 * REST endpoints for departments of an organisation, under /core/api/departments.
 * Create (POST), update (PUT /{id}), list (GET), get one (GET /{id}) and delete (DELETE /{id}) where the
 * controller defines them. Bodies and replies use ApiResponse. The caller's CoreContext comes from the
 * @ClientHeaders argument, and the work is done by the matching service.
 * Access: NO permission annotation. Any signed-in user can call these endpoints; the service does no role or permission check either. SECURITY NOTE: review before production use.
 * Also GET /organization/{organizationId} lists the departments of one organisation.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Slf4j
@AuthPlatformApi
@RestController
@RequestMapping(ApiPathPrefixes.AUTH + "/departments")
@Tag(name = "Auth · Department", description = "Organization departments (tmp/auth)")
@RequiredArgsConstructor
public class DepartmentController extends BaseController {

    private static final String BASE = ApiPathPrefixes.AUTH + "/departments";
    private final IDepartmentService departmentService;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Department>> create(@RequestBody Department body, @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "create-department", "POST", BASE, headers, body, null);
        Department created = departmentService.create(body, call.context());
        call.trace().success(Map.of("id", created.getId()));
        return ok(created, call.context());
    }

    @PutMapping(value = "{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Department>> update(@PathVariable UUID id, @RequestBody Department body, @ClientHeaders ClientHeadersPayload headers) {
        body.setId(id);
        var call = tracedCall(log, "update-department", "PUT", BASE + "/{id}", headers, body, Map.of("id", id));
        return ok(departmentService.update(body, call.context()), call.context());
    }

    @GetMapping(value = "organization/{organizationId}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<Department>>> byOrg(@PathVariable UUID organizationId, @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "list-departments", "GET", BASE, headers, null, Map.of("organizationId", organizationId));
        List<Department> data = departmentService.findByOrganizationId(organizationId, call.context());
        return ok(data, call.context());
    }

    @GetMapping(value = "{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Department>> get(@PathVariable UUID id, @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "get-department", "GET", BASE + "/{id}", headers, null, Map.of("id", id));
        return ok(departmentService.findById(id, call.context()), call.context());
    }

    @DeleteMapping(value = "{id}")
    public ResponseEntity<ApiResponse<Object>> delete(@PathVariable UUID id,
            @RequestParam(name = "hard", defaultValue = "false") boolean hard,
            @ClientHeaders ClientHeadersPayload headers) {
        var call = tracedCall(log, "delete-department", "DELETE", BASE + "/{id}", headers, null, Map.of("id", id));
        if (hard) {
            departmentService.hardDeleteById(id, call.context());
            } else {
            departmentService.deleteById(id, call.context());
            }
        return ok(null, call.context());
    }
}