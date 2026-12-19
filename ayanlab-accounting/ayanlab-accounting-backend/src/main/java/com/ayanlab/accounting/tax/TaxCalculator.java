package com.ayanlab.accounting.tax;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import java.util.Set;

/**
 * Saf (I/O'suz) sales tax hesaplayıcı. Oranlar dışarıdan verilir; burada hiçbir eyalet oranı sabit değildir.
 *
 * Kurallar (v1, destination-based):
 * - İşletmenin nexus listesinde olmayan eyalete satış -> vergi yok (tahsil yükümlülüğü yok).
 * - Müşterinin muafiyet sertifikası varsa -> vergi yok.
 * - Satır bazında vergi: satır tutarı * (eyalet oranı + yerel oran), sent'e HALF_UP yuvarlanır.
 * - Vergiye tabi olmayan satırlar (taxable=false) vergisizdir.
 */
public final class TaxCalculator {

    private TaxCalculator() {
    }

    public record Line(BigDecimal amount, boolean taxable) {
    }

    public record RateSet(BigDecimal stateRate, BigDecimal localRate) {
        public static RateSet none() {
            return new RateSet(BigDecimal.ZERO, BigDecimal.ZERO);
        }

        public BigDecimal combined() {
            return stateRate.add(localRate);
        }
    }

    public record Result(BigDecimal taxableBase, BigDecimal stateTax, BigDecimal localTax,
                         BigDecimal totalTax, boolean nexusApplied, String note) {
    }

    /**
     * @param shipToState  müşterinin teslimat eyaleti (ör. "CA")
     * @param nexusStates  işletmenin vergi tahsil yükümlülüğü olduğu eyaletler
     * @param rates        teslimat eyaleti/yerel bölge için geçerli oranlar
     * @param hasExemption müşteride geçerli muafiyet sertifikası var mı
     * @param lines        fatura satırları
     */
    public static Result calculate(String shipToState,
                                   Set<String> nexusStates,
                                   RateSet rates,
                                   boolean hasExemption,
                                   List<Line> lines) {
        BigDecimal taxableBase = BigDecimal.ZERO;
        for (Line line : lines) {
            if (line.taxable()) {
                taxableBase = taxableBase.add(line.amount());
            }
        }
        taxableBase = scale(taxableBase);

        if (hasExemption) {
            return zero(taxableBase, false, "Müşteri muafiyet sertifikasına sahip");
        }
        if (shipToState == null || nexusStates == null || !nexusStates.contains(shipToState)) {
            return zero(taxableBase, false, "Teslimat eyaletinde tahsil yükümlülüğü yok (nexus değil)");
        }

        BigDecimal stateTax = scale(taxableBase.multiply(rates.stateRate()));
        BigDecimal localTax = scale(taxableBase.multiply(rates.localRate()));
        // Satır bazında yuvarlama farkı olmaması için tek toplam üzerinden yuvarlıyoruz.
        return new Result(taxableBase, stateTax, localTax, stateTax.add(localTax), true, null);
    }

    private static Result zero(BigDecimal base, boolean nexus, String note) {
        return new Result(base, BigDecimal.ZERO.setScale(2, RoundingMode.HALF_UP),
                BigDecimal.ZERO.setScale(2, RoundingMode.HALF_UP),
                BigDecimal.ZERO.setScale(2, RoundingMode.HALF_UP), nexus, note);
    }

    private static BigDecimal scale(BigDecimal v) {
        return v.setScale(2, RoundingMode.HALF_UP);
    }
}
