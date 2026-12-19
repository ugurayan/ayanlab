package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Business;
import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.InvoiceLine;
import com.ayanlab.accounting.domain.InvoiceStatus;
import com.ayanlab.accounting.domain.Payment;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.InvoiceRepository;
import com.ayanlab.accounting.repository.PaymentRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import com.ayanlab.accounting.tax.TaxCalculator;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.Year;
import java.util.ArrayList;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class InvoiceService {

    public record LineInput(Long productId, String description, BigDecimal quantity,
                            BigDecimal unitPrice, Boolean taxable) {
    }

    private final InvoiceRepository invoices;
    private final PaymentRepository payments;
    private final CustomerRepository customers;
    private final ProductRepository products;
    private final BusinessService business;
    private final TaxService tax;
    private final CashAccountService cashAccounts;

    public InvoiceService(InvoiceRepository invoices, PaymentRepository payments,
                          CustomerRepository customers, ProductRepository products,
                          BusinessService business, TaxService tax, CashAccountService cashAccounts) {
        this.invoices = invoices;
        this.payments = payments;
        this.customers = customers;
        this.products = products;
        this.business = business;
        this.tax = tax;
        this.cashAccounts = cashAccounts;
    }

    @Transactional(readOnly = true)
    public List<Invoice> list() {
        return invoices.findAllByOrderByIssueDateDescIdDesc();
    }

    @Transactional(readOnly = true)
    public Invoice get(Long id) {
        return invoices.findById(id).orElseThrow(() -> ApiException.notFound("Fatura"));
    }

    @Transactional(readOnly = true)
    public List<Payment> paymentsOf(Long invoiceId) {
        return payments.findByInvoiceIdOrderByPaidOnAsc(invoiceId);
    }

    /** Taslak fatura oluşturur ve vergiyi hesaplayıp fatura üzerinde saklar. */
    @Transactional
    public Invoice create(Long customerId, LocalDate issueDate, LocalDate dueDate, List<LineInput> inputs) {
        Customer customer = customers.findById(customerId)
                .orElseThrow(() -> ApiException.notFound("Müşteri"));
        Business biz = business.get();
        if (inputs == null || inputs.isEmpty()) {
            throw ApiException.badRequest("En az bir fatura satırı gerekli");
        }

        Invoice inv = new Invoice();
        inv.setNumber(nextNumber(issueDate));
        inv.setCustomerId(customer.getId());
        inv.setIssueDate(issueDate);
        inv.setDueDate(dueDate);
        inv.setShipState(customer.getShipState());
        inv.setLocalityCode(customer.getLocalityCode());
        inv.setExempt(customer.getExemptionCertificate() != null
                && !customer.getExemptionCertificate().isBlank());

        List<TaxCalculator.Line> taxLines = new ArrayList<>();
        BigDecimal subtotal = BigDecimal.ZERO;
        for (LineInput in : inputs) {
            InvoiceLine line = buildLine(inv, in);
            subtotal = subtotal.add(line.getAmount());
            taxLines.add(new TaxCalculator.Line(line.getAmount(), line.isTaxable()));
            inv.getLines().add(line);
        }

        applyTax(inv, biz, taxLines, subtotal);
        inv.setStatus(InvoiceStatus.DRAFT);
        return invoices.save(inv);
    }

    @Transactional
    public Invoice send(Long id) {
        Invoice inv = get(id);
        if (inv.getStatus() != InvoiceStatus.DRAFT) {
            throw new ApiException(HttpStatus.CONFLICT, "Sadece taslak fatura gönderilebilir");
        }
        inv.setStatus(InvoiceStatus.SENT);
        return inv;
    }

    @Transactional
    public Invoice recordPayment(Long id, BigDecimal amount, LocalDate paidOn, String method) {
        return recordPayment(id, amount, paidOn, method, null);
    }

    /** accountId boşsa ödeme varsayılan kasa/bankaya yazılır. */
    @Transactional
    public Invoice recordPayment(Long id, BigDecimal amount, LocalDate paidOn, String method, Long accountId) {
        Invoice inv = get(id);
        if (inv.getStatus() == InvoiceStatus.DRAFT || inv.getStatus() == InvoiceStatus.VOID) {
            throw new ApiException(HttpStatus.CONFLICT, "Taslak veya iptal faturaya ödeme kaydedilemez");
        }
        if (amount == null || amount.signum() <= 0) {
            throw ApiException.badRequest("Ödeme tutarı pozitif olmalı");
        }
        if (amount.compareTo(inv.balanceDue()) > 0) {
            throw ApiException.badRequest("Ödeme kalan tutardan büyük olamaz: " + inv.balanceDue());
        }
        Payment p = new Payment();
        p.setInvoiceId(inv.getId());
        p.setAmount(amount);
        p.setPaidOn(paidOn);
        p.setMethod(method);
        Long account = accountId != null ? cashAccounts.get(accountId).getId()
                : cashAccounts.defaultAccount().map(a -> a.getId()).orElse(null);
        if (accountId != null && !cashAccounts.get(accountId).isActive()) {
            throw ApiException.badRequest("Pasif hesaba ödeme kaydedilemez");
        }
        p.setAccountId(account);
        payments.save(p);

        inv.setAmountPaid(inv.getAmountPaid().add(amount));
        inv.setStatus(inv.balanceDue().signum() == 0 ? InvoiceStatus.PAID : InvoiceStatus.PARTIALLY_PAID);
        return inv;
    }

    @Transactional
    public Invoice voidInvoice(Long id) {
        Invoice inv = get(id);
        if (inv.getStatus() == InvoiceStatus.PAID || inv.getAmountPaid().signum() > 0) {
            throw new ApiException(HttpStatus.CONFLICT, "Ödemesi olan fatura iptal edilemez");
        }
        inv.setStatus(InvoiceStatus.VOID);
        return inv;
    }

    private InvoiceLine buildLine(Invoice inv, LineInput in) {
        if (in.quantity() == null || in.quantity().signum() <= 0) {
            throw ApiException.badRequest("Miktar pozitif olmalı");
        }
        String description = in.description();
        BigDecimal unitPrice = in.unitPrice();
        boolean taxable = in.taxable() == null || in.taxable();
        if (in.productId() != null) {
            Product p = products.findById(in.productId())
                    .orElseThrow(() -> ApiException.notFound("Ürün"));
            if (description == null || description.isBlank()) {
                description = p.getName();
            }
            if (unitPrice == null) {
                unitPrice = p.getUnitPrice();
            }
            if (in.taxable() == null) {
                taxable = p.isTaxable();
            }
        }
        if (description == null || description.isBlank() || unitPrice == null) {
            throw ApiException.badRequest("Satır için açıklama ve birim fiyat gerekli");
        }
        InvoiceLine line = new InvoiceLine();
        line.setInvoice(inv);
        line.setProductId(in.productId());
        line.setDescription(description);
        line.setQuantity(in.quantity());
        line.setUnitPrice(unitPrice);
        line.setAmount(in.quantity().multiply(unitPrice).setScale(2, RoundingMode.HALF_UP));
        line.setTaxable(taxable);
        return line;
    }

    private void applyTax(Invoice inv, Business biz, List<TaxCalculator.Line> taxLines, BigDecimal subtotal) {
        TaxCalculator.RateSet rates = tax.ratesFor(inv.getShipState(), inv.getLocalityCode(), inv.getIssueDate());
        TaxCalculator.Result r = TaxCalculator.calculate(
                inv.getShipState(), biz.getNexusStates(), rates, inv.isExempt(), taxLines);

        inv.setSubtotal(subtotal.setScale(2, RoundingMode.HALF_UP));
        inv.setStateTax(r.stateTax());
        inv.setLocalTax(r.localTax());
        inv.setTaxTotal(r.totalTax());
        inv.setTotal(inv.getSubtotal().add(r.totalTax()));
    }

    /** INV-<yıl>-<sıra>. v1'de tek işletme olduğu için sayım yeterli; eşzamanlılık TODO. */
    private String nextNumber(LocalDate issueDate) {
        int year = issueDate.getYear();
        long seq = invoices.countByIssueDateBetween(
                LocalDate.of(year, 1, 1), LocalDate.of(year, 12, 31)) + 1;
        return "INV-" + Year.of(year) + "-" + String.format("%05d", seq);
    }
}
