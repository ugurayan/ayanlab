package com.ayanlab.hrm.backend.domain.shift;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class ShiftListCache {

    private final CachePort cache;
    private final HrmInfraProperties props;

    public void invalidateAll() {
        cache.invalidateByPrefix(props.getShiftListCachePrefix());
    }
}
