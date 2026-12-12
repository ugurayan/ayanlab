package com.ayanlab.hrm.backend.domain.ops;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class OpsPropertiesTest {

    @Test
    void defaultsIncludeWorkerShiftsAndMinVersion() {
        OpsProperties ops = new OpsProperties();
        assertEquals("1.0.0", ops.getMinAppVersion());
        assertFalse(ops.isForceUpdate());
        assertTrue(ops.getFeatureFlags().get("worker.shifts"));
        assertFalse(ops.getFeatureFlags().get("payments.enabled"));
    }
}
