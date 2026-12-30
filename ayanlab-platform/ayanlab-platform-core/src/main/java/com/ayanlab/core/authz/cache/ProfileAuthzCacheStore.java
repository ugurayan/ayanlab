package com.ayanlab.core.authz.cache;

import java.time.Duration;
import java.util.Optional;

/**
 * Storage abstraction for cached authorization snapshots.
 *
 * What: get(key) and put(key, snapshot, ttl).
 * Why: the service must not depend on Redis directly; tests and the disabled mode use other
 * implementations (NoOpProfileAuthzCacheStore, RedisProfileAuthzCacheStore).
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public interface ProfileAuthzCacheStore {

    Optional<ProfileAuthzSnapshot> get(String key);

    void put(String key, ProfileAuthzSnapshot snapshot, Duration ttl);
}
