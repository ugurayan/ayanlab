package com.ayanlab.core.authz.cache;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.EffectiveAuthorization;
import com.ayanlab.core.service.IAuthorizationResolverService;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

/**
 * A source of profile authorization that works inside this process, with no separate service.
 * It is used when ayanlabs.authz-cache.source is set to "local" (see the @ConditionalOnProperty annotation).
 * What: load(context) returns the EffectiveAuthorization for the profile in the context.
 * Why: the cache layer needs one interface, whether the data comes from this process or from another service.
 * How: when a profile id is in the context it resolves that profile; otherwise it resolves the current profile
 * from the request context. The real work is in AuthorizationResolverService.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(prefix = "ayanlabs.authz-cache", name = "source", havingValue = "local")
public class LocalProfileAuthzSource implements ProfileAuthzSource {

    private final IAuthorizationResolverService authorizationResolverService;

    @Override
    public EffectiveAuthorization load(CoreContext context) {
        if (context.getProfileId() != null) {
            return authorizationResolverService.resolveForProfile(context.getProfileId(), context);
        }
        return authorizationResolverService.resolveForCurrentProfile(context);
    }
}
