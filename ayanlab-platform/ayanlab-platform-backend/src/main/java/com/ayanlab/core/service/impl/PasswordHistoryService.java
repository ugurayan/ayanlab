package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.PasswordHistory;
import com.ayanlab.core.repository.PasswordHistoryRepository;
import com.ayanlab.core.service.IPasswordHistoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for previous password hashes.
 * Business logic for previous password hashes: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class PasswordHistoryService implements IPasswordHistoryService {

    private final PasswordHistoryRepository passwordHistoryRepository;

    @Override
    @Transactional
    public void record(UUID userId, String passwordHash, CoreContext context) {
        PasswordHistory row = PasswordHistory.builder()
                .userId(userId)
                .passwordHash(passwordHash)
                .changedAt(Instant.now())
                .build();
        map(row, context != null ? context.getUserId() : userId, ActionEnum.CREATE);
        passwordHistoryRepository.save(row);
    }

    @Override
    public List<PasswordHistory> findByUserId(UUID userId, CoreContext context) {
        return passwordHistoryRepository.findByUserIdOrderByChangedAtDesc(userId);
    }
}