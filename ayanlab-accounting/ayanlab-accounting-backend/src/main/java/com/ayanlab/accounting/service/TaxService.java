package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.TaxRate;
import com.ayanlab.accounting.repository.TaxRateRepository;
import com.ayanlab.accounting.tax.TaxCalculator;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

/** Oranları veritabanından çözer ve saf TaxCalculator'a verir. */
@Service
public class TaxService {

    private final TaxRateRepository rates;

    public TaxService(TaxRateRepository rates) {
        this.rates = rates;
    }

    public TaxCalculator.RateSet ratesFor(String state, String locality, LocalDate date) {
        if (state == null) {
            return TaxCalculator.RateSet.none();
        }
        BigDecimal stateRate = activeRate(state, "", date).orElse(BigDecimal.ZERO);
        BigDecimal localRate = (locality == null || locality.isBlank())
                ? BigDecimal.ZERO
                : activeRate(state, locality, date).orElse(BigDecimal.ZERO);
        return new TaxCalculator.RateSet(stateRate, localRate);
    }

    private Optional<BigDecimal> activeRate(String state, String locality, LocalDate date) {
        List<TaxRate> found = rates.findActive(state, locality, date);
        return found.isEmpty() ? Optional.empty() : Optional.of(found.get(0).getRate());
    }
}
