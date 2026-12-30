package com.ayanlab.core.repository;

import com.ayanlab.core.entity.TwilioSmsLog;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.UUID;

/**
 * Database access for the SMS log. Checks whether the same message was already logged for a number.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public interface TwilioSmsLogRepository extends JpaRepository<TwilioSmsLog, UUID> {
    boolean existsByToNumberAndMessage(String toNumber, String message);
}

