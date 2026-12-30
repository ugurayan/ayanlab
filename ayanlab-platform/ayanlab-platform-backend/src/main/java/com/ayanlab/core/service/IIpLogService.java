package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.entity.IpLog;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for IpLog operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public interface IIpLogService {

    void record(String action, boolean success, CoreContext context);

    List<IpLog> findByUserId(UUID userId, CoreContext context);

    List<IpLog> findByIpAddress(String ipAddress, CoreContext context);
}