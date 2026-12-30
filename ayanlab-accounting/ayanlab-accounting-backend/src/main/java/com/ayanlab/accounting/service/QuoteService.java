package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Business;
import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.Product;
import com.ayanlab.accounting.domain.Quote;
import com.ayanlab.accounting.domain.QuoteLine;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.ProductRepository;
import com.ayanlab.accounting.repository.QuoteRepository;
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
public class QuoteService {

    public record Converted(Quote quote, Invoice invoice) {
    }

    private final QuoteRepository quotes;
    private final CustomerRepository customers;
    private final ProductRepository products;
    private final BusinessService business;
    private final TaxService tax;
    private final InvoiceService invoices;

    public QuoteService(QuoteRepository quotes, CustomerRepository customers, ProductRepository products,
                        BusinessService business, TaxService tax, InvoiceService invoices) {
        this.quotes = quotes;
        this.customers = customers;
        this.products = products;
        this.business = business;
        this.tax = tax;
        this.invoices = invoices;
    }

    @Transactional(readOnly = true)
    public List<Quote> list() {
        return quotes.findAllByOrderByIssueDateDescIdDesc();
    }

    @Transactional(readOnly = true)
    public Quote get(Long id) {
        return quotes.findById(id).orElseThrow(() -> ApiException.notFound("Teklif"));
    }

    @Transactional
    public Quote create(Long customerId, LocalDate issueDate, LocalDate validUntil, String title,
                        String conditions, String currencyCode, BigDecimal exchangeRate,
                        List<InvoiceService.LineInput> inputs) {
        // Girdi doğrulaması önce, veritabanı erişimi sonra.
        if (inputs == null || inputs.isEmpty()) {
            throw ApiException.badRequest("En az bir teklif satırı gerekli");
        }
        if (validUntil != null && validUntil.isBefore(issueDate)) {
            throw ApiException.badRequest("Geçerlilik tarihi düzenleme tarihinden önce olamaz");
        }
        Customer customer = customers.findById(customerId).orElseThrow(() -> ApiException.notFound("Müşteri"));
        Quote q = new Quote();
        q.setNumber(nextNumber(issueDate));
        q.setCustomerId(customer.getId());
        q.setTitle(title == null || title.isBlank() ? null : title.trim());
        q.setIssueDate(issueDate);
        q.setValidUntil(validUntil);
        q.setConditions(conditions == null || conditions.isBlank() ? null : conditions.trim());
        q.setShipState(customer.getShipState());
        q.setLocalityCode(customer.getLocalityCode());
        q.setExempt(customer.getExemptionCertificate() != null && !customer.getExemptionCertificate().isBlank());
        String currency = Currencies.normalize(currencyCode != null ? currencyCode : customer.getCurrencyCode());
        BigDecimal rate = BigDecimal.ONE;
        if (!Currencies.BASE.equals(currency)) {
            if (exchangeRate == null || exchangeRate.signum() <= 0) {
                throw ApiException.badRequest("Exchange rate is required for " + currency);
            }
            rate = exchangeRate;
        }
        q.setCurrencyCode(currency);
        q.setExchangeRate(rate.setScale(6, RoundingMode.HALF_UP));

        List<TaxCalculator.Line> taxLines = new ArrayList<>();
        BigDecimal subtotal = BigDecimal.ZERO;
        for (InvoiceService.LineInput in : inputs) {
            QuoteLine line = buildLine(q, in);
            subtotal = subtotal.add(line.getAmount());
            taxLines.add(new TaxCalculator.Line(line.getAmount(), line.isTaxable()));
            q.getLines().add(line);
        }
        applyTax(q, business.get(), taxLines, subtotal);
        q.setTotalUsd(q.getTotal().multiply(rate).setScale(2, RoundingMode.HALF_UP));
        return quotes.save(q);
    }

    @Transactional
    public Quote send(Long id) {
        Quote q = get(id);
        requireStatus(q, Quote.DRAFT, "Sadece taslak teklif gönderilebilir");
        q.setStatus(Quote.SENT);
        return q;
    }

    @Transactional
    public Quote accept(Long id) {
        Quote q = get(id);
        requireStatus(q, Quote.SENT, "Sadece gönderilmiş teklif kabul edilebilir");
        q.setStatus(Quote.ACCEPTED);
        return q;
    }

    @Transactional
    public Quote reject(Long id) {
        Quote q = get(id);
        requireStatus(q, Quote.SENT, "Sadece gönderilmiş teklif reddedilebilir");
        q.setStatus(Quote.REJECTED);
        return q;
    }

    /** Kabul edilmiş (veya gönderilmiş) teklifi aynı satır ve vergilerle fatura olarak oluşturur. */
    @Transactional
    public Converted convert(Long id) {
        Quote q = get(id);
        if (!Quote.ACCEPTED.equals(q.getStatus()) && !Quote.SENT.equals(q.getStatus())) {
            throw new ApiException(HttpStatus.CONFLICT, "Bu teklif faturaya dönüştürülemez");
        }
        if (!Currencies.BASE.equals(q.getCurrencyCode())) {
            // Fatura henüz çoklu para birimini desteklemiyor; tutarlar yanlış para biriminde kalmasın.
            throw new ApiException(HttpStatus.CONFLICT, "Only USD quotes can be converted to invoices for now");
        }
        List<InvoiceService.LineInput> lines = q.getLines().stream().map(l -> new InvoiceService.LineInput(
                l.getProductId(), l.getDescription(), l.getQuantity(), l.getUnitPrice(), l.isTaxable())).toList();
        Invoice inv = invoices.create(q.getCustomerId(), LocalDate.now(), LocalDate.now(), lines);
        q.setStatus(Quote.CONVERTED);
        q.setInvoiceId(inv.getId());
        return new Converted(q, inv);
    }

    private static void requireStatus(Quote q, String expected, String message) {
        if (!expected.equals(q.getStatus())) {
            throw new ApiException(HttpStatus.CONFLICT, message);
        }
    }

    private QuoteLine buildLine(Quote q, InvoiceService.LineInput in) {
        if (in.quantity() == null || in.quantity().signum() <= 0) {
            throw ApiException.badRequest("Miktar pozitif olmalı");
        }
        String description = in.description();
        BigDecimal unitPrice = in.unitPrice();
        boolean taxable = in.taxable() == null || in.taxable();
        if (in.productId() != null) {
            Product p = products.findById(in.productId()).orElseThrow(() -> ApiException.notFound("Ürün"));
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
        QuoteLine line = new QuoteLine();
        line.setQuote(q);
        line.setProductId(in.productId());
        line.setDescription(description);
        line.setQuantity(in.quantity());
        line.setUnitPrice(unitPrice);
        line.setAmount(in.quantity().multiply(unitPrice).setScale(2, RoundingMode.HALF_UP));
        line.setTaxable(taxable);
        return line;
    }

    private void applyTax(Quote q, Business biz, List<TaxCalculator.Line> taxLines, BigDecimal subtotal) {
        TaxCalculator.RateSet rates = tax.ratesFor(q.getShipState(), q.getLocalityCode(), q.getIssueDate());
        TaxCalculator.Result r = TaxCalculator.calculate(q.getShipState(), biz.getNexusStates(), rates,
                q.isExempt(), taxLines);
        q.setSubtotal(subtotal.setScale(2, RoundingMode.HALF_UP));
        q.setStateTax(r.stateTax());
        q.setLocalTax(r.localTax());
        q.setTaxTotal(r.totalTax());
        q.setTotal(q.getSubtotal().add(r.totalTax()));
    }

    /** TEK-<yıl>-<sıra>. */
    private String nextNumber(LocalDate issueDate) {
        int year = issueDate.getYear();
        long seq = quotes.countByIssueDateBetween(LocalDate.of(year, 1, 1), LocalDate.of(year, 12, 31)) + 1;
        return "TEK-" + Year.of(year) + "-" + String.format("%05d", seq);
    }
}
