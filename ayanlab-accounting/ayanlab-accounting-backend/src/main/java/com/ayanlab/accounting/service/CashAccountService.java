package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.CashAccount;
import com.ayanlab.accounting.repository.CashAccountRepository;
import com.ayanlab.accounting.repository.PaymentRepository;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CashAccountService {

    public record Summary(CashAccount account, BigDecimal inflow, BigDecimal balance) {
    }

    private final CashAccountRepository accounts;
    private final PaymentRepository payments;

    public CashAccountService(CashAccountRepository accounts, PaymentRepository payments) {
        this.accounts = accounts;
        this.payments = payments;
    }

    @Transactional(readOnly = true)
    public List<CashAccount> list() {
        return accounts.findAllByOrderByNameAsc();
    }

    @Transactional(readOnly = true)
    public CashAccount get(Long id) {
        return accounts.findById(id).orElseThrow(() -> ApiException.notFound("Kasa/banka"));
    }

    /** Ödemeler hesap verilmezse bu varsayılan kasaya yazılır (ilk aktif hesap). */
    @Transactional(readOnly = true)
    public Optional<CashAccount> defaultAccount() {
        return accounts.findFirstByActiveTrueOrderByIdAsc();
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

    /** Dönem içi giriş (ödemeler) ve dönem sonu bakiye (açılış + bu hesaba ait tüm ödemeler, tarih aralığında). */
    @Transactional(readOnly = true)
    public List<Summary> report(LocalDate from, LocalDate to) {
        return accounts.findAllByOrderByNameAsc().stream().map(a -> {
            BigDecimal inflow = payments.sumForAccount(a.getId(), from, to);
            BigDecimal before = a.getOpeningBalanceDate().isAfter(to) ? BigDecimal.ZERO
                    : payments.sumForAccount(a.getId(), a.getOpeningBalanceDate(), to);
            return new Summary(a, inflow, a.getOpeningBalance().add(before));
        }).toList();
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
