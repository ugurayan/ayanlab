package com.ayanlab.hrm.backend.domain.attire;

import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AttireTypeRepository extends JpaRepository<AttireTypeEntity, UUID> {}
