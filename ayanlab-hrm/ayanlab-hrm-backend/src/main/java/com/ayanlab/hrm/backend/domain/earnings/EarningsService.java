package com.ayanlab.hrm.backend.domain.earnings;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftRepository;
import java.time.YearMonth;
import java.time.ZoneOffset;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class EarningsService {

    private final MarketplaceBookingRepository bookings;
    private final MarketplaceShiftRepository shifts;

    @Transactional(readOnly = true)
    public Map<String, Object> summary(String month, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        YearMonth ym = month == null || month.isBlank() ? YearMonth.now(ZoneOffset.UTC) : YearMonth.parse(month);
        var start = ym.atDay(1).atStartOfDay().toInstant(ZoneOffset.UTC);
        var end = ym.plusMonths(1).atDay(1).atStartOfDay().toInstant(ZoneOffset.UTC);

        List<MarketplaceBooking> completed = bookings.findByWorkerIdAndStatus(workerId, "completed");
        long periodCents = 0;
        int shiftsCount = 0;
        for (MarketplaceBooking b : completed) {
            MarketplaceShift s = shifts.findById(b.getShiftId()).orElse(null);
            if (s == null || s.getStartsAt() == null) {
                continue;
            }
            if (s.getStartsAt().isBefore(start) || !s.getStartsAt().isBefore(end)) {
                continue;
            }
            periodCents += s.getTotalCents() == null ? 0 : s.getTotalCents();
            shiftsCount++;
        }

        Map<String, Object> cards = new HashMap<>();
        cards.put("periodEarningsCents", periodCents);
        cards.put("completedShifts", shiftsCount);
        cards.put("topProProgress", Map.of("completed", shiftsCount, "target", 5, "windowDays", 65));
        cards.put("referralRewardCents", 0);
        cards.put("onboardingBonusStub", Map.of("status", "pending"));
        cards.put("currency", "USD");

        Map<String, Object> out = new HashMap<>();
        out.put("month", ym.toString());
        out.put("cards", cards);
        return out;
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
