package com.ayanlab.core.infra.cache;

import com.ayanlab.core.cache.CachePort;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.time.Duration;
import java.time.Instant;
import java.util.Iterator;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Cache kept in the JVM's memory, used when Redis is disabled (tests and local runs).
 *
 * How: values are stored as JSON and read back as the requested type. Expired entries are removed when
 * they are read. Note: the cache is per instance and is lost on restart, and it is not shared between
 * several running instances.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class InMemoryCachePort implements CachePort {

    private final ObjectMapper mapper;
    private final Map<String, Entry> store = new ConcurrentHashMap<>();

    public InMemoryCachePort(ObjectMapper mapper) {
        this.mapper = mapper;
    }

    @Override
    public <T> Optional<T> get(String key, Class<T> type) {
        Entry entry = store.get(key);
        if (entry == null) {
            return Optional.empty();
        }
        if (entry.expiresAt != null && Instant.now().isAfter(entry.expiresAt)) {
            store.remove(key);
            return Optional.empty();
        }
        try {
            return Optional.ofNullable(mapper.readValue(entry.json, type));
        } catch (Exception e) {
            store.remove(key);
            return Optional.empty();
        }
    }

    @Override
    public void set(String key, Object value, Duration ttl) {
        try {
            Instant expires = ttl == null || ttl.isZero() || ttl.isNegative()
                    ? null
                    : Instant.now().plus(ttl);
            store.put(key, new Entry(mapper.writeValueAsString(value), expires));
        } catch (Exception e) {
            throw new IllegalStateException("cache serialize failed: " + e.getMessage(), e);
        }
    }

    @Override
    public void invalidate(String key) {
        store.remove(key);
    }

    @Override
    public void invalidateByPrefix(String prefix) {
        Iterator<Map.Entry<String, Entry>> it = store.entrySet().iterator();
        while (it.hasNext()) {
            if (it.next().getKey().startsWith(prefix)) {
                it.remove();
            }
        }
    }

    private record Entry(String json, Instant expiresAt) {}
}
