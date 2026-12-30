package com.ayanlab.core.mapping;

import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.BaseEntity;
import com.ayanlab.core.util.IdGenerator;

import java.time.Instant;
import java.util.UUID;

/**
 * Applies the audit fields to an entity for a given action.
 *
 * CREATE: assigns an id if missing, marks the entity as new, sets the created stamp and author, and sets
 * isActive = true. DELETE: sets isActive = false. Every action also sets the updated stamp and author.
 * Used by EntityLifecycle and the services.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public class BaseMapper {

    public static  <X extends BaseEntity> X map(X input, UUID authorId, ActionEnum action ){

        if (ActionEnum.CREATE.equals(action)) {
            IdGenerator.assignIfAbsent(input);
            input.markNew();
            input.setCreatedAt( Instant.now());
            input.setCreatedBy( authorId );
            input.setIsActive(true);
        }

        if(ActionEnum.DELETE.equals(action)) {
            input.setIsActive(false);
        }
        input.setUpdatedAt(Instant.now());
        input.setUpdatedBy(authorId);
        return input;
    }

}
