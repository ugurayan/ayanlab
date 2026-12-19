package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.TaxRate;
import java.time.LocalDate;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface TaxRateRepository extends JpaRepository<TaxRate, Long> {

    /** Verilen tarihte geçerli, en güncel oran(lar). */
    @Query("""
            select r from TaxRate r
            where r.jurisdiction.stateCode = :state
              and r.jurisdiction.localityCode = :locality
              and r.effectiveFrom <= :date
              and (r.effectiveTo is null or r.effectiveTo >= :date)
            order by r.effectiveFrom desc
            """)
    List<TaxRate> findActive(@Param("state") String state,
                             @Param("locality") String locality,
                             @Param("date") LocalDate date);
}
