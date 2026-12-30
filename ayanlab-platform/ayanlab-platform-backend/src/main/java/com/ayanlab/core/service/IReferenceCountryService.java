package com.ayanlab.core.service;

import com.ayanlab.core.entity.ReferenceCountry;

import java.util.List;

/**
 * Contract (interface) for ReferenceCountry operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public interface IReferenceCountryService {

    List<ReferenceCountry> listAll();

    ReferenceCountry findByAlpha2(String alpha2);

    List<ReferenceCountry> search(String query);

    List<ReferenceCountry> listByRegion(String region);
}