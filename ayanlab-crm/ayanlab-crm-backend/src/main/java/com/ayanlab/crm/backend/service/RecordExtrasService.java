package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.repository.*;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/**
 * Record-level sub-resources that Teamgram keeps on every customer record:
 * multiple addresses, typed contact points (phone / e-mail / WhatsApp ...), special dates,
 * many-to-many relations, split order fulfilments, ERP invoice drafts, automation rules and form approvals.
 */
@Service
@RequiredArgsConstructor
public class RecordExtrasService {

    static final Set<String> FULFILLMENT_STATUSES = Set.of("OPEN", "FULFILLED", "CANCELLED");
    static final Set<String> FULFILLMENT_STAGES = Set.of("PENDING", "PROCESSING", "SHIPPED");
    static final Set<String> AUTOMATION_TRIGGERS = Set.of(
            "LEAD_CREATED", "TICKET_CREATED", "OPPORTUNITY_STAGE_CHANGED", "ORDER_STATUS_CHANGED",
            "CONTRACT_EXPIRING", "FORM_SUBMITTED", "ACTIVITY_DUE");
    /** Accounting systems Teamgram can push draft invoices / orders to. */
    static final Set<String> INVOICE_PROVIDERS = Set.of(
            "LOGO_BULUT", "LOGO_TIGER", "LOGO_ISBASI", "NES", "MIKRO", "PARASUT", "BIZIM_HESAP",
            "FRESHBOOKS", "CONTAAZUL", "QUICKBOOKS", "SUPERLOGICA");
    static final Set<String> APPROVAL_DECISIONS = Set.of("APPROVED", "REJECTED");

    private final AddressRepository addresses;
    private final ContactPointRepository contactPoints;
    private final SpecialDateRepository specialDates;
    private final RecordLinkRepository links;
    private final OrderFulfillmentRepository fulfillments;
    private final InvoiceDraftRepository invoiceDrafts;
    private final AutomationRepository automations;
    private final FormApprovalRepository approvals;
    private final FormSubmissionRepository submissions;
    private final QuoteRepository quotes;
    private final SalesOrderRepository orders;
    private final RecordLookup lookup;
    private final AccessService access;
    private final ObjectMapper json;

    // ---------- addresses ----------

    @Transactional(readOnly = true)
    public List<Address> addresses(CrmScope s, RecordType type, UUID id) {
        viewRecord(s, type, id);
        return addresses.findByOrgIdAndOwnerTypeAndOwnerIdOrderByAddressTypeAsc(s.orgId(), type, id);
    }

    @Transactional
    public Address saveAddress(CrmScope s, RecordType type, UUID id, UUID addressId, AddressRequest r) {
        editRecord(s, type, id);
        Address a = addressId == null ? newRow(s, new Address()) : ownedAddress(s, addressId, type, id);
        a.setOwnerType(type);
        a.setOwnerId(id);
        a.setAddressType(r.addressType() == null ? AddressType.BUSINESS : r.addressType());
        a.setLine1(required(r.line1(), "Address line"));
        a.setLine2(trimOrNull(r.line2()));
        a.setCity(trimOrNull(r.city()));
        a.setState(trimOrNull(r.state()));
        a.setPostalCode(trimOrNull(r.postalCode()));
        a.setCountry(trimOrNull(r.country()) != null ? r.country().trim() : "US");
        a.setPrimaryAddress(Boolean.TRUE.equals(r.primaryAddress()));
        Address saved = addresses.save(a);
        if (saved.getPrimaryAddress()) {
            for (Address other : addresses.findByOrgIdAndOwnerTypeAndOwnerIdOrderByAddressTypeAsc(s.orgId(), type, id)) {
                if (!other.getId().equals(saved.getId()) && other.getAddressType() == saved.getAddressType()
                        && Boolean.TRUE.equals(other.getPrimaryAddress())) {
                    other.setPrimaryAddress(false);
                    addresses.save(other);
                }
            }
        }
        return saved;
    }

    @Transactional
    public void deleteAddress(CrmScope s, RecordType type, UUID id, UUID addressId) {
        editRecord(s, type, id);
        addresses.delete(ownedAddress(s, addressId, type, id));
    }

    // ---------- contact points ----------

    @Transactional(readOnly = true)
    public List<ContactPoint> contactPoints(CrmScope s, RecordType type, UUID id) {
        viewRecord(s, type, id);
        return contactPoints.findByOrgIdAndOwnerTypeAndOwnerIdOrderByChannelAsc(s.orgId(), type, id);
    }

    @Transactional
    public ContactPoint saveContactPoint(CrmScope s, RecordType type, UUID id, UUID pointId, ContactPointRequest r) {
        editRecord(s, type, id);
        ContactPoint p = pointId == null ? newRow(s, new ContactPoint()) : ownedPoint(s, pointId, type, id);
        if (r.channel() == null) throw new BadRequestException("Channel is required");
        p.setOwnerType(type);
        p.setOwnerId(id);
        p.setChannel(r.channel());
        p.setLabel(trimOrNull(r.label()));
        p.setValue(required(r.value(), "Value"));
        p.setCountryCode(trimOrNull(r.countryCode()));
        p.setExtension(trimOrNull(r.extension()));
        p.setPrimaryPoint(Boolean.TRUE.equals(r.primaryPoint()));
        return contactPoints.save(p);
    }

    @Transactional
    public void deleteContactPoint(CrmScope s, RecordType type, UUID id, UUID pointId) {
        editRecord(s, type, id);
        contactPoints.delete(ownedPoint(s, pointId, type, id));
    }

    // ---------- special dates ----------

    @Transactional(readOnly = true)
    public List<SpecialDate> specialDates(CrmScope s, RecordType type, UUID id) {
        viewRecord(s, type, id);
        return specialDates.findByOrgIdAndOwnerTypeAndOwnerIdOrderByDateValueAsc(s.orgId(), type, id);
    }

    @Transactional
    public SpecialDate saveSpecialDate(CrmScope s, RecordType type, UUID id, UUID dateId, SpecialDateRequest r) {
        editRecord(s, type, id);
        SpecialDate d = dateId == null ? newRow(s, new SpecialDate()) : ownedDate(s, dateId, type, id);
        d.setOwnerType(type);
        d.setOwnerId(id);
        d.setLabel(required(r.label(), "Label"));
        if (r.dateValue() == null) throw new BadRequestException("Date is required");
        d.setDateValue(r.dateValue());
        return specialDates.save(d);
    }

    @Transactional
    public void deleteSpecialDate(CrmScope s, RecordType type, UUID id, UUID dateId) {
        editRecord(s, type, id);
        specialDates.delete(ownedDate(s, dateId, type, id));
    }

    // ---------- many-to-many record relations ----------

    /** Relations where this record is the source (for example the other contacts of an opportunity). */
    @Transactional(readOnly = true)
    public List<RecordLink> relations(CrmScope s, RecordType type, UUID id) {
        viewRecord(s, type, id);
        return links.findByOrgIdAndSourceTypeAndSourceId(s.orgId(), type, id);
    }

    @Transactional
    public RecordLink addRelation(CrmScope s, RecordType type, UUID id, RecordLinkRequest r) {
        editRecord(s, type, id);
        if (r.targetId() == null) throw new BadRequestException("Target is required");
        RecordType targetType = r.targetType() != null ? r.targetType() : inferType(s, r.targetId());
        if (targetType == type && r.targetId().equals(id)) throw new BadRequestException("A record cannot relate to itself");
        UUID targetOwner = lookup.ownerOf(s, targetType, r.targetId());
        access.requireView(s, targetType, r.targetId(), targetOwner);
        RecordLink l = newRow(s, new RecordLink());
        l.setSourceType(type);
        l.setSourceId(id);
        l.setTargetType(targetType);
        l.setTargetId(r.targetId());
        l.setRole(trimOrNull(r.role()));
        return links.save(l);
    }

    @Transactional
    public void removeRelation(CrmScope s, RecordType type, UUID id, UUID linkId) {
        editRecord(s, type, id);
        RecordLink l = links.findById(linkId).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Relation", "id", linkId));
        if (l.getSourceType() != type || !l.getSourceId().equals(id)) {
            throw new BadRequestException("Relation does not belong to this record");
        }
        links.delete(l);
    }

    // ---------- order fulfilments (split shipments) ----------

    @Transactional(readOnly = true)
    public List<OrderFulfillment> fulfillments(CrmScope s, UUID orderId) {
        SalesOrder o = orderOf(s, orderId);
        access.requireView(s, RecordType.ORDER, orderId, o.getOwnerProfileId());
        return fulfillments.findByOrgIdAndOrderIdOrderByScheduledDateAsc(s.orgId(), orderId);
    }

    @Transactional
    public OrderFulfillment addFulfillment(CrmScope s, UUID orderId, FulfillmentRequest r) {
        SalesOrder o = orderOf(s, orderId);
        access.requireEdit(s, RecordType.ORDER, orderId, o.getOwnerProfileId());
        OrderFulfillment f = newRow(s, new OrderFulfillment());
        f.setOrderId(orderId);
        f.setScheduledDate(r.scheduledDate());
        f.setNotes(trimOrNull(r.notes()));
        applyFulfillmentStatus(f, r.status());
        return fulfillments.save(f);
    }

    @Transactional
    public OrderFulfillment updateFulfillment(CrmScope s, UUID orderId, UUID fulfillmentId, FulfillmentRequest r) {
        SalesOrder o = orderOf(s, orderId);
        access.requireEdit(s, RecordType.ORDER, orderId, o.getOwnerProfileId());
        OrderFulfillment f = fulfillments.findById(fulfillmentId)
                .filter(x -> x.getOrgId().equals(s.orgId()) && orderId.equals(x.getOrderId()))
                .orElseThrow(() -> new ResourceNotFoundException("Fulfillment", "id", fulfillmentId));
        if (r.scheduledDate() != null) f.setScheduledDate(r.scheduledDate());
        if (r.notes() != null) f.setNotes(trimOrNull(r.notes()));
        if (r.status() != null) applyFulfillmentStatus(f, r.status());
        return fulfillments.save(f);
    }

    private void applyFulfillmentStatus(OrderFulfillment f, String raw) {
        if (raw == null) {
            if (f.getStatus() == null) f.setStatus("OPEN");
            return;
        }
        String status = raw.trim().toUpperCase(Locale.ROOT);
        if (!FULFILLMENT_STATUSES.contains(status)) throw new BadRequestException("Unknown fulfilment status: " + status);
        f.setStatus(status);
        f.setFulfilledAt("FULFILLED".equals(status) ? Instant.now() : null);
    }

    // ---------- invoice drafts (ERP / accounting push) ----------

    @Transactional(readOnly = true)
    public List<InvoiceDraft> invoiceDrafts(CrmScope s, DocumentType type, UUID documentId) {
        documentOwner(s, type, documentId);
        return invoiceDrafts.findByOrgIdAndDocumentTypeAndDocumentId(s.orgId(), type, documentId);
    }

    @Transactional
    public InvoiceDraft createInvoiceDraft(CrmScope s, DocumentType type, UUID documentId, InvoiceDraftRequest r) {
        UUID owner = documentOwner(s, type, documentId);
        access.requireEdit(s, type == DocumentType.QUOTE ? RecordType.QUOTE : RecordType.ORDER, documentId, owner);
        String provider = required(r.provider(), "Provider").toUpperCase(Locale.ROOT);
        if (!INVOICE_PROVIDERS.contains(provider)) throw new BadRequestException("Unsupported accounting provider: " + provider);
        InvoiceDraft d = newRow(s, new InvoiceDraft());
        d.setDocumentType(type);
        d.setDocumentId(documentId);
        d.setProvider(provider);
        d.setStatus("DRAFT");
        if (type == DocumentType.QUOTE) {
            Quote q = quotes.findById(documentId).orElseThrow();
            d.setTotal(q.getTotal());
            d.setCurrency(q.getCurrency());
        } else {
            SalesOrder o = orders.findById(documentId).orElseThrow();
            d.setTotal(o.getTotal());
            d.setCurrency(o.getCurrency());
        }
        return invoiceDrafts.save(d);
    }

    // ---------- automation rules ----------

    @Transactional(readOnly = true)
    public List<Automation> automations(CrmScope s) {
        s.require("crm:settings:read");
        return automations.findByOrgIdOrderByNameAsc(s.orgId());
    }

    @Transactional
    public Automation saveAutomation(CrmScope s, UUID id, AutomationRequest r) {
        s.require("crm:settings:update");
        Automation a = id == null ? newRow(s, new Automation())
                : automations.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                        .orElseThrow(() -> new ResourceNotFoundException("Automation", "id", id));
        String trigger = required(r.trigger(), "Trigger").toUpperCase(Locale.ROOT);
        if (!AUTOMATION_TRIGGERS.contains(trigger)) throw new BadRequestException("Unknown trigger: " + trigger);
        a.setName(required(r.name(), "Name"));
        a.setTrigger(trigger);
        a.setConditionsJson(validJson(r.conditionsJson(), "[]", "Conditions"));
        a.setActionsJson(validJson(r.actionsJson(), "[]", "Actions"));
        a.setActive(r.active() == null || r.active());
        a.setUpdatedBy(s.profileId());
        return automations.save(a);
    }

    @Transactional
    public void deleteAutomation(CrmScope s, UUID id) {
        s.require("crm:settings:update");
        Automation a = automations.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Automation", "id", id));
        automations.delete(a);
    }

    private String validJson(String raw, String fallback, String label) {
        if (raw == null || raw.isBlank()) return fallback;
        try {
            JsonNode node = json.readTree(raw);
            if (node == null) throw new BadRequestException(label + " must be JSON");
            return raw;
        } catch (com.fasterxml.jackson.core.JsonProcessingException e) {
            throw new BadRequestException(label + " must be valid JSON");
        }
    }

    // ---------- form approvals ----------

    @Transactional(readOnly = true)
    public List<FormApproval> approvals(CrmScope s, UUID submissionId) {
        submission(s, submissionId);
        return approvals.findByOrgIdAndSubmissionIdOrderByCreatedAtDesc(s.orgId(), submissionId);
    }

    /** Records an approver's decision; the submission status follows the latest decision. */
    @Transactional
    public FormApproval decide(CrmScope s, UUID submissionId, ApprovalDecisionRequest r) {
        s.require("crm:forms:update");
        FormSubmission sub = submission(s, submissionId);
        String decision = required(r.decision(), "Decision").toUpperCase(Locale.ROOT);
        if (!APPROVAL_DECISIONS.contains(decision)) throw new BadRequestException("Decision must be APPROVED or REJECTED");
        if (sub.getApprovalStatus() == null) throw new BadRequestException("This submission does not require approval");
        FormApproval a = newRow(s, new FormApproval());
        a.setSubmissionId(submissionId);
        a.setApproverProfileId(s.profileId());
        a.setStatus(ApprovalStatus.valueOf(decision));
        a.setDecidedAt(Instant.now());
        a.setComment(trimOrNull(r.comment()));
        sub.setApprovalStatus(decision);
        submissions.save(sub);
        return approvals.save(a);
    }

    // ---------- helpers ----------

    /** Finds which record type an id belongs to, so the caller only has to pick the record. */
    private RecordType inferType(CrmScope s, UUID id) {
        for (RecordType t : RecordType.values()) {
            try {
                lookup.find(s, t, id);
                return t;
            } catch (ResourceNotFoundException ignored) {
                // try the next record type
            }
        }
        throw new ResourceNotFoundException("Record", "id", id);
    }

    private void viewRecord(CrmScope s, RecordType type, UUID id) {
        access.requireView(s, type, id, lookup.ownerOf(s, type, id));
    }

    private void editRecord(CrmScope s, RecordType type, UUID id) {
        access.requireEdit(s, type, id, lookup.ownerOf(s, type, id));
    }

    private SalesOrder orderOf(CrmScope s, UUID orderId) {
        return orders.findById(orderId).filter(o -> o.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Order", "id", orderId));
    }

    private UUID documentOwner(CrmScope s, DocumentType type, UUID documentId) {
        if (type == DocumentType.QUOTE) {
            return quotes.findById(documentId).filter(q -> q.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Quote", "id", documentId)).getOwnerProfileId();
        }
        return orderOf(s, documentId).getOwnerProfileId();
    }

    private FormSubmission submission(CrmScope s, UUID id) {
        return submissions.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Submission", "id", id));
    }

    private Address ownedAddress(CrmScope s, UUID id, RecordType type, UUID owner) {
        return addresses.findById(id).filter(a -> a.getOrgId().equals(s.orgId())
                        && a.getOwnerType() == type && owner.equals(a.getOwnerId()))
                .orElseThrow(() -> new ResourceNotFoundException("Address", "id", id));
    }

    private ContactPoint ownedPoint(CrmScope s, UUID id, RecordType type, UUID owner) {
        return contactPoints.findById(id).filter(p -> p.getOrgId().equals(s.orgId())
                        && p.getOwnerType() == type && owner.equals(p.getOwnerId()))
                .orElseThrow(() -> new ResourceNotFoundException("Contact point", "id", id));
    }

    private SpecialDate ownedDate(CrmScope s, UUID id, RecordType type, UUID owner) {
        return specialDates.findById(id).filter(d -> d.getOrgId().equals(s.orgId())
                        && d.getOwnerType() == type && owner.equals(d.getOwnerId()))
                .orElseThrow(() -> new ResourceNotFoundException("Special date", "id", id));
    }

    private static <T extends CrmBaseEntity> T newRow(CrmScope s, T row) {
        row.setOrgId(s.orgId());
        row.setOwnerProfileId(s.profileId());
        row.setCreatedBy(s.profileId());
        row.setUpdatedBy(s.profileId());
        return row;
    }
}
