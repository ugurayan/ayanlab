package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.TaxJurisdiction;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TaxJurisdictionRepository extends JpaRepository<TaxJurisdiction, Long> {
    Optional<TaxJurisdiction> findByStateCodeAndLocalityCode(String stateCode, String localityCode);
    List<TaxJurisdiction> findAllByOrderByStateCodeAscLocalityCodeAsc();
}
