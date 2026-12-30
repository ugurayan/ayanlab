package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.CashTransaction;
import com.ayanlab.accounting.domain.CheckItem;
import com.ayanlab.accounting.domain.Employee;
import com.ayanlab.accounting.domain.Expense;
import com.ayanlab.accounting.domain.ExpensePayment;
import com.ayanlab.accounting.domain.Supplier;
import com.ayanlab.accounting.domain.SupplierContact;
import com.ayanlab.accounting.service.CashAccountService;
import com.ayanlab.accounting.service.FinanceReportService;
import com.ayanlab.accounting.service.FinanceService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;

/** Tedarikçi, çalışan, gider, kasa hareketi, çek ve finans raporları. */
@RestController
@RequestMapping("/accounting/api")
public class FinanceController {

    private final FinanceService finance;
    private final FinanceReportService reports;
    private final CashAccountService cash;

    public FinanceController(FinanceService finance, FinanceReportService reports, CashAccountService cash) {
        this.finance = finance;
        this.reports = reports;
        this.cash = cash;
    }

    // ---------- İstek kayıtları ----------

    public record ContactRequest(@Size(max = 200) String name, @Size(max = 200) String email,
                                 @Size(max = 20) String phone, @Size(max = 500) String notes) {
    }

    public record SupplierRequest(@NotBlank @Size(max = 200) String name,
                                  @Size(max = 200) String companyName,
                                  @Pattern(regexp = "^$|BUSINESS|INDIVIDUAL") String supplierType,
                                  @Size(max = 20) String taxId,
                                  @Size(max = 200) String email,
                                  @Size(max = 20) String phone,
                                  @Size(max = 20) String fax,
                                  @Size(max = 200) String addressLine1,
                                  @Size(max = 100) String city,
                                  @Pattern(regexp = "^$|[A-Za-z]{2}") String stateCode,
                                  @Size(max = 10) String postalCode,
                                  @Size(max = 12) String routingNumber,
                                  @Size(max = 34) String accountNumber,
                                  @Pattern(regexp = "^$|[A-Za-z]{3}") String currencyCode,
                                  @Pattern(regexp = "^$|BUY|SELL") String rateType,
                                  BigDecimal openingBalance,
                                  List<ContactRequest> contacts) {
    }

    public record EmployeeRequest(@NotBlank @Size(max = 200) String fullName,
                                  @Size(max = 200) String email,
                                  @Size(max = 11) String ssn,
                                  @Size(max = 12) String routingNumber,
                                  @Size(max = 34) String accountNumber,
                                  @Size(max = 100) String category,
                                  Boolean active) {
    }

    public record PaymentRequest(@NotNull BigDecimal amount,
                                 @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate paidOn,
                                 @Size(max = 30) String method,
                                 Long accountId) {
    }

    public record ExpenseRequest(@NotBlank @Size(max = 200) String title,
                                 Long supplierId,
                                 Long employeeId,
                                 @Size(max = 100) String category,
                                 @Size(max = 200) String tags,
                                 @NotNull @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate expenseDate,
                                 @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dueDate,
                                 BigDecimal taxRatePercent,
                                 @NotNull BigDecimal totalIncludingTax,
                                 @Pattern(regexp = "^$|UNPAID|PAID|EMPLOYEE_PAID") String paymentStatus,
                                 PaymentRequest payment) {
    }

    public record CashTxnRequest(@NotBlank String direction, @NotNull BigDecimal amount,
                                 @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate txnDate,
                                 @Size(max = 300) String description) {
    }

    public record CheckRequest(@NotBlank String direction, @NotBlank @Size(max = 40) String checkNumber,
                               @Size(max = 200) String bankName, @Size(max = 200) String partyName,
                               @NotNull BigDecimal amount,
                               @NotNull @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dueDate,
                               Long accountId) {
    }

    public record SettleRequest(@NotBlank String status,
                                @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate clearedOn,
                                Long accountId) {
    }

    // ---------- Tedarikçiler ----------

    @GetMapping("/suppliers")
    public List<Map<String, Object>> suppliers(@RequestParam(required = false) String q) {
        return finance.listSuppliers(q).stream().map(s -> supplierView(s, null)).toList();
    }

    @GetMapping("/suppliers/{id}")
    public Map<String, Object> supplier(@PathVariable Long id) {
        return supplierView(finance.supplier(id), finance.supplierContacts(id));
    }

    @PostMapping("/suppliers")
    public Map<String, Object> createSupplier(@Valid @RequestBody SupplierRequest req) {
        Supplier s = finance.saveSupplier(null, supplierWrite(req));
        return supplierView(s, finance.supplierContacts(s.getId()));
    }

    @PutMapping("/suppliers/{id}")
    public Map<String, Object> updateSupplier(@PathVariable Long id, @Valid @RequestBody SupplierRequest req) {
        Supplier s = finance.saveSupplier(id, supplierWrite(req));
        return supplierView(s, finance.supplierContacts(s.getId()));
    }

    private static FinanceService.SupplierWrite supplierWrite(SupplierRequest r) {
        List<FinanceService.ContactWrite> contacts = r.contacts() == null ? List.of()
                : r.contacts().stream().map(c -> new FinanceService.ContactWrite(c.name(), c.email(), c.phone(), c.notes())).toList();
        return new FinanceService.SupplierWrite(r.name(), r.companyName(), r.supplierType(), r.taxId(), r.email(),
                r.phone(), r.fax(), r.addressLine1(), r.city(), r.stateCode(), r.postalCode(), r.routingNumber(),
                r.accountNumber(), r.currencyCode(), r.rateType(), r.openingBalance(), contacts);
    }

    private static Map<String, Object> supplierView(Supplier s, List<SupplierContact> contacts) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", s.getId());
        m.put("name", s.getName());
        m.put("companyName", nz(s.getCompanyName()));
        m.put("supplierType", s.getSupplierType());
        // Bireysel tedarikçide tam SSN hiç dönmez; yalnızca maskeli son 4 hane.
        boolean individual = "INDIVIDUAL".equals(s.getSupplierType());
        m.put("taxId", individual ? "" : nz(s.getTaxId()));
        m.put("taxIdMasked", individual
                ? (s.getTaxIdLast4() == null ? "" : "***-**-" + s.getTaxIdLast4())
                : (s.getTaxId() == null ? "" : s.getTaxId()));
        m.put("email", nz(s.getEmail()));
        m.put("phone", nz(s.getPhone()));
        m.put("fax", nz(s.getFax()));
        m.put("addressLine1", nz(s.getAddressLine1()));
        m.put("city", nz(s.getCity()));
        m.put("stateCode", nz(s.getStateCode()));
        m.put("postalCode", nz(s.getPostalCode()));
        m.put("routingNumber", nz(s.getRoutingNumber()));
        m.put("accountNumber", maskAccount(s.getAccountNumber()));
        m.put("currencyCode", s.getCurrencyCode());
        m.put("rateType", s.getRateType());
        m.put("openingBalance", s.getOpeningBalance());
        m.put("active", s.isActive());
        if (contacts != null) {
            m.put("contacts", contacts.stream().map(c -> {
                Map<String, Object> cm = new LinkedHashMap<>();
                cm.put("name", c.getName());
                cm.put("email", nz(c.getEmail()));
                cm.put("phone", nz(c.getPhone()));
                cm.put("notes", nz(c.getNotes()));
                return cm;
            }).toList());
        }
        return m;
    }

    // ---------- Çalışanlar ----------

    @GetMapping("/employees")
    public List<Map<String, Object>> employees() {
        return finance.listEmployees().stream().map(FinanceController::employeeView).toList();
    }

    @GetMapping("/employees/{id}")
    public Map<String, Object> employee(@PathVariable Long id) {
        return employeeView(finance.employee(id));
    }

    @PostMapping("/employees")
    public Map<String, Object> createEmployee(@Valid @RequestBody EmployeeRequest req) {
        return employeeView(finance.saveEmployee(null, employeeWrite(req)));
    }

    @PutMapping("/employees/{id}")
    public Map<String, Object> updateEmployee(@PathVariable Long id, @Valid @RequestBody EmployeeRequest req) {
        return employeeView(finance.saveEmployee(id, employeeWrite(req)));
    }

    private static FinanceService.EmployeeWrite employeeWrite(EmployeeRequest r) {
        return new FinanceService.EmployeeWrite(r.fullName(), r.email(), r.ssn(), r.routingNumber(),
                r.accountNumber(), r.category(), r.active());
    }

    private static Map<String, Object> employeeView(Employee e) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", e.getId());
        m.put("fullName", e.getFullName());
        m.put("email", nz(e.getEmail()));
        // SSN yalnızca son 4 hane olarak döner: ***-**-1234
        m.put("ssnMasked", e.getSsnLast4() == null ? "" : "***-**-" + e.getSsnLast4());
        m.put("routingNumber", nz(e.getRoutingNumber()));
        m.put("accountNumber", maskAccount(e.getAccountNumber()));
        m.put("category", nz(e.getCategory()));
        m.put("active", e.isActive());
        return m;
    }

    // ---------- Giderler ----------

    @GetMapping("/expenses")
    public List<Map<String, Object>> expenses(@RequestParam(required = false) String status) {
        return finance.listExpenses(status, null, null).stream().map(e -> expenseView(e, null)).toList();
    }

    @GetMapping("/expenses/{id}")
    public Map<String, Object> expense(@PathVariable Long id) {
        Expense e = finance.expense(id);
        return expenseView(e, finance.expensePayments(id));
    }

    @PostMapping("/expenses")
    public Map<String, Object> createExpense(@Valid @RequestBody ExpenseRequest req) {
        Expense e = finance.createExpense(expenseWrite(req));
        return expenseView(e, finance.expensePayments(e.getId()));
    }

    @PutMapping("/expenses/{id}")
    public Map<String, Object> updateExpense(@PathVariable Long id, @Valid @RequestBody ExpenseRequest req) {
        Expense e = finance.updateExpense(id, expenseWrite(req));
        return expenseView(e, finance.expensePayments(e.getId()));
    }

    @PostMapping("/expenses/{id}/payments")
    public Map<String, Object> payExpense(@PathVariable Long id, @Valid @RequestBody PaymentRequest req) {
        Expense e = finance.payExpense(id, new FinanceService.ExpensePaymentWrite(req.amount(), req.paidOn(),
                req.method(), req.accountId()));
        return expenseView(e, finance.expensePayments(e.getId()));
    }

    private static FinanceService.ExpenseWrite expenseWrite(ExpenseRequest r) {
        FinanceService.ExpensePaymentWrite p = r.payment() == null ? null
                : new FinanceService.ExpensePaymentWrite(r.payment().amount(), r.payment().paidOn(),
                        r.payment().method(), r.payment().accountId());
        return new FinanceService.ExpenseWrite(r.title(), r.supplierId(), r.employeeId(), r.category(), r.tags(),
                r.expenseDate(), r.dueDate(), r.taxRatePercent(), r.totalIncludingTax(), r.paymentStatus(), p);
    }

    static Map<String, Object> expenseView(Expense e, List<ExpensePayment> payments) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", e.getId());
        m.put("number", e.getNumber());
        m.put("title", e.getTitle());
        m.put("supplierId", e.getSupplierId());
        m.put("employeeId", e.getEmployeeId());
        m.put("category", nz(e.getCategory()));
        m.put("tags", nz(e.getTags()));
        m.put("expenseDate", e.getExpenseDate());
        m.put("dueDate", e.getDueDate());
        m.put("taxRatePercent", e.getTaxRate());
        m.put("subtotal", e.getSubtotal());
        m.put("taxAmount", e.getTaxAmount());
        m.put("total", e.getTotal());
        m.put("amountPaid", e.getAmountPaid());
        m.put("amountDue", e.getTotal().subtract(e.getAmountPaid()));
        m.put("paymentStatus", e.getPaymentStatus());
        if (payments != null) {
            m.put("payments", payments.stream().map(p -> {
                Map<String, Object> pm = new LinkedHashMap<>();
                pm.put("amount", p.getAmount());
                pm.put("paidOn", p.getPaidOn());
                pm.put("method", p.getMethod());
                pm.put("accountId", p.getAccountId());
                return pm;
            }).toList());
        }
        return m;
    }

    // ---------- Kasa / banka hareketleri ----------

    @GetMapping("/cash-accounts/{id}/transactions")
    public List<Map<String, Object>> cashTransactions(@PathVariable Long id) {
        cash.get(id);
        return finance.cashTransactions(id).stream().map(FinanceController::cashTxnView).toList();
    }

    @PostMapping("/cash-accounts/{id}/transactions")
    public Map<String, Object> addCashTransaction(@PathVariable Long id, @Valid @RequestBody CashTxnRequest req) {
        CashTransaction t = finance.addCashTransaction(id,
                new FinanceService.CashTxnWrite(req.direction(), req.amount(), req.txnDate(), req.description()));
        return cashTxnView(t);
    }

    private static Map<String, Object> cashTxnView(CashTransaction t) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", t.getId());
        m.put("direction", t.getDirection());
        m.put("amount", t.getAmount());
        m.put("txnDate", t.getTxnDate());
        m.put("description", nz(t.getDescription()));
        m.put("source", t.getSource());
        return m;
    }

    // ---------- Çekler ----------

    @GetMapping("/checks")
    public List<Map<String, Object>> checks(@RequestParam(required = false) String direction) {
        return finance.listChecks(direction).stream().map(FinanceController::checkView).toList();
    }

    @GetMapping("/checks/{id}")
    public Map<String, Object> check(@PathVariable Long id) {
        return checkView(finance.check(id));
    }

    @PostMapping("/checks")
    public Map<String, Object> createCheck(@Valid @RequestBody CheckRequest req) {
        return checkView(finance.saveCheck(null, checkWrite(req)));
    }

    @PutMapping("/checks/{id}")
    public Map<String, Object> updateCheck(@PathVariable Long id, @Valid @RequestBody CheckRequest req) {
        return checkView(finance.saveCheck(id, checkWrite(req)));
    }

    /** Sonuç: CLEARED (kasaya yazılır) veya BOUNCED. */
    @PostMapping("/checks/{id}/settle")
    public Map<String, Object> settleCheck(@PathVariable Long id, @Valid @RequestBody SettleRequest req) {
        return checkView(finance.settleCheck(id, req.status(), req.clearedOn(), req.accountId()));
    }

    private static FinanceService.CheckWrite checkWrite(CheckRequest r) {
        return new FinanceService.CheckWrite(r.direction(), r.checkNumber(), r.bankName(), r.partyName(),
                r.amount(), r.dueDate(), r.accountId());
    }

    private static Map<String, Object> checkView(CheckItem c) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", c.getId());
        m.put("direction", c.getDirection());
        m.put("checkNumber", c.getCheckNumber());
        m.put("bankName", nz(c.getBankName()));
        m.put("partyName", nz(c.getPartyName()));
        m.put("amount", c.getAmount());
        m.put("dueDate", c.getDueDate());
        m.put("accountId", c.getAccountId());
        m.put("status", c.getStatus());
        m.put("clearedOn", c.getClearedOn());
        return m;
    }

    // ---------- Raporlar ----------

    @GetMapping("/reports/expenses")
    public Map<String, Object> expenseReport(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        var rows = reports.expensesByCategory(from, to);
        List<Map<String, Object>> out = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;
        BigDecimal open = BigDecimal.ZERO;
        for (var r : rows) {
            out.add(Map.of("category", r.category(), "count", r.count(), "total", r.total(),
                    "paid", r.paid(), "open", r.open()));
            total = total.add(r.total());
            open = open.add(r.open());
        }
        return Map.of("from", from, "to", to, "rows", out, "total", total, "open", open);
    }

    @GetMapping("/reports/payments")
    public Map<String, Object> paymentReport(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        var rows = reports.paymentsByMethod(from, to);
        BigDecimal total = rows.stream().map(FinanceReportService.MethodRow::amount).reduce(BigDecimal.ZERO, BigDecimal::add);
        return Map.of("from", from, "to", to,
                "rows", rows.stream().map(r -> Map.of("method", r.method(), "count", r.count(), "amount", r.amount())).toList(),
                "total", total);
    }

    /** Kasa / banka raporu: giriş, çıkış ve net; hesap bazında. */
    @GetMapping("/reports/cash-bank")
    public Map<String, Object> cashBank(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        var rows = cash.report(from, to).stream().map(s -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", s.account().getId());
            m.put("name", s.account().getName());
            m.put("accountType", s.account().getAccountType());
            m.put("currency", s.account().getCurrency());
            m.put("inflow", s.inflow());
            m.put("outflow", s.outflow());
            m.put("net", s.inflow().subtract(s.outflow()));
            m.put("balance", s.balance());
            return m;
        }).toList();
        BigDecimal in = rows.stream().map(r -> (BigDecimal) r.get("inflow")).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal out = rows.stream().map(r -> (BigDecimal) r.get("outflow")).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal balance = rows.stream().map(r -> (BigDecimal) r.get("balance")).reduce(BigDecimal.ZERO, BigDecimal::add);
        return Map.of("from", from, "to", to, "rows", rows, "totalInflow", in, "totalOutflow", out,
                "netFlow", in.subtract(out), "totalBalance", balance);
    }

    /** Nakit akışı: bugünkü bakiye, vadesi geçmiş tutarlar ve 12 dönemlik tahmin (mode=WEEKS|MONTHS). */
    @GetMapping("/reports/cash-flow")
    public Map<String, Object> cashFlow(@RequestParam(defaultValue = "WEEKS") String mode,
                                        @RequestParam(required = false)
                                        @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate today) {
        LocalDate day = today == null ? LocalDate.now() : today;
        var cf = reports.cashFlow(day, mode);
        return Map.of(
                "today", day.format(DateTimeFormatter.ofPattern("MM/dd/yyyy")),
                "mode", mode.toUpperCase(),
                "todayBalance", cf.todayBalance(),
                "overdueReceipts", cf.overdueReceipts(),
                "overduePayments", cf.overduePayments(),
                "buckets", cf.buckets().stream().map(b -> Map.of(
                        "label", b.label(), "start", b.start(), "end", b.end(),
                        "receipts", b.receipts(), "payments", b.payments(), "closing", b.closing())).toList());
    }

    static String nz(String v) {
        return v == null ? "" : v;
    }

    /** Hesap numarası yalnızca son 4 hane görünür. */
    static String maskAccount(String v) {
        if (v == null || v.isBlank()) {
            return "";
        }
        String tail = v.length() <= 4 ? v : v.substring(v.length() - 4);
        return "••••" + tail;
    }
}
