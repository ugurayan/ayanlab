package com.ayanlab.core.infra.session;

import com.ayanlab.core.infra.cache.InMemoryCachePort;
import com.ayanlab.core.session.DeviceSessionRecord;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.List;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.*;

class CacheBackedDeviceSessionAdapterTest {

    private CacheBackedDeviceSessionAdapter port;

    @BeforeEach
    void setUp() {
        ObjectMapper mapper = new ObjectMapper().registerModule(new JavaTimeModule());
        port = new CacheBackedDeviceSessionAdapter(new InMemoryCachePort(mapper));
    }

    @Test
    void registerTouchRevokeAndList() {
        UUID userId = UUID.randomUUID();
        UUID appId = UUID.randomUUID();
        String sid = UUID.randomUUID().toString();

        DeviceSessionRecord created = port.register(
                userId, appId, null, sid, "Mobile", "iOS", Duration.ofDays(7));
        assertFalse(created.isRevoked());
        assertTrue(port.isActive(sid));

        port.touch(sid);
        List<DeviceSessionRecord> listed = port.listForUser(userId);
        assertEquals(1, listed.size());
        assertEquals(sid, listed.get(0).getSessionId());

        port.revoke(sid);
        assertFalse(port.isActive(sid));
        assertTrue(port.listForUser(userId).isEmpty());
    }

    @Test
    void revokeAllAndAccessBlacklist() {
        UUID userId = UUID.randomUUID();
        String a = UUID.randomUUID().toString();
        String b = UUID.randomUUID().toString();
        port.register(userId, UUID.randomUUID(), null, a, "Web", null, Duration.ofDays(1));
        port.register(userId, UUID.randomUUID(), null, b, "Mobile", null, Duration.ofDays(1));
        assertEquals(2, port.listForUser(userId).size());

        port.revokeAllForUser(userId);
        assertTrue(port.listForUser(userId).isEmpty());
        assertFalse(port.isActive(a));

        port.blacklistAccess("jti-1", Duration.ofMinutes(5));
        assertTrue(port.isAccessBlacklisted("jti-1"));
        assertFalse(port.isAccessBlacklisted("other"));
    }
}
