package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Teamgram parity endpoints: leads, activities, helpdesk tickets, news feed, contracts,
 * forms, control-panel lookups, e-mail templates, webhooks and goals.
 */
@RestController
@RequiredArgsConstructor
@RequestMapping("/crm/api")
public class WorkspaceExtrasController extends CrmController {

    private final LeadService leads;
    private final TaskService tasks;
    private final TicketService tickets;
    private final FeedService feed;
    private final ContractService contracts;
    private final FormService forms;
    private final ConfigService config;

    // ----- leads -----

    @GetMapping("/leads")
    @RequirePermission("crm:leads:read")
    public ResponseEntity<ApiResponse<List<Lead>>> listLeads(@ClientHeaders ClientHeadersPayload headers,
                                                             @RequestParam(required = false) String q,
                                                             @RequestParam(required = false) String status) {
        return exec("list-leads", "GET", "/crm/api/leads", headers, null, s -> leads.list(s, q, status));
    }

    @GetMapping("/leads/{id}")
    @RequirePermission("crm:leads:read")
    public ResponseEntity<ApiResponse<Lead>> getLead(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("get-lead", "GET", "/crm/api/leads/" + id, headers, null, s -> leads.get(s, id));
    }

    @PostMapping("/leads")
    @RequirePermission("crm:leads:create")
    public ResponseEntity<ApiResponse<Lead>> createLead(@ClientHeaders ClientHeadersPayload headers, @RequestBody LeadRequest body) {
        return exec("create-lead", "POST", "/crm/api/leads", headers, body, s -> leads.create(s, body));
    }

    @PutMapping("/leads/{id}")
    @RequirePermission("crm:leads:update")
    public ResponseEntity<ApiResponse<Lead>> updateLead(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                        @RequestBody LeadRequest body) {
        return exec("update-lead", "PUT", "/crm/api/leads/" + id, headers, body, s -> leads.update(s, id, body));
    }

    @PatchMapping("/leads/{id}/status")
    @RequirePermission("crm:leads:update")
    public ResponseEntity<ApiResponse<Lead>> setLeadStatus(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                           @RequestBody LeadStatusRequest body) {
        return exec("set-lead-status", "PATCH", "/crm/api/leads/" + id + "/status", headers, body,
                s -> leads.setStatus(s, id, body.status(), body.lossReason()));
    }

    @PostMapping("/leads/{id}/convert")
    @RequirePermission("crm:leads:update")
    public ResponseEntity<ApiResponse<Opportunity>> convertLead(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("convert-lead", "POST", "/crm/api/leads/" + id + "/convert", headers, null, s -> leads.convert(s, id));
    }

    @DeleteMapping("/leads/{id}")
    @RequirePermission("crm:leads:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteLead(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-lead", "DELETE", "/crm/api/leads/" + id, headers, null, s -> {
            leads.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- activities (tasks) -----

    @GetMapping("/activities")
    @RequirePermission("crm:activities:read")
    public ResponseEntity<ApiResponse<List<Activity>>> listActivities(@ClientHeaders ClientHeadersPayload headers,
                                                                      @RequestParam(required = false) String scope,
                                                                      @RequestParam(required = false) String kind,
                                                                      @RequestParam(required = false) String q) {
        return exec("list-activities", "GET", "/crm/api/activities", headers, null, s -> tasks.list(s, scope, kind, q));
    }

    @PostMapping("/activities")
    @RequirePermission("crm:activities:create")
    public ResponseEntity<ApiResponse<List<Activity>>> createActivity(@ClientHeaders ClientHeadersPayload headers, @RequestBody ActivityRequest body) {
        return exec("create-activity", "POST", "/crm/api/activities", headers, body, s -> tasks.create(s, body));
    }

    @PutMapping("/activities/{id}")
    @RequirePermission("crm:activities:update")
    public ResponseEntity<ApiResponse<Activity>> updateActivity(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                @RequestBody ActivityRequest body) {
        return exec("update-activity", "PUT", "/crm/api/activities/" + id, headers, body, s -> tasks.update(s, id, body));
    }

    @PatchMapping("/activities/{id}/status")
    @RequirePermission("crm:activities:update")
    public ResponseEntity<ApiResponse<Activity>> setActivityStatus(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                   @RequestBody StatusRequest body) {
        return exec("set-activity-status", "PATCH", "/crm/api/activities/" + id + "/status", headers, body,
                s -> tasks.setStatus(s, id, body.status()));
    }

    @DeleteMapping("/activities/{id}")
    @RequirePermission("crm:activities:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteActivity(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-activity", "DELETE", "/crm/api/activities/" + id, headers, null, s -> {
            tasks.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- helpdesk tickets -----

    @GetMapping("/tickets")
    @RequirePermission("crm:tickets:read")
    public ResponseEntity<ApiResponse<List<Ticket>>> listTickets(@ClientHeaders ClientHeadersPayload headers,
                                                                 @RequestParam(required = false) String status,
                                                                 @RequestParam(required = false) String q) {
        return exec("list-tickets", "GET", "/crm/api/tickets", headers, null, s -> tickets.list(s, status, q));
    }

    @GetMapping("/tickets/{id}")
    @RequirePermission("crm:tickets:read")
    public ResponseEntity<ApiResponse<Ticket>> getTicket(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("get-ticket", "GET", "/crm/api/tickets/" + id, headers, null, s -> tickets.get(s, id));
    }

    @PostMapping("/tickets")
    @RequirePermission("crm:tickets:create")
    public ResponseEntity<ApiResponse<Ticket>> createTicket(@ClientHeaders ClientHeadersPayload headers, @RequestBody TicketRequest body) {
        return exec("create-ticket", "POST", "/crm/api/tickets", headers, body, s -> tickets.create(s, body));
    }

    @PutMapping("/tickets/{id}")
    @RequirePermission("crm:tickets:update")
    public ResponseEntity<ApiResponse<Ticket>> updateTicket(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                            @RequestBody TicketRequest body) {
        return exec("update-ticket", "PUT", "/crm/api/tickets/" + id, headers, body, s -> tickets.update(s, id, body));
    }

    @PatchMapping("/tickets/{id}/status")
    @RequirePermission("crm:tickets:update")
    public ResponseEntity<ApiResponse<Ticket>> setTicketStatus(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                               @RequestBody StatusRequest body) {
        return exec("set-ticket-status", "PATCH", "/crm/api/tickets/" + id + "/status", headers, body,
                s -> tickets.setStatus(s, id, body.status()));
    }

    @DeleteMapping("/tickets/{id}")
    @RequirePermission("crm:tickets:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteTicket(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-ticket", "DELETE", "/crm/api/tickets/" + id, headers, null, s -> {
            tickets.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- news feed -----

    @GetMapping("/feed")
    @RequirePermission("crm:feed:read")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> listFeed(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-feed", "GET", "/crm/api/feed", headers, null, feed::feed);
    }

    @PostMapping("/feed")
    @RequirePermission("crm:feed:create")
    public ResponseEntity<ApiResponse<Post>> createPost(@ClientHeaders ClientHeadersPayload headers, @RequestBody PostRequest body) {
        return exec("create-post", "POST", "/crm/api/feed", headers, body, s -> feed.create(s, body));
    }

    @DeleteMapping("/feed/{id}")
    @RequirePermission("crm:feed:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deletePost(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-post", "DELETE", "/crm/api/feed/" + id, headers, null, s -> {
            feed.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/feed/{id}/comments")
    @RequirePermission("crm:feed:read")
    public ResponseEntity<ApiResponse<List<PostComment>>> listComments(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("list-comments", "GET", "/crm/api/feed/" + id + "/comments", headers, null, s -> feed.comments(s, id));
    }

    @PostMapping("/feed/{id}/comments")
    @RequirePermission("crm:feed:create")
    public ResponseEntity<ApiResponse<PostComment>> addComment(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                               @RequestBody CommentRequest body) {
        return exec("add-comment", "POST", "/crm/api/feed/" + id + "/comments", headers, body, s -> feed.addComment(s, id, body));
    }

    @PostMapping("/feed/{id}/like")
    @RequirePermission("crm:feed:create")
    public ResponseEntity<ApiResponse<Map<String, Object>>> toggleLike(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("toggle-like", "POST", "/crm/api/feed/" + id + "/like", headers, null, s -> feed.toggleLike(s, id));
    }

    // ----- contracts -----

    @GetMapping("/contracts")
    @RequirePermission("crm:contracts:read")
    public ResponseEntity<ApiResponse<List<Contract>>> listContracts(@ClientHeaders ClientHeadersPayload headers,
                                                                     @RequestParam(required = false) String status,
                                                                     @RequestParam(required = false) String q) {
        return exec("list-contracts", "GET", "/crm/api/contracts", headers, null, s -> contracts.list(s, status, q));
    }

    @PostMapping("/contracts")
    @RequirePermission("crm:contracts:create")
    public ResponseEntity<ApiResponse<Contract>> createContract(@ClientHeaders ClientHeadersPayload headers, @RequestBody ContractRequest body) {
        return exec("create-contract", "POST", "/crm/api/contracts", headers, body, s -> contracts.create(s, body));
    }

    @PutMapping("/contracts/{id}")
    @RequirePermission("crm:contracts:update")
    public ResponseEntity<ApiResponse<Contract>> updateContract(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                @RequestBody ContractRequest body) {
        return exec("update-contract", "PUT", "/crm/api/contracts/" + id, headers, body, s -> contracts.update(s, id, body));
    }

    @DeleteMapping("/contracts/{id}")
    @RequirePermission("crm:contracts:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteContract(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-contract", "DELETE", "/crm/api/contracts/" + id, headers, null, s -> {
            contracts.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- forms -----

    @GetMapping("/forms")
    @RequirePermission("crm:forms:read")
    public ResponseEntity<ApiResponse<List<FormTemplate>>> listForms(@ClientHeaders ClientHeadersPayload headers,
                                                                     @RequestParam(required = false) String q) {
        return exec("list-forms", "GET", "/crm/api/forms", headers, null, s -> forms.list(s, q));
    }

    @PostMapping("/forms")
    @RequirePermission("crm:forms:create")
    public ResponseEntity<ApiResponse<FormTemplate>> createForm(@ClientHeaders ClientHeadersPayload headers, @RequestBody FormRequest body) {
        return exec("create-form", "POST", "/crm/api/forms", headers, body, s -> forms.create(s, body));
    }

    @PutMapping("/forms/{id}")
    @RequirePermission("crm:forms:update")
    public ResponseEntity<ApiResponse<FormTemplate>> updateForm(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                @RequestBody FormRequest body) {
        return exec("update-form", "PUT", "/crm/api/forms/" + id, headers, body, s -> forms.update(s, id, body));
    }

    @DeleteMapping("/forms/{id}")
    @RequirePermission("crm:forms:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteForm(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-form", "DELETE", "/crm/api/forms/" + id, headers, null, s -> {
            forms.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @PostMapping("/forms/{id}/submissions")
    @RequirePermission("crm:forms:read")
    public ResponseEntity<ApiResponse<FormSubmission>> submitForm(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                  @RequestBody FormSubmitRequest body) {
        return exec("submit-form", "POST", "/crm/api/forms/" + id + "/submissions", headers, body, s -> forms.submit(s, id, body));
    }

    @GetMapping("/forms/{id}/submissions")
    @RequirePermission("crm:forms:read")
    public ResponseEntity<ApiResponse<List<FormSubmission>>> listSubmissions(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("list-form-submissions", "GET", "/crm/api/forms/" + id + "/submissions", headers, null, s -> forms.submissions(s, id));
    }

    // ----- control panel: lookups, e-mail templates, webhooks, goals -----

    @GetMapping("/settings/lookups")
    @RequirePermission("crm:settings:read")
    public ResponseEntity<ApiResponse<List<LookupValue>>> listLookups(@ClientHeaders ClientHeadersPayload headers,
                                                                      @RequestParam(required = false) String kind) {
        return exec("list-lookups", "GET", "/crm/api/settings/lookups", headers, null, s -> config.lookups(s, kind));
    }

    @PostMapping("/settings/lookups")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<LookupValue>> createLookup(@ClientHeaders ClientHeadersPayload headers, @RequestBody LookupRequest body) {
        return exec("create-lookup", "POST", "/crm/api/settings/lookups", headers, body, s -> config.createLookup(s, body));
    }

    @PutMapping("/settings/lookups/{id}")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<LookupValue>> updateLookup(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                 @RequestBody LookupRequest body) {
        return exec("update-lookup", "PUT", "/crm/api/settings/lookups/" + id, headers, body, s -> config.updateLookup(s, id, body));
    }

    @DeleteMapping("/settings/lookups/{id}")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteLookup(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-lookup", "DELETE", "/crm/api/settings/lookups/" + id, headers, null, s -> {
            config.deleteLookup(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/settings/email-templates")
    @RequirePermission("crm:settings:read")
    public ResponseEntity<ApiResponse<List<EmailTemplate>>> listEmailTemplates(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-email-templates", "GET", "/crm/api/settings/email-templates", headers, null, config::emailTemplates);
    }

    @PostMapping("/settings/email-templates")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<EmailTemplate>> createEmailTemplate(@ClientHeaders ClientHeadersPayload headers, @RequestBody EmailTemplateRequest body) {
        return exec("create-email-template", "POST", "/crm/api/settings/email-templates", headers, body, s -> config.saveEmailTemplate(s, null, body));
    }

    @PutMapping("/settings/email-templates/{id}")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<EmailTemplate>> updateEmailTemplate(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                                          @RequestBody EmailTemplateRequest body) {
        return exec("update-email-template", "PUT", "/crm/api/settings/email-templates/" + id, headers, body, s -> config.saveEmailTemplate(s, id, body));
    }

    @DeleteMapping("/settings/email-templates/{id}")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteEmailTemplate(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-email-template", "DELETE", "/crm/api/settings/email-templates/" + id, headers, null, s -> {
            config.deleteEmailTemplate(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/settings/webhooks")
    @RequirePermission("crm:settings:read")
    public ResponseEntity<ApiResponse<List<Webhook>>> listWebhooks(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-webhooks", "GET", "/crm/api/settings/webhooks", headers, null, config::webhooks);
    }

    @PostMapping("/settings/webhooks")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Webhook>> createWebhook(@ClientHeaders ClientHeadersPayload headers, @RequestBody WebhookRequest body) {
        return exec("create-webhook", "POST", "/crm/api/settings/webhooks", headers, body, s -> config.saveWebhook(s, null, body));
    }

    @PutMapping("/settings/webhooks/{id}")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Webhook>> updateWebhook(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                              @RequestBody WebhookRequest body) {
        return exec("update-webhook", "PUT", "/crm/api/settings/webhooks/" + id, headers, body, s -> config.saveWebhook(s, id, body));
    }

    @DeleteMapping("/settings/webhooks/{id}")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteWebhook(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-webhook", "DELETE", "/crm/api/settings/webhooks/" + id, headers, null, s -> {
            config.deleteWebhook(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/goals")
    @RequirePermission("crm:goals:read")
    public ResponseEntity<ApiResponse<List<Goal>>> listGoals(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-goals", "GET", "/crm/api/goals", headers, null, config::goals);
    }

    @PostMapping("/goals")
    @RequirePermission("crm:goals:create")
    public ResponseEntity<ApiResponse<Goal>> createGoal(@ClientHeaders ClientHeadersPayload headers, @RequestBody GoalRequest body) {
        return exec("create-goal", "POST", "/crm/api/goals", headers, body, s -> config.saveGoal(s, null, body));
    }

    @PutMapping("/goals/{id}")
    @RequirePermission("crm:goals:update")
    public ResponseEntity<ApiResponse<Goal>> updateGoal(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                        @RequestBody GoalRequest body) {
        return exec("update-goal", "PUT", "/crm/api/goals/" + id, headers, body, s -> config.saveGoal(s, id, body));
    }

    @DeleteMapping("/goals/{id}")
    @RequirePermission("crm:goals:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteGoal(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-goal", "DELETE", "/crm/api/goals/" + id, headers, null, s -> {
            config.deleteGoal(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }
}
