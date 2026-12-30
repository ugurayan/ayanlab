package com.ayanlab.core.authz.cache;

import java.time.Duration;
import java.util.Optional;

/**
 * Cache store that never caches.
 *
 * What: get() always returns empty and put() discards the snapshot.
 * Why: lets the application run with the cache disabled (for example in tests or
 * when Redis is not available) without changing any calling code.
 * How: selected by AuthzCacheConfiguration when ayanlabs.authz-cache.enabled=false.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public class NoOpProfileAuthzCacheStore implements ProfileAuthzCacheStore {

    @Override
    public Optional<ProfileAuthzSnapshot> get(String key) {
        return Optional.empty();
    }

    @Override
    public void put(String key, ProfileAuthzSnapshot snapshot, Duration ttl) {
    }
}
