package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.PersonalNote;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface PersonalNoteRepository extends JpaRepository<PersonalNote, UUID> {
    List<PersonalNote> findByOrgIdAndOwnerProfileId(UUID orgId, UUID ownerProfileId);
}
