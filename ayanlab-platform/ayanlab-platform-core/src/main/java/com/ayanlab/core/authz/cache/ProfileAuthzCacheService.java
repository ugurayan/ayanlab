package com.ayanlab.core.authz.cache;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.exception.ForbiddenException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

/**
 * Resolves the effective permissions of the caller's profile, using Redis when possible.
 *
 * What: returns a ProfileAuthzSnapshot (permissions, roles, policy groups, version) for the
 * profile in the current CoreContext.
 * Why: calling the platform on every request is slow. A cached snapshot is served from Redis
 * and only refreshed when it is missing, expired, or older than the token's authz version.
 * How: resolve() reads the cache under "prefix:profileId"; a hit is reused only if the
 * token's authzVersion matches (or the token has none). On a miss or stale entry it asks
 * ProfileAuthzSource, stores the result with a TTL, and returns it. Cache read and write
 * errors are logged and ignored, so Redis being down degrades to remote calls, not failures.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
@Service
public class ProfileAuthzCacheService {

    private static final Logger log = LoggerFactory.getLogger(ProfileAuthzCacheService.class);

    private final AuthzCacheProperties properties;
    private final ProfileAuthzCacheStore store;
    private final ProfileAuthzSource source;
    private final Clock clock;

    @Autowired
    public ProfileAuthzCacheService(
            AuthzCacheProperties properties, ProfileAuthzCacheStore store, ProfileAuthzSource source) {
        this(properties, store, source, Clock.systemUTC());
    }

    ProfileAuthzCacheService(
            AuthzCacheProperties properties,
            ProfileAuthzCacheStore store,
            ProfileAuthzSource source,
            Clock clock) {
        this.properties = properties;
        this.store = store;
        this.source = source;
        this.clock = clock;
    }

    /**
     * Returns the snapshot for the caller, from cache if it is still valid, otherwise freshly loaded.
     * tokenAuthzVersion is the authz version stamped in the access token; a different version
     * means permissions changed after the token was issued, so the cache entry is ignored.
     *
     * @createdDate 2026-11-26
     * @updateDate 2026-11-26
     */
    public ProfileAuthzSnapshot resolve(CoreContext context, String tokenAuthzVersion) {
        if (context == null || context.getProfileId() == null) {
            throw new ForbiddenException("Profile context required");
        }
        UUID profileId = context.getProfileId();
        String key = ProfileAuthzCacheKeys.key(properties.getKeyPrefix(), profileId);
        if (properties.isEnabled()) {
            Optional<ProfileAuthzSnapshot> cached = read(key);
            if (cached.isPresent() && ProfileAuthzSnapshots.reusable(cached.get(), tokenAuthzVersion)) {
                return cached.get();
            }
        }
        EffectiveAuthorization fresh = source.load(context);
        Duration ttl = ttl();
        ProfileAuthzSnapshot snapshot = ProfileAuthzSnapshots.from(fresh, clock.instant().plus(ttl));
        write(key, snapshot, ttl);
        return snapshot;
    }

    /**
     * Stores an authorization the caller already has (for example, right after platform login),
     * so the first API call does not need another lookup. No-op when the cache is disabled.
     *
     * @createdDate 2026-11-26
     * @updateDate 2026-11-26
     */
    public void remember(EffectiveAuthorization authorization) {
        if (!properties.isEnabled() || authorization == null || authorization.getProfileId() == null) {
            return;
        }
        Duration ttl = ttl();
        Instant expiresAt = clock.instant().plus(ttl);
        write(
                ProfileAuthzCacheKeys.key(properties.getKeyPrefix(), authorization.getProfileId()),
                ProfileAuthzSnapshots.from(authorization, expiresAt),
                ttl);
    }

    private Optional<ProfileAuthzSnapshot> read(String key) {
        try {
            return store.get(key);
        } catch (RuntimeException ex) {
            log.warn("authz cache read failed for {}: {}", key, ex.toString());
            return Optional.empty();
        }
    }

    private void write(String key, ProfileAuthzSnapshot snapshot, Duration ttl) {
        if (!properties.isEnabled()) {
            return;
        }
        try {
            store.put(key, snapshot, ttl);
        } catch (RuntimeException ex) {
            log.warn("authz cache write failed for {}: {}", key, ex.toString());
        }
    }

    private Duration ttl() {
        Duration ttl = properties.getTtl();
        return ttl == null || ttl.isZero() || ttl.isNegative() ? Duration.ofHours(1) : ttl;
    }
}
