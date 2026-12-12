package com.ayanlab.crm.backend.service;

import com.ayanlab.crm.backend.domain.CrmEnums.DiscountType;
import com.ayanlab.crm.backend.domain.CrmEnums.LineType;
import com.ayanlab.crm.backend.dto.CrmDtos.LineRequest;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;

/**
 * Totals for quotes and orders (US rules).
 * Lines are priced either excluding tax (default) or including tax; the document discount is applied to the
 * net subtotal and tax is re-proportioned after the discount.
 */
public final class DocumentCalculator {

    private static final int SCALE = 2;
    private static final BigDecimal HUNDRED = BigDecimal.valueOf(100);

    private DocumentCalculator() {}

    public record LineCalc(BigDecimal net, BigDecimal tax, BigDecimal gross) {}

    public record Totals(BigDecimal subtotal, BigDecimal discount, BigDecimal tax, BigDecimal total,
                         List<LineCalc> lines) {}

    public static Totals compute(List<LineRequest> lines, boolean pricesIncludeTax,
                                 DiscountType discountType, BigDecimal discountValue) {
        List<LineCalc> calcs = new ArrayList<>();
        BigDecimal subtotal = BigDecimal.ZERO;
        BigDecimal taxBeforeDiscount = BigDecimal.ZERO;

        for (LineRequest line : lines == null ? List.<LineRequest>of() : lines) {
            if (line.lineType() == LineType.TITLE) {
                calcs.add(new LineCalc(BigDecimal.ZERO, BigDecimal.ZERO, BigDecimal.ZERO));
                continue;
            }
            BigDecimal qty = nz(line.quantity(), BigDecimal.ONE);
            BigDecimal unit = nz(line.unitPrice(), BigDecimal.ZERO);
            BigDecimal rate = nz(line.taxRate(), BigDecimal.ZERO);
            BigDecimal net;
            BigDecimal gross;
            if (pricesIncludeTax) {
                gross = unit.multiply(qty).setScale(SCALE, RoundingMode.HALF_UP);
                net = gross.divide(BigDecimal.ONE.add(rate.divide(HUNDRED, 6, RoundingMode.HALF_UP)),
                        SCALE, RoundingMode.HALF_UP);
            } else {
                net = unit.multiply(qty).setScale(SCALE, RoundingMode.HALF_UP);
                gross = net.add(net.multiply(rate).divide(HUNDRED, SCALE, RoundingMode.HALF_UP));
            }
            BigDecimal tax = gross.subtract(net);
            calcs.add(new LineCalc(net, tax, gross));
            subtotal = subtotal.add(net);
            taxBeforeDiscount = taxBeforeDiscount.add(tax);
        }

        BigDecimal value = nz(discountValue, BigDecimal.ZERO);
        BigDecimal discount = discountType == DiscountType.AMOUNT
                ? value
                : subtotal.multiply(value).divide(HUNDRED, SCALE, RoundingMode.HALF_UP);
        discount = discount.max(BigDecimal.ZERO).min(subtotal).setScale(SCALE, RoundingMode.HALF_UP);

        BigDecimal factor = subtotal.signum() == 0
                ? BigDecimal.ZERO
                : subtotal.subtract(discount).divide(subtotal, 10, RoundingMode.HALF_UP);
        BigDecimal tax = taxBeforeDiscount.multiply(factor).setScale(SCALE, RoundingMode.HALF_UP);
        BigDecimal total = subtotal.subtract(discount).add(tax).setScale(SCALE, RoundingMode.HALF_UP);
        return new Totals(subtotal.setScale(SCALE, RoundingMode.HALF_UP), discount, tax, total, calcs);
    }

    private static BigDecimal nz(BigDecimal v, BigDecimal fallback) {
        return v != null ? v : fallback;
    }
}
