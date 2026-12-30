package com.ayanlab.core.util;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.mapping.BaseMapper;
import com.ayanlab.core.entity.BaseEntity;
import com.ayanlab.core.exception.CoreException;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

/**
 * Shared rules for changing entities: require that a record exists, soft-delete (mark inactive),
 * hard-delete, and activate or deactivate.
 *
 * Why: every service applies the same audit stamps and the same not-found message.
 * How: each change goes through BaseMapper, which records who changed the entity and when, and then
 * the repository saves it. Soft delete keeps the row and only sets isActive to false.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public final class EntityLifecycle {

    private EntityLifecycle() {}

    public static <T extends BaseEntity> T require(T entity, String label) {
        if (entity == null) {
            throw new CoreException("NOT_FOUND", label + " not found");
        }
        return entity;
    }

    public static <T extends BaseEntity> T softDelete(T entity, CoreContext context, JpaRepository<T, UUID> repo) {
        T marked = BaseMapper.map(entity, context.getUserId(), ActionEnum.DELETE);
        marked.setIsActive(false);
        return repo.save(marked);
    }

    public static <T extends BaseEntity> void hardDelete(T entity, JpaRepository<T, UUID> repo) {
        repo.delete(require(entity, "Record"));
    }

    public static <T extends BaseEntity> T setActive(
            T entity, boolean active, CoreContext context, JpaRepository<T, UUID> repo) {
        T current = require(entity, "Record");
        current.setIsActive(active);
        current = BaseMapper.map(current, context.getUserId(), ActionEnum.UPDATE);
        current.setIsActive(active);
        return repo.save(current);
    }
}
