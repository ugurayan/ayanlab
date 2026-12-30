package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Expense;
import com.ayanlab.accounting.domain.ExpensePayment;
import com.ayanlab.accounting.domain.Invoice;
import com.ayanlab.accounting.domain.InvoiceStatus;
import com.ayanlab.accounting.repository.ExpensePaymentRepository;
import com.ayanlab.accounting.repository.ExpenseRepository;
import com.ayanlab.accounting.repository.InvoiceRepository;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Giderler, ödemeler ve nakit akışı raporları. Tutarlar USD, tarihler ABD biçimi (MM/DD/YYYY) ile gösterilir. */
@Service
public class FinanceReportService {

    public record CategoryRow(String category, long count, BigDecimal total, BigDecimal paid, BigDecimal open) {
    }

    public record MethodRow(String method, long count, BigDecimal amount) {
    }

    public record ForecastBucket(String label, LocalDate start, LocalDate end, BigDecimal receipts, BigDecimal payments,
                                 BigDecimal closing) {
    }

    public record CashFlow(BigDecimal todayBalance, BigDecimal overdueReceipts, BigDecimal overduePayments,
                           List<ForecastBucket> buckets) {
    }

    private final ExpenseRepository expenses;
    private final ExpensePaymentRepository expensePayments;
    private final InvoiceRepository invoices;
    private final CashAccountService cash;

    public FinanceReportService(ExpenseRepository expenses, ExpensePaymentRepository expensePayments,
                                InvoiceRepository invoices, CashAccountService cash) {
        this.expenses = expenses;
        this.expensePayments = expensePayments;
        this.invoices = invoices;
        this.cash = cash;
    }

    /** Giderler raporu: tarih aralığındaki giderler, kategoriye göre. */
    @Transactional(readOnly = true)
    public List<CategoryRow> expensesByCategory(LocalDate from, LocalDate to) {
        Map<String, List<Expense>> byCat = new TreeMap<>();
        for (Expense e : expenses.findByExpenseDateBetweenOrderByExpenseDateAsc(from, to)) {
            String key = e.getCategory() == null || e.getCategory().isBlank() ? "Uncategorized" : e.getCategory();
            byCat.computeIfAbsent(key, k -> new ArrayList<>()).add(e);
        }
        List<CategoryRow> rows = new ArrayList<>();
        for (Map.Entry<String, List<Expense>> en : byCat.entrySet()) {
            BigDecimal total = BigDecimal.ZERO;
            BigDecimal paid = BigDecimal.ZERO;
            for (Expense e : en.getValue()) {
                total = total.add(e.getTotal());
                paid = paid.add(e.getAmountPaid());
            }
            rows.add(new CategoryRow(en.getKey(), en.getValue().size(), total, paid, total.subtract(paid)));
        }
        return rows;
    }

    /** Ödemeler raporu: tarih aralığındaki gider ödemeleri, ödeme yöntemine göre. */
    @Transactional(readOnly = true)
    public List<MethodRow> paymentsByMethod(LocalDate from, LocalDate to) {
        Map<String, List<ExpensePayment>> byMethod = new TreeMap<>();
        for (ExpensePayment p : expensePayments.findByPaidOnBetweenOrderByPaidOnAsc(from, to)) {
            byMethod.computeIfAbsent(p.getMethod(), k -> new ArrayList<>()).add(p);
        }
        List<MethodRow> rows = new ArrayList<>();
        byMethod.forEach((m, list) -> rows.add(new MethodRow(m, list.size(),
                list.stream().map(ExpensePayment::getAmount).reduce(BigDecimal.ZERO, BigDecimal::add))));
        return rows;
    }

    /**
     * Nakit akışı tahmini: bugünkü toplam bakiye, vadesi geçmiş alacak/borç ve 12 dönemlik tahmin.
     * mode WEEKS: haftalık (12 hafta), MONTHS: aylık (12 ay). Açık tutar = toplam − ödenen.
     */
    @Transactional(readOnly = true)
    public CashFlow cashFlow(LocalDate today, String mode) {
        boolean months = "MONTHS".equalsIgnoreCase(mode);
        List<Invoice> open = invoices.findAllByOrderByIssueDateDescIdDesc().stream()
                .filter(i -> i.getStatus() != InvoiceStatus.PAID && i.getStatus() != InvoiceStatus.VOID
                        && i.getStatus() != InvoiceStatus.DRAFT)
                .toList();
        List<Expense> openExp = expenses.findByPaymentStatusInAndDueDateBetween(
                List.of("UNPAID"), LocalDate.of(1900, 1, 1), LocalDate.of(2999, 12, 31));

        BigDecimal overdueR = BigDecimal.ZERO;
        BigDecimal overdueP = BigDecimal.ZERO;
        for (Invoice i : open) {
            if (i.getDueDate() != null && i.getDueDate().isBefore(today)) {
                overdueR = overdueR.add(i.getTotal().subtract(i.getAmountPaid()));
            }
        }
        for (Expense e : openExp) {
            if (e.getDueDate() != null && e.getDueDate().isBefore(today)) {
                overdueP = overdueP.add(e.getTotal().subtract(e.getAmountPaid()));
            }
        }
        BigDecimal balance = cash.totalBalanceAsOf(today);
        List<ForecastBucket> buckets = new ArrayList<>();
        BigDecimal closing = balance;
        for (int k = 0; k < 12; k++) {
            LocalDate start = months ? today.plusMonths(k).withDayOfMonth(1) : today.plusWeeks(k);
            LocalDate end = months ? start.plusMonths(1).minusDays(1) : start.plusDays(6);
            if (k == 0) {
                start = today;
            }
            BigDecimal receipts = BigDecimal.ZERO;
            for (Invoice i : open) {
                if (i.getDueDate() != null && !i.getDueDate().isBefore(start) && !i.getDueDate().isAfter(end)) {
                    receipts = receipts.add(i.getTotal().subtract(i.getAmountPaid()));
                }
            }
            BigDecimal payments = BigDecimal.ZERO;
            for (Expense e : openExp) {
                if (e.getDueDate() != null && !e.getDueDate().isBefore(start) && !e.getDueDate().isAfter(end)) {
                    payments = payments.add(e.getTotal().subtract(e.getAmountPaid()));
                }
            }
            closing = closing.add(receipts).subtract(payments);
            String label = months ? start.getMonth().toString().substring(0, 1)
                    + start.getMonth().toString().substring(1, 3).toLowerCase() + " " + start.getYear()
                    : start.getMonthValue() + "/" + start.getDayOfMonth();
            buckets.add(new ForecastBucket(label, start, end, receipts, payments, closing));
        }
        return new CashFlow(balance, overdueR, overdueP, buckets);
    }
}
