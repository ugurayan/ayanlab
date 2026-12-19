package com.ayanlab.accounting.tax;

import static org.assertj.core.api.Assertions.assertThat;

import java.math.BigDecimal;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Test;

class TaxCalculatorTest {

    private static final Set<String> NEXUS = Set.of("CA", "TX");
    private static final TaxCalculator.RateSet CA = new TaxCalculator.RateSet(
            new BigDecimal("0.0725"), BigDecimal.ZERO);

    private static TaxCalculator.Line line(String amount, boolean taxable) {
        return new TaxCalculator.Line(new BigDecimal(amount), taxable);
    }

    @Test
    void appliesStateRateToTaxableLines() {
        var r = TaxCalculator.calculate("CA", NEXUS, CA, false,
                List.of(line("100.00", true)));

        assertThat(r.stateTax()).isEqualByComparingTo("7.25");
        assertThat(r.totalTax()).isEqualByComparingTo("7.25");
        assertThat(r.nexusApplied()).isTrue();
    }

    @Test
    void nonTaxableLinesAreExcludedFromBase() {
        var r = TaxCalculator.calculate("CA", NEXUS, CA, false,
                List.of(line("100.00", true), line("50.00", false)));

        assertThat(r.taxableBase()).isEqualByComparingTo("100.00");
        assertThat(r.totalTax()).isEqualByComparingTo("7.25");
    }

    @Test
    void roundsHalfUpToCents() {
        // 0.0725 * 10.10 = 0.73225 -> 0.73
        var r = TaxCalculator.calculate("CA", NEXUS, CA, false,
                List.of(line("10.10", true)));

        assertThat(r.totalTax()).isEqualByComparingTo("0.73");
    }

    @Test
    void addsLocalRateOnTopOfStateRate() {
        var rates = new TaxCalculator.RateSet(new BigDecimal("0.0625"), new BigDecimal("0.0200"));
        var r = TaxCalculator.calculate("TX", NEXUS, rates, false,
                List.of(line("100.00", true)));

        assertThat(r.stateTax()).isEqualByComparingTo("6.25");
        assertThat(r.localTax()).isEqualByComparingTo("2.00");
        assertThat(r.totalTax()).isEqualByComparingTo("8.25");
    }

    @Test
    void noTaxWhenStateIsNotNexus() {
        var r = TaxCalculator.calculate("NY", NEXUS, CA, false,
                List.of(line("100.00", true)));

        assertThat(r.totalTax()).isEqualByComparingTo("0.00");
        assertThat(r.nexusApplied()).isFalse();
    }

    @Test
    void noTaxWhenCustomerIsExempt() {
        var r = TaxCalculator.calculate("CA", NEXUS, CA, true,
                List.of(line("100.00", true)));

        assertThat(r.totalTax()).isEqualByComparingTo("0.00");
        assertThat(r.taxableBase()).isEqualByComparingTo("100.00");
    }

    @Test
    void noTaxWhenNoShipToState() {
        var r = TaxCalculator.calculate(null, NEXUS, CA, false,
                List.of(line("100.00", true)));

        assertThat(r.totalTax()).isEqualByComparingTo("0.00");
    }
}
