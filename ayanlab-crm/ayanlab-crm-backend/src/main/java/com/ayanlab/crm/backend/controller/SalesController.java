package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/** Contacts, opportunities, products, quotes and orders. */
@RestController
@RequiredArgsConstructor
@RequestMapping("/crm/api")
public class SalesController extends CrmController {

    private final ContactService contacts;
    private final OpportunityService opportunities;
    private final ProductService products;
    private final QuoteService quotes;
    private final OrderService orders;

    // ----- contacts -----

    @GetMapping("/contacts")
    @RequirePermission("crm:contacts:read")
    public ResponseEntity<ApiResponse<List<Contact>>> listContacts(@ClientHeaders ClientHeadersPayload headers,
                                                                   @RequestParam(required = false) String q,
                                                                   @RequestParam(required = false) String letter,
                                                                   @RequestParam(required = false) Boolean starred) {
        return exec("list-contacts", "GET", "/crm/api/contacts", headers, null,
                s -> contacts.list(s, q, letter, starred));
    }

    @GetMapping("/contacts/{id}")
    @RequirePermission("crm:contacts:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getContact(@ClientHeaders ClientHeadersPayload headers,
                                                                       @PathVariable UUID id) {
        return exec("get-contact", "GET", "/crm/api/contacts/" + id, headers, null, s -> Map.of(
                "contact", contacts.get(s, id), "tags", contacts.tagsOf(s, id)));
    }

    @PostMapping("/contacts")
    @RequirePermission("crm:contacts:create")
    public ResponseEntity<ApiResponse<Contact>> createContact(@ClientHeaders ClientHeadersPayload headers,
                                                              @RequestBody ContactRequest body) {
        return exec("create-contact", "POST", "/crm/api/contacts", headers, body, s -> contacts.create(s, body));
    }

    @PutMapping("/contacts/{id}")
    @RequirePermission("crm:contacts:update")
    public ResponseEntity<ApiResponse<Contact>> updateContact(@ClientHeaders ClientHeadersPayload headers,
                                                              @PathVariable UUID id, @RequestBody ContactRequest body) {
        return exec("update-contact", "PUT", "/crm/api/contacts/" + id, headers, body,
                s -> contacts.update(s, id, body));
    }

    @PatchMapping("/contacts/{id}/star")
    @RequirePermission("crm:contacts:update")
    public ResponseEntity<ApiResponse<Contact>> starContact(@ClientHeaders ClientHeadersPayload headers,
                                                            @PathVariable UUID id, @RequestParam boolean starred) {
        return exec("star-contact", "PATCH", "/crm/api/contacts/" + id + "/star", headers, null,
                s -> contacts.setStarred(s, id, starred));
    }

    @DeleteMapping("/contacts/{id}")
    @RequirePermission("crm:contacts:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteContact(@ClientHeaders ClientHeadersPayload headers,
                                                                          @PathVariable UUID id) {
        return exec("delete-contact", "DELETE", "/crm/api/contacts/" + id, headers, null, s -> {
            contacts.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- opportunities -----

    @GetMapping("/opportunities")
    @RequirePermission("crm:opportunities:read")
    public ResponseEntity<ApiResponse<List<Opportunity>>> listOpportunities(@ClientHeaders ClientHeadersPayload headers,
                                                                            @RequestParam(required = false) String q,
                                                                            @RequestParam(required = false) String stage) {
        return exec("list-opportunities", "GET", "/crm/api/opportunities", headers, null,
                s -> opportunities.list(s, q, stage));
    }

    @GetMapping("/opportunities/stages")
    @RequirePermission("crm:opportunities:read")
    public ResponseEntity<ApiResponse<List<OpportunityService.Stage>>> stages(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-stages", "GET", "/crm/api/opportunities/stages", headers, null,
                s -> opportunities.stages());
    }

    @GetMapping("/opportunities/{id}")
    @RequirePermission("crm:opportunities:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getOpportunity(@ClientHeaders ClientHeadersPayload headers,
                                                                           @PathVariable UUID id) {
        return exec("get-opportunity", "GET", "/crm/api/opportunities/" + id, headers, null, s -> Map.of(
                "opportunity", opportunities.get(s, id), "tags", opportunities.tagsOf(s, id)));
    }

    @PostMapping("/opportunities")
    @RequirePermission("crm:opportunities:create")
    public ResponseEntity<ApiResponse<Opportunity>> createOpportunity(@ClientHeaders ClientHeadersPayload headers,
                                                                      @RequestBody OpportunityRequest body) {
        return exec("create-opportunity", "POST", "/crm/api/opportunities", headers, body,
                s -> opportunities.create(s, body));
    }

    @PutMapping("/opportunities/{id}")
    @RequirePermission("crm:opportunities:update")
    public ResponseEntity<ApiResponse<Opportunity>> updateOpportunity(@ClientHeaders ClientHeadersPayload headers,
                                                                      @PathVariable UUID id,
                                                                      @RequestBody OpportunityRequest body) {
        return exec("update-opportunity", "PUT", "/crm/api/opportunities/" + id, headers, body,
                s -> opportunities.update(s, id, body));
    }

    @PatchMapping("/opportunities/{id}/stage")
    @RequirePermission("crm:opportunities:update")
    public ResponseEntity<ApiResponse<Opportunity>> moveStage(@ClientHeaders ClientHeadersPayload headers,
                                                              @PathVariable UUID id, @RequestBody StageRequest body) {
        return exec("move-stage", "PATCH", "/crm/api/opportunities/" + id + "/stage", headers, body,
                s -> opportunities.moveStage(s, id, body.stage()));
    }

    @DeleteMapping("/opportunities/{id}")
    @RequirePermission("crm:opportunities:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteOpportunity(@ClientHeaders ClientHeadersPayload headers,
                                                                              @PathVariable UUID id) {
        return exec("delete-opportunity", "DELETE", "/crm/api/opportunities/" + id, headers, null, s -> {
            opportunities.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- products -----

    @GetMapping("/product-categories")
    @RequirePermission("crm:products:read")
    public ResponseEntity<ApiResponse<List<ProductCategory>>> listCategories(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-product-categories", "GET", "/crm/api/product-categories", headers, null, products::categories);
    }

    @PostMapping("/product-categories")
    @RequirePermission("crm:products:create")
    public ResponseEntity<ApiResponse<ProductCategory>> createCategory(@ClientHeaders ClientHeadersPayload headers,
                                                                       @RequestBody ProductCategoryRequest body) {
        return exec("create-product-category", "POST", "/crm/api/product-categories", headers, body,
                s -> products.createCategory(s, body));
    }

    @GetMapping("/products")
    @RequirePermission("crm:products:read")
    public ResponseEntity<ApiResponse<List<Product>>> listProducts(@ClientHeaders ClientHeadersPayload headers,
                                                                   @RequestParam(required = false) String q,
                                                                   @RequestParam(required = false) Boolean activeOnly) {
        return exec("list-products", "GET", "/crm/api/products", headers, null,
                s -> products.list(s, q, activeOnly));
    }

    @PostMapping("/products")
    @RequirePermission("crm:products:create")
    public ResponseEntity<ApiResponse<Product>> createProduct(@ClientHeaders ClientHeadersPayload headers,
                                                              @RequestBody ProductRequest body) {
        return exec("create-product", "POST", "/crm/api/products", headers, body, s -> products.create(s, body));
    }

    @PutMapping("/products/{id}")
    @RequirePermission("crm:products:update")
    public ResponseEntity<ApiResponse<Product>> updateProduct(@ClientHeaders ClientHeadersPayload headers,
                                                              @PathVariable UUID id, @RequestBody ProductRequest body) {
        return exec("update-product", "PUT", "/crm/api/products/" + id, headers, body,
                s -> products.update(s, id, body));
    }

    @DeleteMapping("/products/{id}")
    @RequirePermission("crm:products:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteProduct(@ClientHeaders ClientHeadersPayload headers,
                                                                          @PathVariable UUID id) {
        return exec("delete-product", "DELETE", "/crm/api/products/" + id, headers, null, s -> {
            products.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- quotes -----

    @GetMapping("/quotes")
    @RequirePermission("crm:quotes:read")
    public ResponseEntity<ApiResponse<List<Quote>>> listQuotes(@ClientHeaders ClientHeadersPayload headers,
                                                               @RequestParam(required = false) String q,
                                                               @RequestParam(required = false) QuoteStatus status) {
        return exec("list-quotes", "GET", "/crm/api/quotes", headers, null, s -> quotes.list(s, q, status));
    }

    @GetMapping("/quotes/{id}")
    @RequirePermission("crm:quotes:read")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getQuote(@ClientHeaders ClientHeadersPayload headers,
                                                                     @PathVariable UUID id) {
        return exec("get-quote", "GET", "/crm/api/quotes/" + id, headers, null, s -> {
            DocumentDetail<Quote> detail = quotes.get(s, id);
            return Map.of("quote", detail.document(), "lines", detail.lines(), "tags", quotes.tagsOf(s, id));
        });
    }

    @PostMapping("/quotes")
    @RequirePermission("crm:quotes:create")
    public ResponseEntity<ApiResponse<DocumentDetail<Quote>>> createQuote(@ClientHeaders ClientHeadersPayload headers,
                                                                          @RequestBody QuoteRequest body) {
        return exec("create-quote", "POST", "/crm/api/quotes", headers, body, s -> quotes.create(s, body));
    }

    @PutMapping("/quotes/{id}")
    @RequirePermission("crm:quotes:update")
    public ResponseEntity<ApiResponse<DocumentDetail<Quote>>> updateQuote(@ClientHeaders ClientHeadersPayload headers,
                                                                          @PathVariable UUID id,
                                                                          @RequestBody QuoteRequest body) {
        return exec("update-quote", "PUT", "/crm/api/quotes/" + id, headers, body, s -> quotes.update(s, id, body));
    }

    @PatchMapping("/quotes/{id}/status")
    @RequirePermission("crm:quotes:update")
    public ResponseEntity<ApiResponse<Quote>> quoteStatus(@ClientHeaders ClientHeadersPayload headers,
                                                          @PathVariable UUID id, @RequestBody StatusRequest body) {
        return exec("quote-status", "PATCH", "/crm/api/quotes/" + id + "/status", headers, body,
                s -> quotes.setStatus(s, id, body.status()));
    }

    @PostMapping("/quotes/{id}/order")
    @RequirePermission("crm:orders:create")
    public ResponseEntity<ApiResponse<DocumentDetail<SalesOrder>>> quoteToOrder(@ClientHeaders ClientHeadersPayload headers,
                                                                                @PathVariable UUID id) {
        return exec("quote-to-order", "POST", "/crm/api/quotes/" + id + "/order", headers, null,
                s -> orders.fromQuote(s, id));
    }

    @DeleteMapping("/quotes/{id}")
    @RequirePermission("crm:quotes:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteQuote(@ClientHeaders ClientHeadersPayload headers,
                                                                        @PathVariable UUID id) {
        return exec("delete-quote", "DELETE", "/crm/api/quotes/" + id, headers, null, s -> {
            quotes.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    // ----- orders -----

    @GetMapping("/orders")
    @RequirePermission("crm:orders:read")
    public ResponseEntity<ApiResponse<List<SalesOrder>>> listOrders(@ClientHeaders ClientHeadersPayload headers,
                                                                    @RequestParam(required = false) OrderDirection direction,
                                                                    @RequestParam(required = false) String q) {
        return exec("list-orders", "GET", "/crm/api/orders", headers, null, s -> orders.list(s, direction, q));
    }

    @GetMapping("/orders/{id}")
    @RequirePermission("crm:orders:read")
    public ResponseEntity<ApiResponse<DocumentDetail<SalesOrder>>> getOrder(@ClientHeaders ClientHeadersPayload headers,
                                                                            @PathVariable UUID id) {
        return exec("get-order", "GET", "/crm/api/orders/" + id, headers, null, s -> orders.get(s, id));
    }

    @PostMapping("/orders")
    @RequirePermission("crm:orders:create")
    public ResponseEntity<ApiResponse<DocumentDetail<SalesOrder>>> createOrder(@ClientHeaders ClientHeadersPayload headers,
                                                                               @RequestBody OrderRequest body) {
        return exec("create-order", "POST", "/crm/api/orders", headers, body, s -> orders.create(s, body));
    }

    @PutMapping("/orders/{id}")
    @RequirePermission("crm:orders:update")
    public ResponseEntity<ApiResponse<DocumentDetail<SalesOrder>>> updateOrder(@ClientHeaders ClientHeadersPayload headers,
                                                                               @PathVariable UUID id,
                                                                               @RequestBody OrderRequest body) {
        return exec("update-order", "PUT", "/crm/api/orders/" + id, headers, body, s -> orders.update(s, id, body));
    }

    @PatchMapping("/orders/{id}/status")
    @RequirePermission("crm:orders:update")
    public ResponseEntity<ApiResponse<SalesOrder>> orderStatus(@ClientHeaders ClientHeadersPayload headers,
                                                               @PathVariable UUID id, @RequestBody StatusRequest body) {
        return exec("order-status", "PATCH", "/crm/api/orders/" + id + "/status", headers, body,
                s -> orders.setStatus(s, id, body.status()));
    }

    @DeleteMapping("/orders/{id}")
    @RequirePermission("crm:orders:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteOrder(@ClientHeaders ClientHeadersPayload headers,
                                                                        @PathVariable UUID id) {
        return exec("delete-order", "DELETE", "/crm/api/orders/" + id, headers, null, s -> {
            orders.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }
}
