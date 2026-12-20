package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.CrmEnums.OpportunityStatus;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.domain.Opportunity;
import com.ayanlab.crm.backend.dto.CrmDtos.OpportunityRequest;
import com.ayanlab.crm.backend.repository.CompanyRepository;
import com.ayanlab.crm.backend.repository.ContactRepository;
import com.ayanlab.crm.backend.repository.OpportunityRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

@Service
@RequiredArgsConstructor
public class OpportunityService {

    /** Pipeline stages. Probability and status follow the stage automatically. */
    public record Stage(String name, int probability, OpportunityStatus status) {}

    public static final List<Stage> STAGES = List.of(
            new Stage("Lead", 10, OpportunityStatus.OPEN),
            new Stage("Qualified", 25, OpportunityStatus.OPEN),
            new Stage("Proposal", 50, OpportunityStatus.OPEN),
            new Stage("Negotiation", 75, OpportunityStatus.OPEN),
            new Stage("Closed Won", 100, OpportunityStatus.WON),
            new Stage("Closed Lost", 0, OpportunityStatus.LOST));

    private final OpportunityRepository opportunities;
    private final CompanyRepository companies;
    private final ContactRepository contacts;
    private final AccessService access;
    private final TagService tags;

    public List<Stage> stages() {
        return STAGES;
    }

    @Transactional(readOnly = true)
    public List<Opportunity> list(CrmScope s, String q, String stage) {
        String needle = normalizeQuery(q);
        return opportunities.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(o -> access.canView(s, RecordType.OPPORTUNITY, o.getId(), o.getOwnerProfileId()))
                .filter(o -> stage == null || stage.isBlank() || stage.equalsIgnoreCase(o.getStage()))
                .filter(o -> needle.isEmpty() || contains(o.getName(), needle) || contains(o.getStage(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Opportunity get(CrmScope s, UUID id) {
        Opportunity o = load(s, id);
        access.requireView(s, RecordType.OPPORTUNITY, id, o.getOwnerProfileId());
        return o;
    }

    @Transactional(readOnly = true)
    public List<String> tagsOf(CrmScope s, UUID id) {
        return tags.tagsOf(s, RecordType.OPPORTUNITY, id);
    }

    @Transactional
    public Opportunity create(CrmScope s, OpportunityRequest r) {
        Opportunity o = new Opportunity();
        o.setOrgId(s.orgId());
        o.setOwnerProfileId(s.profileId());
        o.setCreatedBy(s.profileId());
        o.setUpdatedBy(s.profileId());
        apply(s, o, r);
        opportunities.save(o);
        tags.replace(s, RecordType.OPPORTUNITY, o.getId(), r.tags());
        return o;
    }

    @Transactional
    public Opportunity update(CrmScope s, UUID id, OpportunityRequest r) {
        Opportunity o = load(s, id);
        access.requireEdit(s, RecordType.OPPORTUNITY, id, o.getOwnerProfileId());
        apply(s, o, r);
        o.setUpdatedBy(s.profileId());
        opportunities.save(o);
        tags.replace(s, RecordType.OPPORTUNITY, id, r.tags());
        return o;
    }

    /** Kanban move: changes stage, probability and status together. */
    @Transactional
    public Opportunity moveStage(CrmScope s, UUID id, String stageName) {
        Opportunity o = load(s, id);
        access.requireEdit(s, RecordType.OPPORTUNITY, id, o.getOwnerProfileId());
        applyStage(o, stageName);
        o.setUpdatedBy(s.profileId());
        return opportunities.save(o);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        Opportunity o = load(s, id);
        access.requireEdit(s, RecordType.OPPORTUNITY, id, o.getOwnerProfileId());
        opportunities.delete(o);
        access.clear(s, RecordType.OPPORTUNITY, id);
        tags.clear(s, RecordType.OPPORTUNITY, id);
    }

    Opportunity load(CrmScope s, UUID id) {
        return opportunities.findById(id).filter(o -> o.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Opportunity", "id", id));
    }

    static Stage stageOf(String name) {
        return STAGES.stream().filter(st -> st.name().equalsIgnoreCase(name)).findFirst()
                .orElseThrow(() -> new BadRequestException("Unknown pipeline stage: " + name));
    }

    private void applyStage(Opportunity o, String stageName) {
        Stage stage = stageOf(stageName);
        o.setStage(stage.name());
        o.setProbability(stage.probability());
        o.setStatus(stage.status());
    }

    private void apply(CrmScope s, Opportunity o, OpportunityRequest r) {
        if (r.companyId() != null) {
            companies.findById(r.companyId()).filter(c -> c.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Company", "id", r.companyId()));
        }
        if (r.contactId() != null) {
            contacts.findById(r.contactId()).filter(c -> c.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Contact", "id", r.contactId()));
        }
        o.setName(required(r.name(), "Opportunity name"));
        o.setCompanyId(r.companyId());
        o.setContactId(r.contactId());
        o.setExpectedAmount(r.expectedAmount() != null ? r.expectedAmount() : BigDecimal.ZERO);
        o.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase() : "USD");
        o.setExpectedCloseDate(r.expectedCloseDate());
        o.setDetails(trimOrNull(r.details()));
        o.setStartDate(r.startDate());
        applyStage(o, r.stage() != null && !r.stage().isBlank() ? r.stage() : "Lead");
    }

    /** Teamgram status change: open, on hold, won, lost, abandoned or cancelled. Won/lost move the stage too. */
    @Transactional
    public Opportunity changeStatus(CrmScope s, UUID id, String raw) {
        Opportunity o = opportunities.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Opportunity", "id", id));
        access.requireEdit(s, RecordType.OPPORTUNITY, id, o.getOwnerProfileId());
        OpportunityStatus status;
        try {
            status = OpportunityStatus.valueOf(required(raw, "Status").trim().toUpperCase(java.util.Locale.ROOT));
        } catch (IllegalArgumentException e) {
            throw new com.ayanlab.core.exception.BadRequestException("Unknown opportunity status: " + raw);
        }
        o.setStatus(status);
        switch (status) {
            case WON -> { o.setStage("Closed Won"); o.setProbability(100); }
            case LOST -> { o.setStage("Closed Lost"); o.setProbability(0); }
            case OPEN -> {
                if (o.getStage() == null || o.getStage().startsWith("Closed")) {
                    o.setStage("Negotiation");
                    o.setProbability(75);
                }
            }
            default -> { }
        }
        o.setUpdatedBy(s.profileId());
        return opportunities.save(o);
    }
}
