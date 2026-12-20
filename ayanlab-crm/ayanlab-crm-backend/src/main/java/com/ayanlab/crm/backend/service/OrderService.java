package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.domain.Quote;
import com.ayanlab.crm.backend.domain.SalesOrder;
import com.ayanlab.crm.backend.dto.CrmDtos.DocumentDetail;
import com.ayanlab.crm.backend.dto.CrmDtos.OrderRequest;
import com.ayanlab.crm.backend.repository.CompanyRepository;
import com.ayanlab.crm.backend.repository.QuoteRepository;
import com.ayanlab.crm.backend.repository.SalesOrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.Year;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Customer orders (sales) and supplier orders (purchasing). A quote in ACCEPTED state converts to a customer order. */
@Service
@RequiredArgsConstructor
public class OrderService {

    private final SalesOrderRepository orders;
    private final QuoteRepository quotes;
    private final CompanyRepository companies;
    private final DocumentLineStore lineStore;
    private final AccessService access;
    private final TagService tags;

    @Transactional(readOnly = true)
    public List<SalesOrder> list(CrmScope s, OrderDirection direction, String q) {
        OrderDirection dir = direction == null ? OrderDirection.CUSTOMER : direction;
        String needle = normalizeQuery(q);
        return orders.findByOrgIdAndDirectionOrderByOrderDateDescCreatedAtDesc(s.orgId(), dir).stream()
                .filter(o -> access.canView(s, RecordType.ORDER, o.getId(), o.getOwnerProfileId()))
                .filter(o -> needle.isEmpty() || contains(o.getOrderNumber(), needle) || contains(o.getNotes(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public DocumentDetail<SalesOrder> get(CrmScope s, UUID id) {
        SalesOrder o = load(s, id);
        access.requireView(s, RecordType.ORDER, id, o.getOwnerProfileId());
        return new DocumentDetail<>(o, lineStore.load(DocumentType.ORDER, id));
    }

    @Transactional
    public DocumentDetail<SalesOrder> create(CrmScope s, OrderRequest r) {
        SalesOrder o = new SalesOrder();
        o.setOrgId(s.orgId());
        o.setOwnerProfileId(s.profileId());
        o.setCreatedBy(s.profileId());
        o.setUpdatedBy(s.profileId());
        o.setOrderNumber(nextNumber(s, r.direction()));
        DocumentCalculator.Totals totals = apply(s, o, r);
        orders.save(o);
        lineStore.replace(s, DocumentType.ORDER, o.getId(), r.lines(), totals);
        tags.replace(s, RecordType.ORDER, o.getId(), r.tags());
        return new DocumentDetail<>(o, lineStore.load(DocumentType.ORDER, o.getId()));
    }

    @Transactional
    public DocumentDetail<SalesOrder> update(CrmScope s, UUID id, OrderRequest r) {
        SalesOrder o = load(s, id);
        access.requireEdit(s, RecordType.ORDER, id, o.getOwnerProfileId());
        DocumentCalculator.Totals totals = apply(s, o, r);
        o.setUpdatedBy(s.profileId());
        orders.save(o);
        lineStore.replace(s, DocumentType.ORDER, id, r.lines(), totals);
        return new DocumentDetail<>(o, lineStore.load(DocumentType.ORDER, id));
    }

    @Transactional
    public SalesOrder setStatus(CrmScope s, UUID id, String status) {
        SalesOrder o = load(s, id);
        access.requireEdit(s, RecordType.ORDER, id, o.getOwnerProfileId());
        try {
            o.setStatus(OrderStatus.valueOf(required(status, "Status").toUpperCase()));
        } catch (IllegalArgumentException e) {
            throw new BadRequestException("Unknown order status: " + status);
        }
        o.setUpdatedBy(s.profileId());
        return orders.save(o);
    }

    /** Converts an accepted quote into a new customer order with the same lines and totals. */
    @Transactional
    public DocumentDetail<SalesOrder> fromQuote(CrmScope s, UUID quoteId) {
        Quote quote = quotes.findById(quoteId).filter(q -> q.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Quote", "id", quoteId));
        access.requireView(s, RecordType.QUOTE, quoteId, quote.getOwnerProfileId());
        if (quote.getStatus() != QuoteStatus.ACCEPTED) {
            throw new BadRequestException("Only accepted quotes can be converted to an order");
        }
        SalesOrder o = new SalesOrder();
        o.setOrgId(s.orgId());
        o.setOwnerProfileId(s.profileId());
        o.setCreatedBy(s.profileId());
        o.setUpdatedBy(s.profileId());
        o.setOrderNumber(nextNumber(s, OrderDirection.CUSTOMER));
        o.setDirection(OrderDirection.CUSTOMER);
        o.setStatus(OrderStatus.NEW);
        o.setCompanyId(quote.getCompanyId());
        o.setQuoteId(quote.getId());
        o.setSubtotal(quote.getSubtotal());
        o.setDiscountAmount(quote.getDiscountAmount());
        o.setTaxTotal(quote.getTaxTotal());
        o.setTotal(quote.getTotal());
        o.setCurrency(quote.getCurrency());
        o.setOrderDate(LocalDate.now());
        o.setNotes("Created from quote " + quote.getQuoteNumber());
        orders.save(o);
        lineStore.copy(s, DocumentType.QUOTE, quoteId, DocumentType.ORDER, o.getId());
        return new DocumentDetail<>(o, lineStore.load(DocumentType.ORDER, o.getId()));
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        SalesOrder o = load(s, id);
        access.requireEdit(s, RecordType.ORDER, id, o.getOwnerProfileId());
        orders.delete(o);
        lineStore.replace(s, DocumentType.ORDER, id, List.of(),
                DocumentCalculator.compute(List.of(), false, DiscountType.AMOUNT, null));
        access.clear(s, RecordType.ORDER, id);
        tags.clear(s, RecordType.ORDER, id);
    }

    SalesOrder load(CrmScope s, UUID id) {
        return orders.findById(id).filter(o -> o.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Order", "id", id));
    }

    private String nextNumber(CrmScope s, OrderDirection direction) {
        long seq = orders.countByOrgId(s.orgId()) + 1;
        String prefix = direction == OrderDirection.SUPPLIER ? "PO-" : "SO-";
        return prefix + Year.now().getValue() + "-" + String.format("%04d", seq);
    }

    private static String fulfillmentStage(String raw, String current) {
        if (raw == null || raw.isBlank()) return current == null ? "PENDING" : current;
        String v = raw.trim().toUpperCase(java.util.Locale.ROOT);
        if (!RecordExtrasService.FULFILLMENT_STAGES.contains(v)) {
            throw new BadRequestException("Unknown order stage: " + v);
        }
        return v;
    }

    private DocumentCalculator.Totals apply(CrmScope s, SalesOrder o, OrderRequest r) {
        if (r.companyId() != null) {
            companies.findById(r.companyId()).filter(c -> c.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Company", "id", r.companyId()));
        }
        OrderDirection direction = r.direction() == null ? OrderDirection.CUSTOMER : r.direction();
        DocumentCalculator.Totals totals = DocumentCalculator.compute(r.lines(), false, DiscountType.AMOUNT, null);
        o.setDirection(direction);
        o.setStatus(r.status() != null ? r.status() : OrderStatus.NEW);
        o.setCompanyId(r.companyId());
        o.setCurrency(trimOrNull(r.currency()) != null ? r.currency().trim().toUpperCase() : "USD");
        o.setOrderDate(r.orderDate() != null ? r.orderDate() : LocalDate.now());
        o.setDueDate(r.dueDate());
        o.setNotes(trimOrNull(r.notes()));
        o.setContactId(r.contactId());
        o.setOpportunityId(r.opportunityId());
        o.setOpeningText(trimOrNull(r.openingText()));
        o.setClosingText(trimOrNull(r.closingText()));
        o.setScheduledFulfillmentDate(r.scheduledFulfillmentDate());
        o.setFulfillmentStage(fulfillmentStage(r.fulfillmentStage(), o.getFulfillmentStage()));
        o.setSubtotal(totals.subtotal());
        o.setDiscountAmount(BigDecimal.ZERO);
        o.setTaxTotal(totals.tax());
        o.setTotal(totals.total());
        return totals;
    }
}
