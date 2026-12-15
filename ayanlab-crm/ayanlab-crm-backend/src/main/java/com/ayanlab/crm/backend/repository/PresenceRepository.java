package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.Presence;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Repository
public interface PresenceRepository extends JpaRepository<Presence, UUID> {
    List<Presence> findByOrgIdAndLastSeenAtAfter(UUID orgId, Instant since);

    List<Presence> findByOrgId(UUID orgId);
}
