package com.ayanlab.hrm.backend.domain.demo;

import java.util.UUID;

/** Stable UUIDs for domain demo seed (slice 1). */
public final class DemoIds {
    private DemoIds() {}

    /** Synthetic employer org key used when platform org UUID is unknown at seed time. */
    public static final UUID EMPLOYER_ORG = UUID.fromString("d0e10000-0000-4000-8000-000000000001");

    public static final UUID WORKER_MAYA = UUID.fromString("d0e10000-0000-4000-8000-000000000011");
    public static final UUID WORKER_JONAH = UUID.fromString("d0e10000-0000-4000-8000-000000000012");
    public static final UUID WORKER_PRIYA = UUID.fromString("d0e10000-0000-4000-8000-000000000013");

    public static final UUID SHIFT_DINNER = UUID.fromString("d0e10000-0000-4000-8000-000000000101");
    public static final UUID SHIFT_LUNCH = UUID.fromString("d0e10000-0000-4000-8000-000000000102");
    public static final UUID SHIFT_WAREHOUSE = UUID.fromString("d0e10000-0000-4000-8000-000000000103");

    public static final UUID BOOKING_PENDING = UUID.fromString("d0e10000-0000-4000-8000-000000000201");
    public static final UUID BOOKING_BOOKED = UUID.fromString("d0e10000-0000-4000-8000-000000000202");
    public static final UUID BOOKING_CHECKED_IN = UUID.fromString("d0e10000-0000-4000-8000-000000000203");
    public static final UUID BOOKING_COMPLETED = UUID.fromString("d0e10000-0000-4000-8000-000000000204");
}
