package com.ayanlab.core.util;

import com.ayanlab.core.entity.BaseEntity;

import java.util.UUID;

/**
 * Creates the ids of new entities. Ids are random UUIDs (UUID.randomUUID).
 *
 * Why: keeping the id source in one place means it can change (for example to time-ordered UUIDs)
 * without touching the entities. assignIfAbsent() is called before the first save so that every new
 * entity has an id.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public final class IdGenerator {

    private IdGenerator() {}

    public static UUID newId() {
        return UUID.randomUUID();
    }

    /** Sets {@link BaseEntity#setId} when null, typically right before the first persist. */
    public static void assignIfAbsent(BaseEntity entity) {
        if (entity != null && entity.getId() == null) {
            entity.setId(newId());
            entity.markNew();
        }
    }
}
