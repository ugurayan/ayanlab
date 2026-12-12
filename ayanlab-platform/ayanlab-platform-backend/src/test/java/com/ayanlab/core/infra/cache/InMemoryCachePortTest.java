package com.ayanlab.core.infra.cache;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class InMemoryCachePortTest {

    @Test
    void setGetInvalidateByPrefix() {
        InMemoryCachePort cache = new InMemoryCachePort(new ObjectMapper());
        cache.set("shifts:list:a", Map.of("n", 1), Duration.ofMinutes(5));
        cache.set("shifts:list:b", Map.of("n", 2), Duration.ofMinutes(5));
        cache.set("other", Map.of("n", 3), Duration.ofMinutes(5));

        assertEquals(1, cache.get("shifts:list:a", Map.class).orElseThrow().get("n"));
        cache.invalidateByPrefix("shifts:list:");
        assertTrue(cache.get("shifts:list:a", Map.class).isEmpty());
        assertTrue(cache.get("shifts:list:b", Map.class).isEmpty());
        assertEquals(3, cache.get("other", Map.class).orElseThrow().get("n"));
    }
}
