package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.Quote;
import com.ayanlab.accounting.domain.QuoteLine;
import com.ayanlab.accounting.service.InvoiceService;
import com.ayanlab.accounting.service.QuoteService;
import jakarta.validation.Valid;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api/quotes")
public class QuoteController {

    private final QuoteService service;

    public QuoteController(QuoteService service) {
        this.service = service;
    }

    @GetMapping
    public List<Map<String, Object>> list() {
        return service.list().stream().map(QuoteController::view).toList();
    }

    @GetMapping("/{id}")
    public Map<String, Object> get(@PathVariable Long id) {
        return view(service.get(id));
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Map<String, Object> create(@Valid @RequestBody Api.QuoteRequest req) {
        List<InvoiceService.LineInput> lines = req.lines().stream()
                .map(l -> new InvoiceService.LineInput(l.productId(), l.description(), l.quantity(),
                        l.unitPrice(), l.taxable()))
                .toList();
        return view(service.create(req.customerId(), req.issueDate(), req.validUntil(), req.title(),
                req.conditions(), req.currencyCode(), req.exchangeRate(), lines));
    }

    @PostMapping("/{id}/send")
    public Map<String, Object> send(@PathVariable Long id) {
        return view(service.send(id));
    }

    @PostMapping("/{id}/accept")
    public Map<String, Object> accept(@PathVariable Long id) {
        return view(service.accept(id));
    }

    @PostMapping("/{id}/reject")
    public Map<String, Object> reject(@PathVariable Long id) {
        return view(service.reject(id));
    }

    /** Teklifi faturaya dönüştürür; yanıt güncel teklifi ve oluşan faturanın numarasını döner. */
    @PostMapping("/{id}/convert")
    public Map<String, Object> convert(@PathVariable Long id) {
        var converted = service.convert(id);
        return Map.of("quote", view(converted.quote()), "invoiceId", converted.invoice().getId(),
                "invoiceNumber", converted.invoice().getNumber());
    }

    static Map<String, Object> view(Quote q) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", q.getId());
        m.put("number", q.getNumber());
        m.put("customerId", q.getCustomerId());
        m.put("title", q.getTitle() == null ? "" : q.getTitle());
        m.put("issueDate", q.getIssueDate());
        m.put("validUntil", q.getValidUntil() == null ? "" : q.getValidUntil().toString());
        m.put("status", q.getStatus());
        m.put("conditions", q.getConditions() == null ? "" : q.getConditions());
        m.put("shipState", q.getShipState() == null ? "" : q.getShipState());
        m.put("exempt", q.isExempt());
        m.put("subtotal", q.getSubtotal());
        m.put("stateTax", q.getStateTax());
        m.put("localTax", q.getLocalTax());
        m.put("taxTotal", q.getTaxTotal());
        m.put("total", q.getTotal());
        m.put("currencyCode", q.getCurrencyCode());
        m.put("exchangeRate", q.getExchangeRate());
        m.put("totalUsd", q.getTotalUsd());
        m.put("invoiceId", q.getInvoiceId() == null ? 0 : q.getInvoiceId());
        m.put("lines", q.getLines().stream().map(QuoteController::lineView).toList());
        return m;
    }

    private static Map<String, Object> lineView(QuoteLine l) {
        return Map.of(
                "productId", l.getProductId() == null ? 0 : l.getProductId(),
                "description", l.getDescription(),
                "quantity", l.getQuantity(),
                "unitPrice", l.getUnitPrice(),
                "amount", l.getAmount(),
                "taxable", l.isTaxable());
    }
}
