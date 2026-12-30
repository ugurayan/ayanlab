package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;

import java.util.UUID;

/**
 * Contract (interface) for Base operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public interface IBaseService<T> {
    T create(T item, CoreContext context);

    T update(T item, CoreContext context);

    void delete(T item, CoreContext context);

    /** Soft delete: {@code isActive=false}. */
    void deleteById(UUID id, CoreContext context);

    /** Permanent row removal. */
    void hardDeleteById(UUID id, CoreContext context);

    T setActive(UUID id, boolean active, CoreContext context);

    T findById(UUID id, CoreContext context);
}
