package com.ayanlab.core.infra.cache;

import com.ayanlab.core.cache.CachePort;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.redis.core.StringRedisTemplate;

import java.time.Duration;
import java.util.Optional;
import java.util.Set;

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

    @Override
    public void invalidateByPrefix(String prefix) {
        String pattern = k(prefix) + "*";
        Set<String> keys = redis.keys(pattern);
        if (keys != null && !keys.isEmpty()) {
            redis.delete(keys);
        }
    }
}
