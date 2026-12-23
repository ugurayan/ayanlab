package com.ayanlab.core.service.account;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.UserRepository;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

class AccountAvailabilityServiceTest {

    private final Map<String, Object> store = new HashMap<>();
    private final CachePort cache = new CachePort() {
        @Override public <T> Optional<T> get(String key, Class<T> type) { return Optional.ofNullable(store.get(key)).map(type::cast); }
        @Override public void set(String key, Object value, Duration ttl) { store.put(key, value); }
        @Override public void invalidate(String key) { store.remove(key); }
        @Override public void invalidateByPrefix(String prefix) { store.keySet().removeIf(k -> k.startsWith(prefix)); }
    };

    private final UUID appA = UUID.randomUUID();
    private final UUID appB = UUID.randomUUID();

    @Test
    void emailTakenOnlyInTheSameApp() {
        UserRepository users = mock(UserRepository.class);
        when(users.existsByEmailAndAppId("ugur@example.com", appA)).thenReturn(true);
        when(users.existsByEmailAndAppId("ugur@example.com", appB)).thenReturn(false);
        var service = new AccountAvailabilityService(users, cache);

        assertEquals(true, service.check(appA, " Ugur@Example.com ", null, "ip1").emailTaken());
        assertEquals(false, service.check(appB, "ugur@example.com", null, "ip1").emailTaken());
    }

    @Test
    void mobileIsMatchedInEveryStoredForm() {
        UserRepository users = mock(UserRepository.class);
        when(users.existsByMobileAndAppId("+12125550205", appA)).thenReturn(true);
        var service = new AccountAvailabilityService(users, cache);

        var r = service.check(appA, null, "(212) 555-0205", "ip2");
        assertEquals(true, r.mobileTaken());
        assertNull(r.emailTaken(), "unchecked fields stay null");
    }

    @Test
    void mobileVariantsCoverDigitsAndE164() {
        assertEquals(java.util.Set.of("2125550205", "+12125550205"), AccountAvailabilityService.mobileVariants("(212) 555-0205").stream()
                .filter(v -> !v.equals("+2125550205")).collect(java.util.stream.Collectors.toSet()));
        assertTrue(AccountAvailabilityService.mobileVariants("+1 (212) 555-0205").contains("2125550205"));
        assertTrue(AccountAvailabilityService.mobileVariants("").isEmpty());
    }

    @Test
    void appIdAndAtLeastOneFieldAreRequired() {
        var service = new AccountAvailabilityService(mock(UserRepository.class), cache);
        assertThrows(BadRequestException.class, () -> service.check(null, "a@b.co", null, "ip3"));
        assertThrows(BadRequestException.class, () -> service.check(appA, null, null, "ip3"));
    }

    @Test
    void clientIsRateLimited() {
        UserRepository users = mock(UserRepository.class);
        when(users.existsByEmailAndAppId(anyString(), eq(appA))).thenReturn(false);
        var service = new AccountAvailabilityService(users, cache);
        for (int i = 0; i < AccountAvailabilityService.MAX_CHECKS_PER_WINDOW; i++) {
            service.check(appA, "x@y.co", null, "ip4");
        }
        assertThrows(CoreException.class, () -> service.check(appA, "x@y.co", null, "ip4"));
        assertDoesNotThrow(() -> service.check(appA, "x@y.co", null, "other-ip"));
    }
}
