package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.DocumentType;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.service.OpportunityService;
import com.ayanlab.crm.backend.service.RecordExtrasService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;

/** Teamgram-parity sub-resources: addresses, contact points, special dates, relations, fulfilments, invoice drafts, automations, form approvals. */
@RestController
@RequestMapping("/crm/api")
@RequiredArgsConstructor
public class CrmExtrasController extends CrmController {

    private final RecordExtrasService extras;
    private final OpportunityService opportunities;

    // ----- record-level sub-resources -----

    @GetMapping("/records/{type}/{id}/addresses")
    public ResponseEntity<ApiResponse<List<Address>>> addresses(@ClientHeaders ClientHeadersPayload headers,
                                                                @PathVariable String type, @PathVariable UUID id) {
        return exec("list-addresses", "GET", path(type, id, "addresses"), headers, null,
                s -> extras.addresses(s, record(type), id));
    }

    @PostMapping("/records/{type}/{id}/addresses")
    public ResponseEntity<ApiResponse<Address>> addAddress(@ClientHeaders ClientHeadersPayload headers,
                                                           @PathVariable String type, @PathVariable UUID id,
                                                           @RequestBody AddressRequest body) {
        return exec("create-address", "POST", path(type, id, "addresses"), headers, body,
                s -> extras.saveAddress(s, record(type), id, null, body));
    }

    @PutMapping("/records/{type}/{id}/addresses/{addressId}")
    public ResponseEntity<ApiResponse<Address>> updateAddress(@ClientHeaders ClientHeadersPayload headers,
                                                              @PathVariable String type, @PathVariable UUID id,
                                                              @PathVariable UUID addressId, @RequestBody AddressRequest body) {
        return exec("update-address", "PUT", path(type, id, "addresses"), headers, body,
                s -> extras.saveAddress(s, record(type), id, addressId, body));
    }

    @DeleteMapping("/records/{type}/{id}/addresses/{addressId}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteAddress(@ClientHeaders ClientHeadersPayload headers,
                                                                          @PathVariable String type, @PathVariable UUID id,
                                                                          @PathVariable UUID addressId) {
        return exec("delete-address", "DELETE", path(type, id, "addresses"), headers, null, s -> {
            extras.deleteAddress(s, record(type), id, addressId);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/records/{type}/{id}/contact-points")
    public ResponseEntity<ApiResponse<List<ContactPoint>>> contactPoints(@ClientHeaders ClientHeadersPayload headers,
                                                                         @PathVariable String type, @PathVariable UUID id) {
        return exec("list-contact-points", "GET", path(type, id, "contact-points"), headers, null,
                s -> extras.contactPoints(s, record(type), id));
    }

    @PostMapping("/records/{type}/{id}/contact-points")
    public ResponseEntity<ApiResponse<ContactPoint>> addContactPoint(@ClientHeaders ClientHeadersPayload headers,
                                                                     @PathVariable String type, @PathVariable UUID id,
                                                                     @RequestBody ContactPointRequest body) {
        return exec("create-contact-point", "POST", path(type, id, "contact-points"), headers, body,
                s -> extras.saveContactPoint(s, record(type), id, null, body));
    }

    @PutMapping("/records/{type}/{id}/contact-points/{pointId}")
    public ResponseEntity<ApiResponse<ContactPoint>> updateContactPoint(@ClientHeaders ClientHeadersPayload headers,
                                                                        @PathVariable String type, @PathVariable UUID id,
                                                                        @PathVariable UUID pointId,
                                                                        @RequestBody ContactPointRequest body) {
        return exec("update-contact-point", "PUT", path(type, id, "contact-points"), headers, body,
                s -> extras.saveContactPoint(s, record(type), id, pointId, body));
    }

    @DeleteMapping("/records/{type}/{id}/contact-points/{pointId}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteContactPoint(@ClientHeaders ClientHeadersPayload headers,
                                                                               @PathVariable String type, @PathVariable UUID id,
                                                                               @PathVariable UUID pointId) {
        return exec("delete-contact-point", "DELETE", path(type, id, "contact-points"), headers, null, s -> {
            extras.deleteContactPoint(s, record(type), id, pointId);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/records/{type}/{id}/special-dates")
    public ResponseEntity<ApiResponse<List<SpecialDate>>> specialDates(@ClientHeaders ClientHeadersPayload headers,
                                                                       @PathVariable String type, @PathVariable UUID id) {
        return exec("list-special-dates", "GET", path(type, id, "special-dates"), headers, null,
                s -> extras.specialDates(s, record(type), id));
    }

    @PostMapping("/records/{type}/{id}/special-dates")
    public ResponseEntity<ApiResponse<SpecialDate>> addSpecialDate(@ClientHeaders ClientHeadersPayload headers,
                                                                   @PathVariable String type, @PathVariable UUID id,
                                                                   @RequestBody SpecialDateRequest body) {
        return exec("create-special-date", "POST", path(type, id, "special-dates"), headers, body,
                s -> extras.saveSpecialDate(s, record(type), id, null, body));
    }

    @PutMapping("/records/{type}/{id}/special-dates/{dateId}")
    public ResponseEntity<ApiResponse<SpecialDate>> updateSpecialDate(@ClientHeaders ClientHeadersPayload headers,
                                                                      @PathVariable String type, @PathVariable UUID id,
                                                                      @PathVariable UUID dateId,
                                                                      @RequestBody SpecialDateRequest body) {
        return exec("update-special-date", "PUT", path(type, id, "special-dates"), headers, body,
                s -> extras.saveSpecialDate(s, record(type), id, dateId, body));
    }

    @DeleteMapping("/records/{type}/{id}/special-dates/{dateId}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteSpecialDate(@ClientHeaders ClientHeadersPayload headers,
                                                                              @PathVariable String type, @PathVariable UUID id,
                                                                              @PathVariable UUID dateId) {
        return exec("delete-special-date", "DELETE", path(type, id, "special-dates"), headers, null, s -> {
            extras.deleteSpecialDate(s, record(type), id, dateId);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/records/{type}/{id}/relations")
    public ResponseEntity<ApiResponse<List<RecordLink>>> relations(@ClientHeaders ClientHeadersPayload headers,
                                                                   @PathVariable String type, @PathVariable UUID id) {
        return exec("list-relations", "GET", path(type, id, "relations"), headers, null,
                s -> extras.relations(s, record(type), id));
    }

    @PostMapping("/records/{type}/{id}/relations")
    public ResponseEntity<ApiResponse<RecordLink>> addRelation(@ClientHeaders ClientHeadersPayload headers,
                                                               @PathVariable String type, @PathVariable UUID id,
                                                               @RequestBody RecordLinkRequest body) {
        return exec("create-relation", "POST", path(type, id, "relations"), headers, body,
                s -> extras.addRelation(s, record(type), id, body));
    }

    @DeleteMapping("/records/{type}/{id}/relations/{linkId}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> removeRelation(@ClientHeaders ClientHeadersPayload headers,
                                                                           @PathVariable String type, @PathVariable UUID id,
                                                                           @PathVariable UUID linkId) {
        return exec("delete-relation", "DELETE", path(type, id, "relations"), headers, null, s -> {
            extras.removeRelation(s, record(type), id, linkId);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- opportunity status (won / lost / on hold / abandoned / cancelled) -----

    @PatchMapping("/opportunities/{id}/status")
    public ResponseEntity<ApiResponse<Opportunity>> opportunityStatus(@ClientHeaders ClientHeadersPayload headers,
                                                                      @PathVariable UUID id,
                                                                      @RequestBody OpportunityStatusRequest body) {
        return exec("set-opportunity-status", "PATCH", "/crm/api/opportunities/" + id + "/status", headers, body,
                s -> opportunities.changeStatus(s, id, body.status()));
    }

    // ----- order fulfilments -----

    @GetMapping("/orders/{id}/fulfillments")
    public ResponseEntity<ApiResponse<List<OrderFulfillment>>> fulfillments(@ClientHeaders ClientHeadersPayload headers,
                                                                            @PathVariable UUID id) {
        return exec("list-fulfillments", "GET", "/crm/api/orders/" + id + "/fulfillments", headers, null,
                s -> extras.fulfillments(s, id));
    }

    @PostMapping("/orders/{id}/fulfillments")
    public ResponseEntity<ApiResponse<OrderFulfillment>> addFulfillment(@ClientHeaders ClientHeadersPayload headers,
                                                                        @PathVariable UUID id,
                                                                        @RequestBody FulfillmentRequest body) {
        return exec("create-fulfillment", "POST", "/crm/api/orders/" + id + "/fulfillments", headers, body,
                s -> extras.addFulfillment(s, id, body));
    }

    @PutMapping("/orders/{id}/fulfillments/{fulfillmentId}")
    public ResponseEntity<ApiResponse<OrderFulfillment>> updateFulfillment(@ClientHeaders ClientHeadersPayload headers,
                                                                           @PathVariable UUID id,
                                                                           @PathVariable UUID fulfillmentId,
                                                                           @RequestBody FulfillmentRequest body) {
        return exec("update-fulfillment", "PUT", "/crm/api/orders/" + id + "/fulfillments", headers, body,
                s -> extras.updateFulfillment(s, id, fulfillmentId, body));
    }

    // ----- invoice drafts -----

    @GetMapping({"/quotes/{id}/invoice-drafts", "/orders/{id}/invoice-drafts"})
    public ResponseEntity<ApiResponse<List<InvoiceDraft>>> invoiceDrafts(@ClientHeaders ClientHeadersPayload headers,
                                                                         @PathVariable UUID id,
                                                                         jakarta.servlet.http.HttpServletRequest request) {
        DocumentType type = documentType(request.getRequestURI());
        return exec("list-invoice-drafts", "GET", request.getRequestURI(), headers, null,
                s -> extras.invoiceDrafts(s, type, id));
    }

    @PostMapping({"/quotes/{id}/invoice-drafts", "/orders/{id}/invoice-drafts"})
    public ResponseEntity<ApiResponse<InvoiceDraft>> createInvoiceDraft(@ClientHeaders ClientHeadersPayload headers,
                                                                        @PathVariable UUID id,
                                                                        @RequestBody InvoiceDraftRequest body,
                                                                        jakarta.servlet.http.HttpServletRequest request) {
        DocumentType type = documentType(request.getRequestURI());
        return exec("create-invoice-draft", "POST", request.getRequestURI(), headers, body,
                s -> extras.createInvoiceDraft(s, type, id, body));
    }

    // ----- automations -----

    @GetMapping("/automations")
    public ResponseEntity<ApiResponse<List<Automation>>> automations(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-automations", "GET", "/crm/api/automations", headers, null, extras::automations);
    }

    @PostMapping("/automations")
    public ResponseEntity<ApiResponse<Automation>> createAutomation(@ClientHeaders ClientHeadersPayload headers,
                                                                    @RequestBody AutomationRequest body) {
        return exec("create-automation", "POST", "/crm/api/automations", headers, body,
                s -> extras.saveAutomation(s, null, body));
    }

    @PutMapping("/automations/{id}")
    public ResponseEntity<ApiResponse<Automation>> updateAutomation(@ClientHeaders ClientHeadersPayload headers,
                                                                    @PathVariable UUID id,
                                                                    @RequestBody AutomationRequest body) {
        return exec("update-automation", "PUT", "/crm/api/automations/" + id, headers, body,
                s -> extras.saveAutomation(s, id, body));
    }

    @DeleteMapping("/automations/{id}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteAutomation(@ClientHeaders ClientHeadersPayload headers,
                                                                             @PathVariable UUID id) {
        return exec("delete-automation", "DELETE", "/crm/api/automations/" + id, headers, null, s -> {
            extras.deleteAutomation(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- form approvals -----

    @GetMapping("/forms/submissions/{id}/approvals")
    public ResponseEntity<ApiResponse<List<FormApproval>>> approvals(@ClientHeaders ClientHeadersPayload headers,
                                                                     @PathVariable UUID id) {
        return exec("list-form-approvals", "GET", "/crm/api/forms/submissions/" + id + "/approvals", headers, null,
                s -> extras.approvals(s, id));
    }

    @PostMapping("/forms/submissions/{id}/approvals")
    public ResponseEntity<ApiResponse<FormApproval>> decide(@ClientHeaders ClientHeadersPayload headers,
                                                            @PathVariable UUID id,
                                                            @RequestBody ApprovalDecisionRequest body) {
        return exec("decide-form-approval", "POST", "/crm/api/forms/submissions/" + id + "/approvals", headers, body,
                s -> extras.decide(s, id, body));
    }

    // ----- helpers -----

    private static RecordType record(String raw) {
        try {
            return RecordType.valueOf(raw.trim().toUpperCase(Locale.ROOT));
        } catch (IllegalArgumentException e) {
            throw new com.ayanlab.core.exception.BadRequestException("Unknown record type: " + raw);
        }
    }

    private static DocumentType documentType(String uri) {
        return uri.contains("/quotes/") ? DocumentType.QUOTE : DocumentType.ORDER;
    }

    private static String path(String type, UUID id, String leaf) {
        return "/crm/api/records/" + type + "/" + id + "/" + leaf;
    }
}
