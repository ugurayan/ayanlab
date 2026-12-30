package com.ayanlab.core.repository;

import com.ayanlab.core.entity.BankAccount;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for bank accounts. Lists the active accounts of a profile (optionally within one app),
 * newest first.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface BankAccountRepository extends JpaRepository<BankAccount, UUID> {
    List<BankAccount> findByProfileIdAndIsActiveTrueOrderByCreatedAtDesc(UUID profileId);

    List<BankAccount> findByProfileIdAndAppIdAndIsActiveTrueOrderByCreatedAtDesc(UUID profileId, UUID appId);
}