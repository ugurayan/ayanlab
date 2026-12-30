package com.ayanlab.core.service.impl;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ActionEnum;
import com.ayanlab.core.entity.IpLog;
import com.ayanlab.core.repository.IpLogRepository;
import com.ayanlab.core.service.IIpLogService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.core.mapping.BaseMapper.map;

/**
 * Service for the IP log.
 * Business logic for the IP log: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class IpLogService implements IIpLogService {

    private final IpLogRepository ipLogRepository;

    /**
     * Writes one IP log row. Does nothing when there is no client IP.
     *
     * @createdDate 2026-11-16
     * @updateDate 2026-11-25
     */
    @Override
    @Transactional
    public void record(String action, boolean success, CoreContext context) {
        String ip = context != null ? context.getClientIp() : null;
        if (ip == null || ip.isBlank()) return;
        IpLog row = IpLog.builder()
                .ipAddress(ip)
                .userId(context.getUserId())
                .appId(context.getAppId())
                .action(action)
                .success(success)
                .loggedAt(Instant.now())
                .build();
        map(row, context.getUserId(), ActionEnum.CREATE);
        ipLogRepository.save(row);
    }

    @Override
    public List<IpLog> findByUserId(UUID userId, CoreContext context) {
        return ipLogRepository.findByUserIdOrderByLoggedAtDesc(userId);
    }

    @Override
    public List<IpLog> findByIpAddress(String ipAddress, CoreContext context) {
        return ipLogRepository.findByIpAddressOrderByLoggedAtDesc(ipAddress);
    }
}