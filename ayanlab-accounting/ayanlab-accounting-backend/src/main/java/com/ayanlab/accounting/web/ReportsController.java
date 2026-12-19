package com.ayanlab.accounting.web;

import com.ayanlab.accounting.service.ReportService;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/accounting/api/reports")
public class ReportsController {

    private final ReportService reports;

    public ReportsController(ReportService reports) {
        this.reports = reports;
    }

    @GetMapping("/sales")
    public Map<String, Object> sales(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        List<ReportService.SalesRow> rows = reports.sales(from, to);
        BigDecimal subtotal = rows.stream().map(ReportService.SalesRow::subtotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal tax = rows.stream().map(ReportService.SalesRow::taxTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal total = rows.stream().map(ReportService.SalesRow::total).reduce(BigDecimal.ZERO, BigDecimal::add);
        return Map.of("rows", rows.stream().map(r -> Map.<String, Object>of(
                        "id", r.id(), "number", r.number(), "issueDate", r.issueDate(), "customer", r.customer(),
                        "status", r.status(), "subtotal", r.subtotal(), "taxTotal", r.taxTotal(), "total", r.total()))
                        .toList(),
                "totals", Map.of("subtotal", subtotal, "taxTotal", tax, "total", total));
    }

    @GetMapping("/collections")
    public Map<String, Object> collections(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        ReportService.Collections c = reports.collections(from, to, LocalDate.now());
        return Map.of(
                "buckets", c.buckets().stream().map(b -> Map.<String, Object>of(
                        "key", b.key(), "count", b.count(), "amount", b.amount())).toList(),
                "unplanned", c.unplanned(),
                "overdue", c.overdue(),
                "collected", c.collected(),
                "averageOverdueDays", c.averageOverdueDays());
    }

    /** Gider modülü henüz yok: giderler 0 ve expensesAvailable=false olarak döner. */
    @GetMapping("/income-expense")
    public Map<String, Object> incomeExpense(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        ReportService.IncomeExpense r = reports.incomeExpense(from, to);
        return Map.of("from", from, "to", to,
                "income", r.invoiced(),
                "collected", r.collected(),
                "expenses", BigDecimal.ZERO,
                "expensesAvailable", false,
                "net", r.invoiced());
    }
}
