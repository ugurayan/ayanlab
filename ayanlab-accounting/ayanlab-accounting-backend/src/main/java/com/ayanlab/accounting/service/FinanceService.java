package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.CashAccount;
import com.ayanlab.accounting.domain.CashTransaction;
import com.ayanlab.accounting.domain.CheckItem;
import com.ayanlab.accounting.domain.Employee;
import com.ayanlab.accounting.domain.Expense;
import com.ayanlab.accounting.domain.ExpensePayment;
import com.ayanlab.accounting.domain.Supplier;
import com.ayanlab.accounting.domain.SupplierContact;
import com.ayanlab.accounting.repository.CashAccountRepository;
import com.ayanlab.accounting.repository.CashTransactionRepository;
import com.ayanlab.accounting.repository.CheckItemRepository;
import com.ayanlab.accounting.repository.EmployeeRepository;
import com.ayanlab.accounting.repository.ExpensePaymentRepository;
import com.ayanlab.accounting.repository.ExpenseRepository;
import com.ayanlab.accounting.repository.SupplierContactRepository;
import com.ayanlab.accounting.repository.SupplierRepository;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Tedarikçi, çalışan, gider, kasa hareketi ve çek işlemleri. */
@Service
public class FinanceService {

    public static final Set<String> EXPENSE_STATUSES = Set.of("UNPAID", "PAID", "EMPLOYEE_PAID");

    private final SupplierRepository suppliers;
    private final SupplierContactRepository supplierContacts;
    private final EmployeeRepository employees;
    private final ExpenseRepository expenses;
    private final ExpensePaymentRepository expensePayments;
    private final CashTransactionRepository cashTxns;
    private final CheckItemRepository checks;
    private final CashAccountRepository accounts;

    public FinanceService(SupplierRepository suppliers, SupplierContactRepository supplierContacts,
                          EmployeeRepository employees, ExpenseRepository expenses,
                          ExpensePaymentRepository expensePayments, CashTransactionRepository cashTxns,
                          CheckItemRepository checks, CashAccountRepository accounts) {
        this.suppliers = suppliers;
        this.supplierContacts = supplierContacts;
        this.employees = employees;
        this.expenses = expenses;
        this.expensePayments = expensePayments;
        this.cashTxns = cashTxns;
        this.checks = checks;
        this.accounts = accounts;
    }

    // ---------- Tedarikçiler ----------

    public record SupplierWrite(String name, String companyName, String supplierType, String taxId, String email,
                                String phone, String fax, String addressLine1, String city, String stateCode,
                                String postalCode, String routingNumber, String accountNumber, String currencyCode,
                                String rateType, BigDecimal openingBalance, List<ContactWrite> contacts) {
    }

    public record ContactWrite(String name, String email, String phone, String notes) {
    }

    @Transactional(readOnly = true)
    public List<Supplier> listSuppliers(String q) {
        if (q == null || q.isBlank()) {
            return suppliers.findAllByOrderByNameAsc();
        }
        return suppliers.search(q.trim());
    }

    @Transactional(readOnly = true)
    public Supplier supplier(Long id) {
        return suppliers.findById(id).orElseThrow(() -> ApiException.notFound("Supplier"));
    }

    @Transactional(readOnly = true)
    public List<SupplierContact> supplierContacts(Long supplierId) {
        return supplierContacts.findBySupplierIdOrderByIdAsc(supplierId);
    }

    @Transactional
    public Supplier saveSupplier(Long id, SupplierWrite w) {
        Supplier s = id == null ? new Supplier() : supplier(id);
        if (w.name() == null || w.name().isBlank()) {
            throw ApiException.badRequest("Supplier name is required");
        }
        String type = blank(w.supplierType()) == null ? "BUSINESS" : w.supplierType().trim().toUpperCase(Locale.ROOT);
        if (!Set.of("BUSINESS", "INDIVIDUAL").contains(type)) {
            throw ApiException.badRequest("Supplier type must be BUSINESS or INDIVIDUAL");
        }
        // Maskeli değer ("•" içeren) geri gelirse mevcut tax id korunur.
        String rawTax = blank(w.taxId());
        String tax = rawTax == null || rawTax.contains("•") || rawTax.contains("*") ? null : rawTax.replaceAll("\\D", "");
        if (tax != null && tax.length() != 9) {
            throw ApiException.badRequest("Tax ID (EIN or SSN) must have 9 digits");
        }
        String routing = blank(w.routingNumber()) == null ? null : w.routingNumber().replaceAll("\\D", "");
        if (routing != null && routing.length() != 9) {
            throw ApiException.badRequest("Routing number must have 9 digits");
        }
        String state = blank(w.stateCode()) == null ? null : w.stateCode().trim().toUpperCase(Locale.ROOT);
        if (state != null && state.length() != 2) {
            throw ApiException.badRequest("State must be a 2-letter code");
        }
        s.setName(w.name().trim());
        s.setCompanyName(blank(w.companyName()));
        s.setSupplierType(type);
        if ("INDIVIDUAL".equals(type)) {
            // Bireysel: tam SSN tutulmaz, yalnızca son 4 hane. Boş/maskeli girişte mevcut değer kalır.
            if (tax != null) {
                s.setTaxIdLast4(tax.substring(5));
            }
            s.setTaxId(null);
        } else {
            s.setTaxId(rawTax == null ? null : tax != null ? tax : s.getTaxId());
            s.setTaxIdLast4(null);
        }
        s.setEmail(blank(w.email()));
        s.setPhone(blank(w.phone()));
        s.setFax(blank(w.fax()));
        s.setAddressLine1(blank(w.addressLine1()));
        s.setCity(blank(w.city()));
        s.setStateCode(state);
        s.setPostalCode(blank(w.postalCode()));
        s.setRoutingNumber(routing);
        // Maskeli hesap numarası ("••••1234") geri gelirse mevcut değer korunur.
        String account = blank(w.accountNumber());
        if (account == null || !account.startsWith("•")) {
            s.setAccountNumber(account);
        }
        s.setCurrencyCode(blank(w.currencyCode()) == null ? "USD" : Currencies.normalize(w.currencyCode()));
        s.setRateType("SELL".equalsIgnoreCase(w.rateType()) ? "SELL" : "BUY");
        s.setOpeningBalance(w.openingBalance() == null ? BigDecimal.ZERO : w.openingBalance());
        s = suppliers.save(s);
        supplierContacts.deleteBySupplierId(s.getId());
        if (w.contacts() != null) {
            for (ContactWrite c : w.contacts()) {
                if (c.name() == null || c.name().isBlank()) {
                    continue;
                }
                SupplierContact sc = new SupplierContact();
                sc.setSupplierId(s.getId());
                sc.setName(c.name().trim());
                sc.setEmail(blank(c.email()));
                sc.setPhone(blank(c.phone()));
                sc.setNotes(blank(c.notes()));
                supplierContacts.save(sc);
            }
        }
        return s;
    }

    // ---------- Çalışanlar ----------

    public record EmployeeWrite(String fullName, String email, String ssn, String routingNumber,
                                String accountNumber, String category, Boolean active) {
    }

    @Transactional(readOnly = true)
    public List<Employee> listEmployees() {
        return employees.findAllByOrderByFullNameAsc();
    }

    @Transactional(readOnly = true)
    public Employee employee(Long id) {
        return employees.findById(id).orElseThrow(() -> ApiException.notFound("Employee"));
    }

    @Transactional
    public Employee saveEmployee(Long id, EmployeeWrite w) {
        Employee e = id == null ? new Employee() : employee(id);
        if (w.fullName() == null || w.fullName().isBlank()) {
            throw ApiException.badRequest("Full name is required");
        }
        String digits = blank(w.ssn()) == null ? null : w.ssn().replaceAll("\\D", "");
        if (digits != null && digits.length() != 9 && digits.length() != 4) {
            throw ApiException.badRequest("SSN must have 9 digits (only the last 4 are stored)");
        }
        String routing = blank(w.routingNumber()) == null ? null : w.routingNumber().replaceAll("\\D", "");
        if (routing != null && routing.length() != 9) {
            throw ApiException.badRequest("Routing number must have 9 digits");
        }
        e.setFullName(w.fullName().trim());
        e.setEmail(blank(w.email()));
        if (digits != null) {
            e.setSsnLast4(digits.substring(digits.length() - 4));
        }
        e.setRoutingNumber(routing);
        String account = blank(w.accountNumber());
        if (account == null || !account.startsWith("•")) {
            e.setAccountNumber(account);
        }
        e.setCategory(blank(w.category()));
        e.setActive(w.active() == null || w.active());
        return employees.save(e);
    }

    // ---------- Giderler ----------

    public record ExpensePaymentWrite(BigDecimal amount, LocalDate paidOn, String method, Long accountId) {
    }

    public record ExpenseWrite(String title, Long supplierId, Long employeeId, String category, String tags,
                               LocalDate expenseDate, LocalDate dueDate, BigDecimal taxRatePercent,
                               BigDecimal totalIncludingTax, String paymentStatus,
                               ExpensePaymentWrite payment) {
    }

    @Transactional(readOnly = true)
    public List<Expense> listExpenses(String status, LocalDate from, LocalDate to) {
        if (status != null && !status.isBlank()) {
            return expenses.findByPaymentStatusOrderByDueDateAscIdAsc(status.trim().toUpperCase(Locale.ROOT));
        }
        return expenses.findAllByOrderByExpenseDateDescIdDesc();
    }

    @Transactional(readOnly = true)
    public Expense expense(Long id) {
        return expenses.findById(id).orElseThrow(() -> ApiException.notFound("Expense"));
    }

    @Transactional(readOnly = true)
    public List<ExpensePayment> expensePayments(Long expenseId) {
        return expensePayments.findByExpenseIdOrderByPaidOnAscIdAsc(expenseId);
    }

    /** Gider kaydı. Tutar KDV dahil girilir; matrah ve vergi ayrılır. PAID ise ödeme kaydı da yazılır. */
    @Transactional
    public Expense createExpense(ExpenseWrite w) {
        Expense e = new Expense();
        e.setNumber("PENDING-" + System.nanoTime());
        applyExpense(e, w);
        e = expenses.save(e);
        e.setNumber("EXP-" + String.format("%06d", e.getId()));
        e = expenses.save(e);
        applyPaymentIfPaid(e, w);
        return e;
    }

    @Transactional
    public Expense updateExpense(Long id, ExpenseWrite w) {
        Expense e = expense(id);
        if (BigDecimal.ZERO.compareTo(e.getAmountPaid()) < 0) {
            throw new ApiException(org.springframework.http.HttpStatus.CONFLICT,
                    "Expense has payments; record a payment instead of editing the amount");
        }
        applyExpense(e, w);
        applyPaymentIfPaid(e, w);
        return e;
    }

    /** Ödeme kaydı: tutar ödenecek tutarı aşamaz; tamamı ödenince durum PAID olur. */
    @Transactional
    public Expense payExpense(Long id, ExpensePaymentWrite p) {
        Expense e = expense(id);
        if (p.amount() == null || p.amount().signum() <= 0) {
            throw ApiException.badRequest("Payment amount must be positive");
        }
        BigDecimal due = e.getTotal().subtract(e.getAmountPaid());
        if (p.amount().compareTo(due) > 0) {
            throw ApiException.badRequest("Payment exceeds the open amount " + due.toPlainString());
        }
        recordPayment(e, p);
        return e;
    }

    private void applyExpense(Expense e, ExpenseWrite w) {
        if (w.title() == null || w.title().isBlank()) {
            throw ApiException.badRequest("Title is required");
        }
        if (w.expenseDate() == null) {
            throw ApiException.badRequest("Expense date is required");
        }
        if (w.totalIncludingTax() == null || w.totalIncludingTax().signum() < 0) {
            throw ApiException.badRequest("Total must be zero or positive");
        }
        String status = blank(w.paymentStatus()) == null ? "UNPAID" : w.paymentStatus().trim().toUpperCase(Locale.ROOT);
        if (!EXPENSE_STATUSES.contains(status)) {
            throw ApiException.badRequest("Invalid payment status: " + status);
        }
        if (w.supplierId() != null) {
            supplier(w.supplierId());
        }
        if (w.employeeId() != null) {
            employee(w.employeeId());
        }
        BigDecimal rate = w.taxRatePercent() == null ? BigDecimal.ZERO : w.taxRatePercent();
        if (rate.signum() < 0 || rate.compareTo(new BigDecimal("100")) > 0) {
            throw ApiException.badRequest("Tax rate must be between 0 and 100");
        }
        BigDecimal total = w.totalIncludingTax().setScale(2, RoundingMode.HALF_UP);
        BigDecimal subtotal = rate.signum() == 0 ? total
                : total.divide(BigDecimal.ONE.add(rate.movePointLeft(2)), 2, RoundingMode.HALF_UP);
        e.setTitle(w.title().trim());
        e.setSupplierId(w.supplierId());
        e.setEmployeeId(w.employeeId());
        e.setCategory(blank(w.category()));
        e.setTags(blank(w.tags()));
        e.setExpenseDate(w.expenseDate());
        e.setDueDate(w.dueDate());
        e.setTaxRate(rate.setScale(4, RoundingMode.HALF_UP));
        e.setSubtotal(subtotal);
        e.setTaxAmount(total.subtract(subtotal));
        e.setTotal(total);
        if (e.getAmountPaid().signum() == 0) {
            e.setPaymentStatus(status.equals("PAID") ? "UNPAID" : status);
        }
    }

    /** PAID seçilerek kaydedildiyse tam tutar ödenmiş olarak yazılır (kasa hesabı payment.accountId ile). */
    private void applyPaymentIfPaid(Expense e, ExpenseWrite w) {
        if ("PAID".equalsIgnoreCase(blank(w.paymentStatus()) == null ? "" : w.paymentStatus())
                && e.getAmountPaid().signum() == 0) {
            ExpensePaymentWrite p = w.payment() != null ? w.payment()
                    : new ExpensePaymentWrite(e.getTotal(), e.getExpenseDate(), "OTHER", null);
            recordPayment(e, new ExpensePaymentWrite(e.getTotal(), p.paidOn() == null ? e.getExpenseDate() : p.paidOn(),
                    p.method(), p.accountId()));
        }
    }

    private void recordPayment(Expense e, ExpensePaymentWrite p) {
        ExpensePayment row = new ExpensePayment();
        row.setExpenseId(e.getId());
        row.setAccountId(p.accountId());
        row.setAmount(p.amount().setScale(2, RoundingMode.HALF_UP));
        row.setPaidOn(p.paidOn() == null ? LocalDate.now() : p.paidOn());
        row.setMethod(blank(p.method()) == null ? "OTHER" : p.method().trim().toUpperCase(Locale.ROOT));
        if (p.accountId() != null) {
            accounts.findById(p.accountId()).orElseThrow(() -> ApiException.notFound("Cash account"));
        }
        expensePayments.save(row);
        e.setAmountPaid(e.getAmountPaid().add(row.getAmount()));
        if (e.getAmountPaid().compareTo(e.getTotal()) >= 0) {
            e.setPaymentStatus("PAID");
        }
    }

    // ---------- Kasa / banka hareketleri ----------

    public record CashTxnWrite(String direction, BigDecimal amount, LocalDate txnDate, String description) {
    }

    @Transactional(readOnly = true)
    public List<CashTransaction> cashTransactions(Long accountId) {
        return cashTxns.findByAccountIdOrderByTxnDateDescIdDesc(accountId);
    }

    @Transactional
    public CashTransaction addCashTransaction(Long accountId, CashTxnWrite w) {
        accounts.findById(accountId).orElseThrow(() -> ApiException.notFound("Cash account"));
        String dir = w.direction() == null ? "" : w.direction().trim().toUpperCase(Locale.ROOT);
        if (!Set.of("IN", "OUT").contains(dir)) {
            throw ApiException.badRequest("Direction must be IN or OUT");
        }
        if (w.amount() == null || w.amount().signum() <= 0) {
            throw ApiException.badRequest("Amount must be positive");
        }
        CashTransaction t = new CashTransaction();
        t.setAccountId(accountId);
        t.setDirection(dir);
        t.setAmount(w.amount().setScale(2, RoundingMode.HALF_UP));
        t.setTxnDate(w.txnDate() == null ? LocalDate.now() : w.txnDate());
        t.setDescription(blank(w.description()));
        return cashTxns.save(t);
    }

    // ---------- Çekler ----------

    public record CheckWrite(String direction, String checkNumber, String bankName, String partyName,
                             BigDecimal amount, LocalDate dueDate, Long accountId) {
    }

    @Transactional(readOnly = true)
    public List<CheckItem> listChecks(String direction) {
        if (direction == null || direction.isBlank()) {
            return checks.findAllByOrderByDueDateAscIdAsc();
        }
        return checks.findByDirectionOrderByDueDateAscIdAsc(direction.trim().toUpperCase(Locale.ROOT));
    }

    @Transactional
    public CheckItem saveCheck(Long id, CheckWrite w) {
        CheckItem c = id == null ? new CheckItem() : check(id);
        String dir = w.direction() == null ? "" : w.direction().trim().toUpperCase(Locale.ROOT);
        if (!Set.of("RECEIVED", "ISSUED").contains(dir)) {
            throw ApiException.badRequest("Direction must be RECEIVED or ISSUED");
        }
        if (blank(w.checkNumber()) == null) {
            throw ApiException.badRequest("Check number is required");
        }
        if (w.amount() == null || w.amount().signum() <= 0) {
            throw ApiException.badRequest("Amount must be positive");
        }
        if (w.dueDate() == null) {
            throw ApiException.badRequest("Due date is required");
        }
        if (w.accountId() != null) {
            accounts.findById(w.accountId()).orElseThrow(() -> ApiException.notFound("Cash account"));
        }
        c.setDirection(dir);
        c.setCheckNumber(w.checkNumber().trim());
        c.setBankName(blank(w.bankName()));
        c.setPartyName(blank(w.partyName()));
        c.setAmount(w.amount().setScale(2, RoundingMode.HALF_UP));
        c.setDueDate(w.dueDate());
        c.setAccountId(w.accountId());
        return checks.save(c);
    }

    @Transactional(readOnly = true)
    public CheckItem check(Long id) {
        return checks.findById(id).orElseThrow(() -> ApiException.notFound("Check"));
    }

    /** Çek sonucu: CLEARED (tahsil/ödendi, kasaya yazılır) veya BOUNCED (karşılıksız). */
    @Transactional
    public CheckItem settleCheck(Long id, String status, LocalDate clearedOn, Long accountId) {
        CheckItem c = check(id);
        if (!"PENDING".equals(c.getStatus())) {
            throw new ApiException(org.springframework.http.HttpStatus.CONFLICT, "Check is already " + c.getStatus());
        }
        String st = status == null ? "" : status.trim().toUpperCase(Locale.ROOT);
        if (!Set.of("CLEARED", "BOUNCED").contains(st)) {
            throw ApiException.badRequest("Status must be CLEARED or BOUNCED");
        }
        if ("CLEARED".equals(st)) {
            Long acc = accountId != null ? accountId : c.getAccountId();
            if (acc == null) {
                throw ApiException.badRequest("Choose the cash account the check is cleared into");
            }
            accounts.findById(acc).orElseThrow(() -> ApiException.notFound("Cash account"));
            c.setAccountId(acc);
            c.setClearedOn(clearedOn == null ? LocalDate.now() : clearedOn);
        }
        c.setStatus(st);
        return c;
    }

    static String blank(String s) {
        return s == null || s.isBlank() ? null : s.trim();
    }
}
