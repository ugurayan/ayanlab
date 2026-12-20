package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Contract;
import com.ayanlab.crm.backend.dto.CrmDtos.ContractRequest;
import com.ayanlab.crm.backend.repository.ContractRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Contracts (Teamgram "Sözleşmeler"): draft, active, expired, terminated. */
@Service
@RequiredArgsConstructor
public class ContractService {

    static final Set<String> STATUSES = Set.of("DRAFT", "PREPARING", "WAITING_FOR_SIGNATURE", "SIGNED", "ACTIVE", "EXECUTED", "EXPIRED", "TERMINATED");

    private final ContractRepository contracts;

    @Transactional(readOnly = true)
    public List<Contract> list(CrmScope s, String status, String q) {
        String needle = normalizeQuery(q);
        return contracts.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(c -> status == null || status.isBlank() || status.equalsIgnoreCase(c.getStatus()))
                .filter(c -> needle.isEmpty() || contains(c.getTitle(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Contract get(CrmScope s, UUID id) {
        return load(s, id);
    }

    @Transactional
    public Contract create(CrmScope s, ContractRequest r) {
        Contract c = new Contract();
        c.setOrgId(s.orgId());
        c.setOwnerProfileId(s.profileId());
        c.setCreatedBy(s.profileId());
        c.setUpdatedBy(s.profileId());
        apply(c, r);
        return contracts.save(c);
    }

    @Transactional
    public Contract update(CrmScope s, UUID id, ContractRequest r) {
        Contract c = load(s, id);
        apply(c, r);
        c.setUpdatedBy(s.profileId());
        return contracts.save(c);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        contracts.delete(load(s, id));
    }

    Contract load(CrmScope s, UUID id) {
        return contracts.findById(id).filter(c -> c.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Contract", "id", id));
    }

    private void apply(Contract c, ContractRequest r) {
        c.setTitle(required(r.title(), "Contract title"));
        String status = r.status() == null ? (c.getStatus() == null ? "DRAFT" : c.getStatus()) : r.status().toUpperCase();
        if (!STATUSES.contains(status)) throw new BadRequestException("Unknown contract status: " + status);
        c.setStatus(status);
        c.setCompanyId(r.companyId());
        c.setContactId(r.contactId());
        c.setStartDate(r.startDate());
        c.setEndDate(r.endDate());
        if (r.startDate() != null && r.endDate() != null && r.endDate().isBefore(r.startDate())) {
            throw new BadRequestException("End date must be after the start date");
        }
        c.setValue(nz(r.value(), BigDecimal.ZERO));
        c.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase() : "USD");
        c.setNotes(trimOrNull(r.notes()));
    }
}
