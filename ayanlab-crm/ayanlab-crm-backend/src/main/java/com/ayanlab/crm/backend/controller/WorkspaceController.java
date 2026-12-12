package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

/** Dashboard, reports, departments and members, reminders, tags, settings and feedback. */
@RestController
@RequiredArgsConstructor
@RequestMapping("/crm/api")
public class WorkspaceController extends CrmController {

    private final ReportService reports;
    private final DirectoryService directory;
    private final ActivityService activity;
    private final TagService tags;
    private final SettingsService settings;

    // ----- dashboard & reports -----

    @GetMapping("/dashboard")
    @RequirePermission("crm:dashboard:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> dashboard(@ClientHeaders ClientHeadersPayload headers) {
        return exec("dashboard", "GET", "/crm/api/dashboard", headers, null, reports::dashboard);
    }

    @GetMapping("/reports/pipeline")
    @RequirePermission("crm:reports:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> pipelineReport(@ClientHeaders ClientHeadersPayload headers) {
        return exec("pipeline-report", "GET", "/crm/api/reports/pipeline", headers, null, reports::pipeline);
    }

    @GetMapping("/reports/revenue")
    @RequirePermission("crm:reports:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> revenueReport(@ClientHeaders ClientHeadersPayload headers,
                                                                                @RequestParam(defaultValue = "6") int months) {
        return exec("revenue-report", "GET", "/crm/api/reports/revenue", headers, null,
                s -> reports.revenue(s, months));
    }

    // ----- departments & members -----

    @GetMapping("/departments")
    @RequirePermission("crm:departments:read")
    public ResponseEntity<ApiResponse<List<Department>>> departments(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-departments", "GET", "/crm/api/departments", headers, null, directory::departments);
    }

    @PostMapping("/departments")
    @RequirePermission("crm:departments:create")
    public ResponseEntity<ApiResponse<Department>> createDepartment(@ClientHeaders ClientHeadersPayload headers,
                                                                    @RequestBody DepartmentRequest body) {
        return exec("create-department", "POST", "/crm/api/departments", headers, body,
                s -> directory.createDepartment(s, body));
    }

    @PutMapping("/departments/{id}")
    @RequirePermission("crm:departments:update")
    public ResponseEntity<ApiResponse<Department>> updateDepartment(@ClientHeaders ClientHeadersPayload headers,
                                                                    @PathVariable UUID id,
                                                                    @RequestBody DepartmentRequest body) {
        return exec("update-department", "PUT", "/crm/api/departments/" + id, headers, body,
                s -> directory.updateDepartment(s, id, body));
    }

    @DeleteMapping("/departments/{id}")
    @RequirePermission("crm:departments:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteDepartment(@ClientHeaders ClientHeadersPayload headers,
                                                                             @PathVariable UUID id) {
        return exec("delete-department", "DELETE", "/crm/api/departments/" + id, headers, null, s -> {
            directory.deleteDepartment(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/members")
    @RequirePermission("crm:members:read")
    public ResponseEntity<ApiResponse<List<Member>>> members(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-members", "GET", "/crm/api/members", headers, null, directory::members);
    }

    @GetMapping("/members/me")
    @RequirePermission("crm:members:read")
    public ResponseEntity<ApiResponse<Optional<Member>>> me(@ClientHeaders ClientHeadersPayload headers) {
        return exec("get-member-me", "GET", "/crm/api/members/me", headers, null, directory::me);
    }

    @PutMapping("/members/{id}")
    @RequirePermission("crm:members:update")
    public ResponseEntity<ApiResponse<Member>> updateMember(@ClientHeaders ClientHeadersPayload headers,
                                                            @PathVariable UUID id, @RequestBody MemberRequest body) {
        return exec("update-member", "PUT", "/crm/api/members/" + id, headers, body,
                s -> directory.updateMember(s, id, body));
    }

    // ----- reminders -----

    @GetMapping("/reminders")
    @RequirePermission("crm:reminders:read")
    public ResponseEntity<ApiResponse<List<Reminder>>> reminders(@ClientHeaders ClientHeadersPayload headers,
                                                                 @RequestParam(defaultValue = "false") boolean openOnly) {
        return exec("list-reminders", "GET", "/crm/api/reminders", headers, null,
                s -> activity.reminders(s, openOnly));
    }

    @PostMapping("/reminders")
    @RequirePermission("crm:reminders:create")
    public ResponseEntity<ApiResponse<Reminder>> createReminder(@ClientHeaders ClientHeadersPayload headers,
                                                                @RequestBody ReminderRequest body) {
        return exec("create-reminder", "POST", "/crm/api/reminders", headers, body,
                s -> activity.createReminder(s, body));
    }

    @PutMapping("/reminders/{id}")
    @RequirePermission("crm:reminders:update")
    public ResponseEntity<ApiResponse<Reminder>> updateReminder(@ClientHeaders ClientHeadersPayload headers,
                                                                @PathVariable UUID id, @RequestBody ReminderRequest body) {
        return exec("update-reminder", "PUT", "/crm/api/reminders/" + id, headers, body,
                s -> activity.updateReminder(s, id, body));
    }

    @DeleteMapping("/reminders/{id}")
    @RequirePermission("crm:reminders:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteReminder(@ClientHeaders ClientHeadersPayload headers,
                                                                           @PathVariable UUID id) {
        return exec("delete-reminder", "DELETE", "/crm/api/reminders/" + id, headers, null, s -> {
            activity.deleteReminder(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- tag catalog -----

    @GetMapping("/tags")
    @RequirePermission("crm:tags:read")
    public ResponseEntity<ApiResponse<List<TagCatalog>>> tagCatalog(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-tags", "GET", "/crm/api/tags", headers, null, tags::catalog);
    }

    @PostMapping("/tags")
    @RequirePermission("crm:tags:create")
    public ResponseEntity<ApiResponse<TagCatalog>> createTag(@ClientHeaders ClientHeadersPayload headers,
                                                             @RequestBody TagRequest body) {
        return exec("create-tag", "POST", "/crm/api/tags", headers, body, s -> tags.createCatalogEntry(s, body));
    }

    @PutMapping("/tags/{id}")
    @RequirePermission("crm:tags:update")
    public ResponseEntity<ApiResponse<TagCatalog>> updateTag(@ClientHeaders ClientHeadersPayload headers,
                                                             @PathVariable UUID id, @RequestBody TagRequest body) {
        return exec("update-tag", "PUT", "/crm/api/tags/" + id, headers, body,
                s -> tags.updateCatalogEntry(s, id, body));
    }

    @DeleteMapping("/tags/{id}")
    @RequirePermission("crm:tags:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteTag(@ClientHeaders ClientHeadersPayload headers,
                                                                      @PathVariable UUID id) {
        return exec("delete-tag", "DELETE", "/crm/api/tags/" + id, headers, null, s -> {
            tags.deleteCatalogEntry(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- settings & feedback -----

    @GetMapping("/settings/preferences")
    @RequirePermission("crm:settings:read")
    public ResponseEntity<ApiResponse<Map<String, String>>> preferences(@ClientHeaders ClientHeadersPayload headers) {
        return exec("get-preferences", "GET", "/crm/api/settings/preferences", headers, null, settings::preferences);
    }

    @PutMapping("/settings/preferences")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, String>>> savePreferences(@ClientHeaders ClientHeadersPayload headers,
                                                                            @RequestBody PreferencesRequest body) {
        return exec("save-preferences", "PUT", "/crm/api/settings/preferences", headers, body,
                s -> settings.savePreferences(s, body.preferences()));
    }

    @PostMapping("/settings/feedback")
    @RequirePermission("crm:feedback:create")
    public ResponseEntity<ApiResponse<Feedback>> feedback(@ClientHeaders ClientHeadersPayload headers,
                                                          @RequestBody FeedbackRequest body) {
        if (body == null) throw new BadRequestException("Feedback message is required");
        return exec("send-feedback", "POST", "/crm/api/settings/feedback", headers, null,
                s -> settings.submitFeedback(s, body.message()));
    }

    @GetMapping("/health")
    public ResponseEntity<ApiResponse<String>> health(@ClientHeaders ClientHeadersPayload headers) {
        return exec("health", "GET", "/crm/api/health", headers, null, s -> "CRM service is running");
    }
}
