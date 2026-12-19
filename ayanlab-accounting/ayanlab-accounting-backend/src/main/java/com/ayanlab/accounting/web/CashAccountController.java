package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.CashAccount;
import com.ayanlab.accounting.service.CashAccountService;
import jakarta.validation.Valid;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api")
public class CashAccountController {

    private final CashAccountService service;

    public CashAccountController(CashAccountService service) {
        this.service = service;
    }

    @GetMapping("/cash-accounts")
    public List<Map<String, Object>> list() {
        return service.list().stream().map(CashAccountController::view).toList();
    }

    @GetMapping("/cash-accounts/{id}")
    public Map<String, Object> get(@PathVariable Long id) {
        return view(service.get(id));
    }

    @PostMapping("/cash-accounts")
    @ResponseStatus(HttpStatus.CREATED)
    public Map<String, Object> create(@Valid @RequestBody Api.CashAccountRequest req) {
        return view(service.create(req.name(), req.accountType(), req.currency(),
                req.openingBalance(), req.openingBalanceDate()));
    }

    @PutMapping("/cash-accounts/{id}")
    public Map<String, Object> update(@PathVariable Long id, @Valid @RequestBody Api.CashAccountRequest req) {
        return view(service.update(id, req.name(), req.accountType(), req.currency(),
                req.openingBalance(), req.openingBalanceDate(), req.active() == null || req.active()));
    }

    /** Kasa/banka raporu: dönem girişleri ve dönem sonu bakiyeler. */
    @GetMapping("/reports/cash")
    public Map<String, Object> report(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        var rows = service.report(from, to).stream().map(s -> Map.<String, Object>of(
                "id", s.account().getId(),
                "name", s.account().getName(),
                "accountType", s.account().getAccountType(),
                "currency", s.account().getCurrency(),
                "inflow", s.inflow(),
                "balance", s.balance())).toList();
        BigDecimal inflow = rows.stream().map(r -> (BigDecimal) r.get("inflow")).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal balance = rows.stream().map(r -> (BigDecimal) r.get("balance")).reduce(BigDecimal.ZERO, BigDecimal::add);
        return Map.of("from", from, "to", to, "rows", rows, "totalInflow", inflow, "totalBalance", balance);
    }

    static Map<String, Object> view(CashAccount a) {
        return Map.of(
                "id", a.getId(),
                "name", a.getName(),
                "accountType", a.getAccountType(),
                "currency", a.getCurrency(),
                "openingBalance", a.getOpeningBalance(),
                "openingBalanceDate", a.getOpeningBalanceDate(),
                "active", a.isActive());
    }
}
