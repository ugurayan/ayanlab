package com.ayanlab.core.authz.cache;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.EffectiveAuthorization;

/**
 * Where fresh authorization data comes from when the cache misses.
 * Implementations: RemoteProfileAuthzSource (calls the platform) or a local resolver.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public interface ProfileAuthzSource {

    EffectiveAuthorization load(CoreContext context);
}
