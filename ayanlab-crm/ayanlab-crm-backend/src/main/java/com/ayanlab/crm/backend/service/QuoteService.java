package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.CrmEnums.DiscountType;
import com.ayanlab.crm.backend.domain.CrmEnums.DocumentType;
import com.ayanlab.crm.backend.domain.CrmEnums.QuoteStatus;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.domain.Quote;
import com.ayanlab.crm.backend.dto.CrmDtos.DocumentDetail;
import com.ayanlab.crm.backend.dto.CrmDtos.QuoteRequest;
import com.ayanlab.crm.backend.repository.CompanyRepository;
import com.ayanlab.crm.backend.repository.ContactRepository;
import com.ayanlab.crm.backend.repository.OpportunityRepository;
import com.ayanlab.crm.backend.repository.QuoteRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Year;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

@Service
@RequiredArgsConstructor
public class QuoteService {

    private final QuoteRepository quotes;
    private final CompanyRepository companies;
    private final ContactRepository contacts;
    private final OpportunityRepository opportunities;
    private final DocumentLineStore lineStore;
    private final AccessService access;
    private final TagService tags;

    @Transactional(readOnly = true)
    public List<Quote> list(CrmScope s, String q, QuoteStatus status) {
        String needle = normalizeQuery(q);
        return quotes.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .filter(x -> access.canView(s, RecordType.QUOTE, x.getId(), x.getOwnerProfileId()))
                .filter(x -> status == null || x.getStatus() == status)
                .filter(x -> needle.isEmpty() || contains(x.getQuoteNumber(), needle) || contains(x.getSubject(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public DocumentDetail<Quote> get(CrmScope s, UUID id) {
        Quote q = load(s, id);
        access.requireView(s, RecordType.QUOTE, id, q.getOwnerProfileId());
        return new DocumentDetail<>(q, lineStore.load(DocumentType.QUOTE, id));
    }

    @Transactional(readOnly = true)
    public List<String> tagsOf(CrmScope s, UUID id) {
        return tags.tagsOf(s, RecordType.QUOTE, id);
    }

    @Transactional
    public DocumentDetail<Quote> create(CrmScope s, QuoteRequest r) {
        Quote q = new Quote();
        q.setOrgId(s.orgId());
        q.setOwnerProfileId(s.profileId());
        q.setCreatedBy(s.profileId());
        q.setUpdatedBy(s.profileId());
        q.setQuoteNumber(nextNumber(s));
        DocumentCalculator.Totals totals = apply(s, q, r);
        quotes.save(q);
        lineStore.replace(s, DocumentType.QUOTE, q.getId(), r.lines(), totals);
        tags.replace(s, RecordType.QUOTE, q.getId(), r.tags());
        return new DocumentDetail<>(q, lineStore.load(DocumentType.QUOTE, q.getId()));
    }

    @Transactional
    public DocumentDetail<Quote> update(CrmScope s, UUID id, QuoteRequest r) {
        Quote q = load(s, id);
        access.requireEdit(s, RecordType.QUOTE, id, q.getOwnerProfileId());
        DocumentCalculator.Totals totals = apply(s, q, r);
        q.setUpdatedBy(s.profileId());
        quotes.save(q);
        lineStore.replace(s, DocumentType.QUOTE, id, r.lines(), totals);
        tags.replace(s, RecordType.QUOTE, id, r.tags());
        return new DocumentDetail<>(q, lineStore.load(DocumentType.QUOTE, id));
    }

    @Transactional
    public Quote setStatus(CrmScope s, UUID id, String status) {
        Quote q = load(s, id);
        access.requireEdit(s, RecordType.QUOTE, id, q.getOwnerProfileId());
        try {
            q.setStatus(QuoteStatus.valueOf(required(status, "Status").toUpperCase()));
        } catch (IllegalArgumentException e) {
            throw new com.ayanlab.core.exception.BadRequestException("Unknown quote status: " + status);
        }
        q.setUpdatedBy(s.profileId());
        return quotes.save(q);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        Quote q = load(s, id);
        access.requireEdit(s, RecordType.QUOTE, id, q.getOwnerProfileId());
        lineStore.replace(s, DocumentType.QUOTE, id, List.of(), DocumentCalculator.compute(List.of(), false, DiscountType.AMOUNT, null));
        quotes.delete(q);
        access.clear(s, RecordType.QUOTE, id);
        tags.clear(s, RecordType.QUOTE, id);
    }

    Quote load(CrmScope s, UUID id) {
        return quotes.findById(id).filter(q -> q.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Quote", "id", id));
    }

    private String nextNumber(CrmScope s) {
        long seq = quotes.countByOrgId(s.orgId()) + 1;
        return "Q-" + Year.now().getValue() + "-" + String.format("%04d", seq);
    }

    private DocumentCalculator.Totals apply(CrmScope s, Quote q, QuoteRequest r) {
        if (r.companyId() != null) {
            companies.findById(r.companyId()).filter(c -> c.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Company", "id", r.companyId()));
        }
        if (r.contactId() != null) {
            contacts.findById(r.contactId()).filter(c -> c.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Contact", "id", r.contactId()));
        }
        if (r.opportunityId() != null) {
            opportunities.findById(r.opportunityId()).filter(o -> o.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Opportunity", "id", r.opportunityId()));
        }
        q.setSubject(trimOrNull(r.subject()));
        q.setCompanyId(r.companyId());
        q.setContactId(r.contactId());
        q.setOpportunityId(r.opportunityId());
        q.setStatus(r.status() != null ? r.status() : QuoteStatus.DRAFT);
        q.setPricesIncludeTax(Boolean.TRUE.equals(r.pricesIncludeTax()));
        q.setDiscountType(r.discountType() != null ? r.discountType() : DiscountType.PERCENT);
        q.setDiscountValue(nz(r.discountValue(), java.math.BigDecimal.ZERO));
        q.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase() : "USD");
        q.setValidUntil(r.validUntil());
        DocumentCalculator.Totals totals = DocumentCalculator.compute(
                r.lines(), q.getPricesIncludeTax(), q.getDiscountType(), q.getDiscountValue());
        q.setSubtotal(totals.subtotal());
        q.setDiscountAmount(totals.discount());
        q.setTaxTotal(totals.tax());
        q.setTotal(totals.total());
        return totals;
    }
}
