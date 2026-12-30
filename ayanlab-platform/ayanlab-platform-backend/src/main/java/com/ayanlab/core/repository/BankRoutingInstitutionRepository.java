package com.ayanlab.core.repository;

import com.ayanlab.core.entity.BankRoutingInstitution;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for routing-number reference data. Looks up an institution by routing number.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public interface BankRoutingInstitutionRepository extends JpaRepository<BankRoutingInstitution, UUID> {

    Optional<BankRoutingInstitution> findByRoutingNumber(String routingNumber);

    List<BankRoutingInstitution> findTop25ByRoutingNumberStartingWithAndIsActiveTrueOrderByRoutingNumberAsc(
        String routingPrefix
    );

    List<BankRoutingInstitution> findTop25ByInstitutionNameContainingIgnoreCaseAndIsActiveTrueOrderByInstitutionNameAsc(
        String namePart
    );
}