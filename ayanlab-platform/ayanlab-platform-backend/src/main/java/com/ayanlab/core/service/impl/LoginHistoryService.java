package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.LoginHistory;
import com.ayanlab.core.repository.LoginHistoryRepository;
import com.ayanlab.core.service.ILoginHistoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for sign-in history.
 * Business logic for sign-in history: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class LoginHistoryService implements ILoginHistoryService {

    private final LoginHistoryRepository loginHistoryRepository;

    @Override
    @Transactional
    public void record(UUID userId, UUID appId, UUID profileId, boolean success, String failureReason, CoreContext context) {
        LoginHistory row = LoginHistory.builder()
                .userId(userId)
                .appId(appId)
                .profileId(profileId)
                .ipAddress(context != null ? context.getClientIp() : null)
                .success(success)
                .failureReason(failureReason)
                .loginAt(Instant.now())
                .build();
        map(row, userId, ActionEnum.CREATE);
        loginHistoryRepository.save(row);
    }

    @Override
    public List<LoginHistory> findByUserId(UUID userId, CoreContext context) {
        return loginHistoryRepository.findByUserIdOrderByLoginAtDesc(userId);
    }
}