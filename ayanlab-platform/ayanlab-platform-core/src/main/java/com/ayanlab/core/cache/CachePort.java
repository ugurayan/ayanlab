package com.ayanlab.core.cache;

import java.time.Duration;
import java.util.Optional;

/**
 * Shared cache port for product backends (HRM TODO P0-02, TR-ARC-005).
 * Implementations live in platform-backend (Redis).
 */
public interface CachePort {

    <T> Optional<T> get(String key, Class<T> type);

    void set(String key, Object value, Duration ttl);

    void invalidate(String key);

    void invalidateByPrefix(String prefix);
}
