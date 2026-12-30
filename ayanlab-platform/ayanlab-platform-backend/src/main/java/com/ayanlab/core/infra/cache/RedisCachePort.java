package com.ayanlab.core.infra.cache;

import com.ayanlab.core.cache.CachePort;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.redis.core.StringRedisTemplate;

import java.time.Duration;
import java.util.Optional;
import java.util.Set;

/**
 * CachePort backed by Redis. Values are stored as JSON under a key prefix (for example
 * platform:cache:), so several applications can share one Redis without key clashes.
 *
 * Failure policy: a read that fails is logged and treated as a miss. A write that fails raises an
 * error, so the caller knows the value was not stored.
 * Caveat: invalidateByPrefix() uses Redis KEYS, which scans every key and can be slow on a large
 * Redis. It is fine for small sets and should be replaced with SCAN or tracked keys if the cache grows.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public class RedisCachePort implements CachePort {

    private static final Logger log = LoggerFactory.getLogger(RedisCachePort.class);

    private final StringRedisTemplate redis;
    private final ObjectMapper mapper;
    private final String keyPrefix;

    public RedisCachePort(StringRedisTemplate redis, ObjectMapper mapper, String keyPrefix) {
        this.redis = redis;
        this.mapper = mapper;
        this.keyPrefix = keyPrefix == null ? "" : keyPrefix;
    }

    private String k(String key) {
        return keyPrefix + key;
    }

    @Override
    public <T> Optional<T> get(String key, Class<T> type) {
        try {
            String json = redis.opsForValue().get(k(key));
            if (json == null || json.isBlank()) {
                return Optional.empty();
            }
            return Optional.ofNullable(mapper.readValue(json, type));
        } catch (Exception e) {
            log.warn("cache get failed key={}: {}", key, e.getMessage());
            return Optional.empty();
        }
    }

    @Override
    public void set(String key, Object value, Duration ttl) {
        try {
            String json = mapper.writeValueAsString(value);
            if (ttl == null || ttl.isZero() || ttl.isNegative()) {
                redis.opsForValue().set(k(key), json);
            } else {
                redis.opsForValue().set(k(key), json, ttl);
            }
        } catch (Exception e) {
            throw new IllegalStateException("cache set failed: " + e.getMessage(), e);
        }
    }

    @Override
    public void invalidate(String key) {
        redis.delete(k(key));
    }

    /**
     * Deletes every key that starts with the prefix. Uses KEYS (see the class caveat).
     *
     * @createdDate 2026-12-12
     * @updateDate 2026-12-12
     */
    @Override
    public void invalidateByPrefix(String prefix) {
        String pattern = k(prefix) + "*";
        Set<String> keys = redis.keys(pattern);
        if (keys != null && !keys.isEmpty()) {
            redis.delete(keys);
        }
    }
}
