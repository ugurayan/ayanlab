package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Lead;
import com.ayanlab.crm.backend.domain.Opportunity;
import com.ayanlab.crm.backend.dto.CrmDtos.LeadRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.OpportunityRequest;
import com.ayanlab.crm.backend.repository.LeadRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Sales leads (Teamgram "Müşteri adayları"): qualify, disqualify, convert to an opportunity. */
@Service
@RequiredArgsConstructor
public class LeadService {

    static final Set<String> STATUSES = Set.of("NEW", "CONTACTED", "QUALIFYING", "QUALIFIED", "UNKNOWN", "DUPLICATE", "CONVERTED", "DISQUALIFIED");
    static final Set<String> RATINGS = Set.of("HOT", "WARM", "COLD");

    private final LeadRepository leads;
    private final OpportunityService opportunities;

    @Transactional(readOnly = true)
    public List<Lead> list(CrmScope s, String q, String status) {
        String needle = normalizeQuery(q);
        return leads.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(l -> status == null || status.isBlank() || status.equalsIgnoreCase(l.getStatus()))
                .filter(l -> needle.isEmpty() || contains(l.getName(), needle) || contains(l.getCompanyName(), needle)
                        || contains(l.getContactName(), needle) || contains(l.getEmail(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Lead get(CrmScope s, UUID id) {
        return load(s, id);
    }

    @Transactional
    public Lead create(CrmScope s, LeadRequest r) {
        Lead l = new Lead();
        l.setOrgId(s.orgId());
        l.setOwnerProfileId(s.profileId());
        l.setCreatedBy(s.profileId());
        l.setUpdatedBy(s.profileId());
        apply(l, r);
        return leads.save(l);
    }

    @Transactional
    public Lead update(CrmScope s, UUID id, LeadRequest r) {
        Lead l = load(s, id);
        apply(l, r);
        l.setUpdatedBy(s.profileId());
        return leads.save(l);
    }

    @Transactional
    public Lead setStatus(CrmScope s, UUID id, String status, String lossReason) {
        Lead l = load(s, id);
        String next = normalizeStatus(status);
        if (next.equals("CONVERTED")) throw new BadRequestException("Use convert to create an opportunity");
        if (next.equals("DISQUALIFIED") && trimOrNull(lossReason) == null) {
            throw new BadRequestException("A loss reason is required to disqualify a lead");
        }
        l.setStatus(next);
        l.setLossReason(next.equals("DISQUALIFIED") ? trimOrNull(lossReason) : null);
        l.setUpdatedBy(s.profileId());
        return leads.save(l);
    }

    /** Creates an opportunity from the lead and marks the lead CONVERTED. */
    @Transactional
    public Opportunity convert(CrmScope s, UUID id) {
        Lead l = load(s, id);
        if ("CONVERTED".equals(l.getStatus())) throw new BadRequestException("Lead is already converted");
        if ("DISQUALIFIED".equals(l.getStatus())) throw new BadRequestException("A disqualified lead cannot be converted");
        Opportunity o = opportunities.create(s, new OpportunityRequest(
                l.getName(), l.getCompanyId(), null,
                nz(l.getEstimatedValue(), BigDecimal.ZERO), (l.getCurrency() != null ? l.getCurrency() : "USD"),
                "Lead", null, l.getDescription(), List.of(), null));
        l.setStatus("CONVERTED");
        l.setConvertedOpportunityId(o.getId());
        l.setUpdatedBy(s.profileId());
        leads.save(l);
        return o;
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        leads.delete(load(s, id));
    }

    Lead load(CrmScope s, UUID id) {
        return leads.findById(id).filter(l -> l.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Lead", "id", id));
    }

    private void apply(Lead l, LeadRequest r) {
        l.setName(required(r.name(), "Lead name"));
        l.setCompanyName(trimOrNull(r.companyName()));
        l.setContactName(trimOrNull(r.contactName()));
        l.setEmail(trimOrNull(r.email()));
        l.setPhone(trimOrNull(r.phone()));
        l.setSource(trimOrNull(r.source()));
        l.setStatus(r.status() == null ? (l.getStatus() == null ? "NEW" : l.getStatus()) : normalizeStatus(r.status()));
        if (trimOrNull(r.rating()) != null) {
            String rating = r.rating().trim().toUpperCase();
            if (!RATINGS.contains(rating)) throw new BadRequestException("Unknown rating: " + rating);
            l.setRating(rating);
        } else {
            l.setRating(null);
        }
        l.setIndustry(trimOrNull(r.industry()));
        l.setRegion(trimOrNull(r.region()));
        l.setEstimatedValue(nz(r.estimatedValue(), BigDecimal.ZERO));
        l.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase() : "USD");
        l.setCompanyId(r.companyId());
        l.setDescription(trimOrNull(r.description()));
    }

    private static String normalizeStatus(String status) {
        String v = required(status, "Lead status").toUpperCase();
        if (!STATUSES.contains(v)) throw new BadRequestException("Unknown lead status: " + v);
        return v;
    }
}
