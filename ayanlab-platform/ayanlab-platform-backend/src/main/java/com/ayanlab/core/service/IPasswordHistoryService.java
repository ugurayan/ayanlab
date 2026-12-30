package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.entity.PasswordHistory;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for PasswordHistory operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public interface IPasswordHistoryService {

    void record(UUID userId, String passwordHash, CoreContext context);

    List<PasswordHistory> findByUserId(UUID userId, CoreContext context);
}