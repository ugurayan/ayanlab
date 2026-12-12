package com.ayanlab.hrm.backend.domain.referral;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ReferralRepository extends JpaRepository<ReferralEntity, UUID> {

    List<ReferralEntity> findByReferrerId(UUID referrerId);

    Optional<ReferralEntity> findByCode(String code);
}
