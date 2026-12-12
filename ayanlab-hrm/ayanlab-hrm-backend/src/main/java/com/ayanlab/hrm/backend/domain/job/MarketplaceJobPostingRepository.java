package com.ayanlab.hrm.backend.domain.job;

import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface MarketplaceJobPostingRepository extends JpaRepository<MarketplaceJobPosting, UUID> {

    @Query(
            """
            SELECT j FROM MarketplaceJobPosting j
            WHERE j.status = 'open'
              AND (:interviewsOnly = false OR j.interview = true)
              AND (:easyOnly = false OR j.easyApply = true)
            ORDER BY j.postedAt DESC
            """)
    List<MarketplaceJobPosting> findOpen(
            @Param("interviewsOnly") boolean interviewsOnly, @Param("easyOnly") boolean easyOnly);
}
