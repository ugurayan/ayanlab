package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.CashAccount;
import com.ayanlab.accounting.repository.CashAccountRepository;
import com.ayanlab.accounting.repository.CashTransactionRepository;
import com.ayanlab.accounting.repository.CheckItemRepository;
import com.ayanlab.accounting.repository.ExpensePaymentRepository;
import com.ayanlab.accounting.repository.PaymentRepository;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Kasa ve banka hesapları. Bakiye = açılış + fatura tahsilatları + manuel giriş + tahsil edilen alınan çekler
 *   − gider ödemeleri − manuel çıkış − tahsil edilen verilen çekler.
 */
@Service
public class CashAccountService {

    /** inflow: dönem girişi; outflow: dönem çıkışı; balance: dönem sonu bakiyesi. */
    public record Summary(CashAccount account, BigDecimal inflow, BigDecimal outflow, BigDecimal balance) {
    }

    private static final LocalDate EARLIEST = LocalDate.of(1900, 1, 1);

    private final CashAccountRepository accounts;
    private final PaymentRepository payments;
    private final ExpensePaymentRepository expensePayments;
    private final CashTransactionRepository cashTxns;
    private final CheckItemRepository checks;

    public CashAccountService(CashAccountRepository accounts, PaymentRepository payments,
                              ExpensePaymentRepository expensePayments, CashTransactionRepository cashTxns,
                              CheckItemRepository checks) {
        this.accounts = accounts;
        this.payments = payments;
        this.expensePayments = expensePayments;
        this.cashTxns = cashTxns;
        this.checks = checks;
    }

    @Transactional(readOnly = true)
    public List<CashAccount> list() {
        return accounts.findAllByOrderByNameAsc();
    }

    @Transactional(readOnly = true)
    public CashAccount get(Long id) {
        return accounts.findById(id).orElseThrow(() -> ApiException.notFound("Cash account"));
    }

    @Transactional(readOnly = true)
    public Optional<CashAccount> defaultAccount() {
        return accounts.findAllByOrderByNameAsc().stream().findFirst();
    }

    @Transactional
    public CashAccount create(String name, String type, String currency, BigDecimal openingBalance, LocalDate openingDate) {
        CashAccount a = new CashAccount();
        apply(a, name, type, currency, openingBalance, openingDate);
        return accounts.save(a);
    }

    @Transactional
    public CashAccount update(Long id, String name, String type, String currency, BigDecimal openingBalance,
                              LocalDate openingDate, boolean active) {
        CashAccount a = get(id);
        apply(a, name, type, currency, openingBalance, openingDate);
        a.setActive(active);
        return accounts.save(a);
    }

    /** Dönem içi giriş / çıkış ve dönem sonu bakiye. */
    @Transactional(readOnly = true)
    public List<Summary> report(LocalDate from, LocalDate to) {
        return accounts.findAllByOrderByNameAsc().stream().map(a -> {
            Flow period = flow(a.getId(), from, to);
            Flow through = a.getOpeningBalanceDate() != null && a.getOpeningBalanceDate().isAfter(to)
                    ? new Flow(BigDecimal.ZERO, BigDecimal.ZERO)
                    : flow(a.getId(), a.getOpeningBalanceDate() == null ? EARLIEST : a.getOpeningBalanceDate(), to);
            BigDecimal balance = a.getOpeningBalance().add(through.in()).subtract(through.out());
            return new Summary(a, period.in(), period.out(), balance);
        }).toList();
    }

    /** Hesabın tarih aralığındaki giriş ve çıkış toplamları. */
    @Transactional(readOnly = true)
    public Flow flow(Long accountId, LocalDate from, LocalDate to) {
        BigDecimal in = payments.sumForAccount(accountId, from, to)
                .add(cashTxns.sumFor(accountId, "IN", from, to))
                .add(checks.sumCleared(accountId, "RECEIVED", from, to));
        BigDecimal out = expensePayments.sumForAccount(accountId, from, to)
                .add(cashTxns.sumFor(accountId, "OUT", from, to))
                .add(checks.sumCleared(accountId, "ISSUED", from, to));
        return new Flow(in, out);
    }

    /** Bugünkü toplam bakiye (tüm hesaplar). */
    @Transactional(readOnly = true)
    public BigDecimal totalBalanceAsOf(LocalDate day) {
        return report(EARLIEST, day).stream().map(Summary::balance).reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public record Flow(BigDecimal in, BigDecimal out) {
    }

    private static void apply(CashAccount a, String name, String type, String currency,
                              BigDecimal openingBalance, LocalDate openingDate) {
        if (name == null || name.isBlank()) {
            throw ApiException.badRequest("Hesap ismi zorunlu");
        }
        if (!CashAccount.CASH.equals(type) && !CashAccount.BANK.equals(type)) {
            throw ApiException.badRequest("Hesap türü CASH veya BANK olmalı");
        }
        a.setName(name.trim());
        a.setAccountType(type);
        a.setCurrency(currency == null || currency.isBlank() ? "USD" : currency.toUpperCase());
        a.setOpeningBalance(openingBalance == null ? BigDecimal.ZERO : openingBalance);
        a.setOpeningBalanceDate(openingDate);
    }
}
