package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.Business;
import com.ayanlab.accounting.repository.BusinessRepository;
import java.util.Set;
import java.util.stream.Collectors;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class BusinessService {

    static final long SINGLETON_ID = 1L;

    private final BusinessRepository repo;

    public BusinessService(BusinessRepository repo) {
        this.repo = repo;
    }

    @Transactional(readOnly = true)
    public Business get() {
        return repo.findById(SINGLETON_ID).orElseThrow(() -> ApiException.notFound("İşletme"));
    }

    @Transactional
    public Business upsert(String name, String stateCode, String timezone, Set<String> nexusStates) {
        Business b = repo.findById(SINGLETON_ID).orElseGet(() -> {
            Business nb = new Business();
            nb.setId(SINGLETON_ID);
            return nb;
        });
        b.setName(name);
        b.setStateCode(normalizeState(stateCode));
        if (timezone != null && !timezone.isBlank()) {
            b.setTimezone(timezone);
        }
        b.getNexusStates().clear();
        b.getNexusStates().addAll(nexusStates.stream()
                .map(BusinessService::normalizeState)
                .collect(Collectors.toSet()));
        return repo.save(b);
    }

    static String normalizeState(String s) {
        if (s == null || s.length() != 2) {
            throw ApiException.badRequest("Eyalet kodu 2 harfli olmalı (ör. CA): " + s);
        }
        return s.toUpperCase();
    }
}
