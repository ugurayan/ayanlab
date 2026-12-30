package com.ayanlab.core.cache;

import java.time.Duration;
import java.util.Optional;

/**
 * Port for a shared key/value cache used by product backends.
 *
 * What: typed get, set with TTL, invalidate one key, and invalidate by prefix.
 * Why: products depend on this interface, not on Redis, so the storage can change without
 * touching business code. The platform backend provides the Redis implementation.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public interface CachePort {

    <T> Optional<T> get(String key, Class<T> type);

    void set(String key, Object value, Duration ttl);

    void invalidate(String key);

    void invalidateByPrefix(String prefix);
}
