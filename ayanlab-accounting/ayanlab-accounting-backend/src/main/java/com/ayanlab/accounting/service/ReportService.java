package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Customer;
import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.InvoiceStatus;
import com.ayanlab.accounting.repository.CustomerRepository;
import com.ayanlab.accounting.repository.InvoiceRepository;
import com.ayanlab.accounting.repository.PaymentRepository;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Collectors;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ReportService {

    public record StateRow(String state, long invoiceCount, BigDecimal salesSubtotal,
                           BigDecimal stateTax, BigDecimal localTax, BigDecimal taxTotal) {
    }

    public record SalesRow(Long id, String number, LocalDate issueDate, String customer, String status,
                           BigDecimal subtotal, BigDecimal taxTotal, BigDecimal total) {
    }

    public record AgingBucket(String key, long count, BigDecimal amount) {
    }

    public record Collections(List<AgingBucket> buckets, BigDecimal unplanned, BigDecimal overdue,
                              BigDecimal collected, BigDecimal averageOverdueDays) {
    }

    public record IncomeExpense(BigDecimal invoiced, BigDecimal collected) {
    }

    private final InvoiceRepository invoices;
    private final CustomerRepository customers;
    private final PaymentRepository payments;

    public ReportService(InvoiceRepository invoices, CustomerRepository customers, PaymentRepository payments) {
        this.invoices = invoices;
        this.customers = customers;
        this.payments = payments;
    }

    /** Satış raporu: dönemdeki kesinleşmiş faturalar (DRAFT ve VOID hariç), vergisiz ve vergili toplamlarla. */
    @Transactional(readOnly = true)
    public List<SalesRow> sales(LocalDate from, LocalDate to) {
        List<Invoice> list = invoices.findReportable(from, to);
        Map<Long, String> names = customers.findAllById(
                list.stream().map(Invoice::getCustomerId).distinct().toList()).stream()
                .collect(Collectors.toMap(Customer::getId, Customer::getName));
        return list.stream()
                .sorted(Comparator.comparing(Invoice::getIssueDate).thenComparing(Invoice::getId))
                .map(i -> new SalesRow(i.getId(), i.getNumber(), i.getIssueDate(),
                        names.getOrDefault(i.getCustomerId(), "—"), i.getStatus().name(),
                        i.getSubtotal(), i.getTaxTotal(), i.getTotal()))
                .toList();
    }

    /**
     * Tahsilat / vade yaşlandırma (bugüne göre): ödenmemiş faturalar (SENT, PARTIALLY_PAID).
     * Vadesi olmayanlar "planlanmamış"; vadesi geçmeyenler "güncel"; geçenler gün aralığına göre.
     */
    @Transactional(readOnly = true)
    public Collections collections(LocalDate from, LocalDate to, LocalDate today) {
        List<Invoice> open = invoices.findAll().stream()
                .filter(i -> i.getStatus() == InvoiceStatus.SENT || i.getStatus() == InvoiceStatus.PARTIALLY_PAID)
                .toList();
        String[] keys = {"CURRENT", "DAYS_1_30", "DAYS_31_60", "DAYS_61_90", "DAYS_91_120", "DAYS_120_PLUS"};
        Map<String, List<Invoice>> byKey = new java.util.LinkedHashMap<>();
        for (String k : keys) byKey.put(k, new ArrayList<>());
        List<Invoice> unplanned = new ArrayList<>();
        double weightedDays = 0;
        BigDecimal overdueSum = BigDecimal.ZERO;
        for (Invoice i : open) {
            if (i.getDueDate() == null) {
                unplanned.add(i);
                continue;
            }
            long days = java.time.temporal.ChronoUnit.DAYS.between(i.getDueDate(), today);
            String key = days <= 0 ? "CURRENT" : days <= 30 ? "DAYS_1_30" : days <= 60 ? "DAYS_31_60"
                    : days <= 90 ? "DAYS_61_90" : days <= 120 ? "DAYS_91_120" : "DAYS_120_PLUS";
            byKey.get(key).add(i);
            if (days > 0) {
                weightedDays += days * i.balanceDue().doubleValue();
                overdueSum = overdueSum.add(i.balanceDue());
            }
        }
        List<AgingBucket> buckets = new ArrayList<>();
        buckets.add(new AgingBucket("UNPLANNED", unplanned.size(), sumDue(unplanned)));
        for (String k : keys) {
            buckets.add(new AgingBucket(k, byKey.get(k).size(), sumDue(byKey.get(k))));
        }
        BigDecimal avgDays = overdueSum.signum() == 0 ? BigDecimal.ZERO
                : BigDecimal.valueOf(weightedDays / overdueSum.doubleValue()).setScale(0, java.math.RoundingMode.HALF_UP);
        return new Collections(buckets, sumDue(unplanned), overdueSum, payments.sumBetween(from, to), avgDays);
    }

    /** Gelir (dönemde kesilen faturalar) ve dönemde alınan tahsilatlar. Gider modülü henüz yok. */
    @Transactional(readOnly = true)
    public IncomeExpense incomeExpense(LocalDate from, LocalDate to) {
        BigDecimal invoiced = invoices.findReportable(from, to).stream()
                .map(Invoice::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        return new IncomeExpense(invoiced, payments.sumBetween(from, to));
    }

    private static BigDecimal sumDue(List<Invoice> list) {
        return list.stream().map(Invoice::balanceDue).reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    /** Eyalete göre satış vergisi özeti (DRAFT ve VOID hariç). */
    @Transactional(readOnly = true)
    public List<StateRow> salesTaxByState(LocalDate from, LocalDate to) {
        List<Invoice> reportable = invoices.findReportable(from, to);
        Map<String, List<Invoice>> byState = reportable.stream()
                .collect(Collectors.groupingBy(i -> i.getShipState() == null ? "—" : i.getShipState(),
                        TreeMap::new, Collectors.toList()));
        return byState.entrySet().stream()
                .map(e -> new StateRow(
                        e.getKey(),
                        e.getValue().size(),
                        sum(e.getValue(), Invoice::getSubtotal),
                        sum(e.getValue(), Invoice::getStateTax),
                        sum(e.getValue(), Invoice::getLocalTax),
                        sum(e.getValue(), Invoice::getTaxTotal)))
                .sorted(Comparator.comparing(StateRow::state))
                .toList();
    }

    private static BigDecimal sum(List<Invoice> list, java.util.function.Function<Invoice, BigDecimal> f) {
        return list.stream().map(f).reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}
