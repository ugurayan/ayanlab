package com.ayanlab.hrm.backend.domain.skill;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MarketplaceSkillRepository extends JpaRepository<MarketplaceSkill, UUID> {
    List<MarketplaceSkill> findByCategoryId(UUID categoryId);
}
