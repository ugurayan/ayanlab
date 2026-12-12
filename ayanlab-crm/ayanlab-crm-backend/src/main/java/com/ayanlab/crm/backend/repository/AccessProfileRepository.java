package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.AccessProfile;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AccessProfileRepository extends JpaRepository<AccessProfile, UUID> {
    List<AccessProfile> findByOrgIdOrderByNameAsc(UUID orgId);
    Optional<AccessProfile> findByIdAndOrgId(UUID id, UUID orgId);
}
