package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.InvoiceLine;
import com.ayanlab.accounting.service.InvoiceService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api/invoices")
public class InvoiceController {

    private final InvoiceService service;

    public InvoiceController(InvoiceService service) {
        this.service = service;
    }

    @GetMapping
    public List<Api.InvoiceResponse> list() {
        return service.list().stream().map(InvoiceController::view).toList();
    }

    @GetMapping("/{id}")
    public Api.InvoiceResponse get(@PathVariable Long id) {
        return view(service.get(id));
    }

    @PostMapping
    public Api.InvoiceResponse create(@Valid @RequestBody Api.InvoiceRequest req) {
        List<InvoiceService.LineInput> lines = req.lines().stream()
                .map(l -> new InvoiceService.LineInput(l.productId(), l.description(), l.quantity(),
                        l.unitPrice(), l.taxable()))
                .toList();
        return view(service.create(req.customerId(), req.issueDate(), req.dueDate(), lines));
    }

    @PostMapping("/{id}/send")
    public Api.InvoiceResponse send(@PathVariable Long id) {
        return view(service.send(id));
    }

    @PostMapping("/{id}/payments")
    public Api.InvoiceResponse pay(@PathVariable Long id, @Valid @RequestBody Api.PaymentRequest req) {
        return view(service.recordPayment(id, req.amount(), req.paidOn(), req.method(), req.accountId()));
    }

    @PostMapping("/{id}/void")
    public Api.InvoiceResponse voidInvoice(@PathVariable Long id) {
        return view(service.voidInvoice(id));
    }

    static Api.InvoiceResponse view(Invoice i) {
        return new Api.InvoiceResponse(
                i.getId(), i.getNumber(), i.getStatus().name(), i.getCustomerId(),
                i.getIssueDate(), i.getDueDate(), i.getShipState(), i.isExempt(),
                i.getSubtotal(), i.getStateTax(), i.getLocalTax(), i.getTaxTotal(),
                i.getTotal(), i.getAmountPaid(), i.balanceDue(),
                i.getLines().stream().map(InvoiceController::line).toList());
    }

    private static Api.LineResponse line(InvoiceLine l) {
        return new Api.LineResponse(l.getProductId(), l.getDescription(), l.getQuantity(),
                l.getUnitPrice(), l.getAmount(), l.isTaxable());
    }
}
