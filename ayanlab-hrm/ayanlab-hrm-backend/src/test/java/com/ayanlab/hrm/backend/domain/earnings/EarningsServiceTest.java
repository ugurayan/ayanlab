package com.ayanlab.hrm.backend.domain.earnings;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBooking;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceBookingRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftRepository;
import java.time.Instant;
import java.time.YearMonth;
import java.time.ZoneOffset;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

/** Q4-05: check-in → complete → earnings reflects completed shift pay. */
@ExtendWith(MockitoExtension.class)
class EarningsServiceTest {

    @Mock
    MarketplaceBookingRepository bookings;
    @Mock
    MarketplaceShiftRepository shifts;

    @InjectMocks
    EarningsService service;

    @Test
    @SuppressWarnings("unchecked")
    void completedBookingAppearsInPeriodEarnings() {
        UUID workerId = UUID.randomUUID();
        UUID shiftId = UUID.randomUUID();
        YearMonth ym = YearMonth.now(ZoneOffset.UTC);

        MarketplaceBooking booking = new MarketplaceBooking();
        booking.setId(UUID.randomUUID());
        booking.setWorkerId(workerId);
        booking.setShiftId(shiftId);
        booking.setStatus("completed");

        MarketplaceShift shift = new MarketplaceShift();
        shift.setId(shiftId);
        shift.setStartsAt(ym.atDay(10).atStartOfDay().toInstant(ZoneOffset.UTC));
        shift.setTotalCents(4500L);

        when(bookings.findByWorkerIdAndStatus(workerId, "completed")).thenReturn(List.of(booking));
        when(shifts.findById(shiftId)).thenReturn(Optional.of(shift));

        CoreContext ctx = CoreContext.builder().userId(workerId).build();
        Map<String, Object> summary = service.summary(ym.toString(), ctx);
        Map<String, Object> cards = (Map<String, Object>) summary.get("cards");

        assertEquals(4500L, ((Number) cards.get("periodEarningsCents")).longValue());
        assertEquals(1, ((Number) cards.get("completedShifts")).intValue());
    }
}
