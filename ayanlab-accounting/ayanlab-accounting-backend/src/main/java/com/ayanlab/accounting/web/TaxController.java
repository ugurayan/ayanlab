package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.Business;
import com.ayanlab.accounting.domain.TaxJurisdiction;
import com.ayanlab.accounting.repository.TaxJurisdictionRepository;
import com.ayanlab.accounting.service.BusinessService;
import com.ayanlab.accounting.service.ReportService;
import com.ayanlab.accounting.service.TaxService;
import com.ayanlab.accounting.tax.TaxCalculator;
import jakarta.validation.Valid;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api")
public class TaxController {

    private final TaxService tax;
    private final BusinessService business;
    private final TaxJurisdictionRepository jurisdictions;
    private final ReportService reports;

    public TaxController(TaxService tax, BusinessService business,
                         TaxJurisdictionRepository jurisdictions, ReportService reports) {
        this.tax = tax;
        this.business = business;
        this.jurisdictions = jurisdictions;
        this.reports = reports;
    }

    /** Fatura kaydetmeden vergi tahmini. */
    @PostMapping("/tax/estimate")
    public Api.TaxEstimateResponse estimate(@Valid @RequestBody Api.TaxEstimateRequest req) {
        Business biz = business.get();
        List<TaxCalculator.Line> lines = req.lines().stream()
                .map(l -> new TaxCalculator.Line(
                        (l.unitPrice() == null ? BigDecimal.ZERO : l.unitPrice()).multiply(l.quantity()),
                        l.taxable() == null || l.taxable()))
                .toList();
        String state = req.shipState().toUpperCase();
        TaxCalculator.RateSet rates = tax.ratesFor(state,
                req.localityCode() == null ? "" : req.localityCode(), LocalDate.now());
        TaxCalculator.Result r = TaxCalculator.calculate(state, biz.getNexusStates(), rates,
                req.exempt(), lines);
        return new Api.TaxEstimateResponse(state, r.taxableBase(), r.stateTax(), r.localTax(),
                r.totalTax(), r.nexusApplied(), r.note());
    }

    @GetMapping("/tax/jurisdictions")
    public List<TaxJurisdiction> jurisdictions() {
        return jurisdictions.findAllByOrderByStateCodeAscLocalityCodeAsc();
    }

    @GetMapping("/reports/sales-tax")
    public Map<String, Object> salesTax(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return Map.of("from", from, "to", to, "rows", reports.salesTaxByState(from, to));
    }
}
