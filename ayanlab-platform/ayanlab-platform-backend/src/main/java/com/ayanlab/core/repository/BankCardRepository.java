package com.ayanlab.core.repository;

import com.ayanlab.core.entity.BankCard;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for payment cards. Lists the active cards of a profile (optionally within one app), newest first.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface BankCardRepository extends JpaRepository<BankCard, UUID> {
    List<BankCard> findByProfileIdAndIsActiveTrueOrderByCreatedAtDesc(UUID profileId);

    List<BankCard> findByProfileIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(UUID profileId, UUID appId);
}