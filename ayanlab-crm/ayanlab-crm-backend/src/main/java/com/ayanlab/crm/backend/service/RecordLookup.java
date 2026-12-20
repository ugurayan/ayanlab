package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.OrderDirection;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.UUID;

/** Resolves any polymorphic record (company, contact, task, tag, ...) inside the caller's organization. */
@Service
@RequiredArgsConstructor
public class RecordLookup {

    private final CompanyRepository companies;
    private final ContactRepository contacts;
    private final OpportunityRepository opportunities;
    private final QuoteRepository quotes;
    private final SalesOrderRepository orders;
    private final ProductRepository products;
    private final ContractRepository contracts;
    private final TicketRepository tickets;
    private final LeadRepository leads;
    private final ActivityRepository activities;
    private final TagCatalogRepository tags;
    private final AttachmentRepository attachments;
    private final PostRepository posts;

    public CrmBaseEntity find(CrmScope s, RecordType type, UUID id) {
        CrmBaseEntity e = switch (type) {
            case COMPANY -> companies.findById(id).orElse(null);
            case CONTACT -> contacts.findById(id).orElse(null);
            case OPPORTUNITY -> opportunities.findById(id).orElse(null);
            case QUOTE -> quotes.findById(id).orElse(null);
            case ORDER -> orders.findById(id).orElse(null);
            case PRODUCT -> products.findById(id).orElse(null);
            case CONTRACT -> contracts.findById(id).orElse(null);
            case TICKET -> tickets.findById(id).orElse(null);
            case LEAD -> leads.findById(id).orElse(null);
            case ACTIVITY -> activities.findById(id).orElse(null);
            case TAG -> tags.findById(id).orElse(null);
            case ATTACHMENT -> attachments.findById(id).orElse(null);
            case POST -> posts.findById(id).orElse(null);
        };
        if (e == null || !s.orgId().equals(e.getOrgId())) {
            throw new ResourceNotFoundException(type.name(), "id", id);
        }
        return e;
    }

    public UUID ownerOf(CrmScope s, RecordType type, UUID id) {
        return find(s, type, id).getOwnerProfileId();
    }

    /** Short human label for a record, used in feed attachments and access lists. */
    public String label(CrmScope s, RecordType type, UUID id) {
        CrmBaseEntity e = find(s, type, id);
        return switch (e) {
            case Company c -> c.getName();
            case Contact c -> (c.getFirstName() + " " + c.getLastName()).trim();
            case Opportunity o -> o.getName();
            case Quote q -> q.getQuoteNumber() + (q.getSubject() == null ? "" : " · " + q.getSubject());
            case SalesOrder o -> (o.getDirection() == OrderDirection.SUPPLIER ? "PO " : "SO ") + o.getOrderNumber();
            case Product p -> p.getName();
            case Contract c -> c.getTitle();
            case Ticket t -> t.getSubject();
            case Lead l -> l.getName();
            case Activity a -> a.getSubject();
            case TagCatalog t -> t.getName();
            case Attachment a -> a.getFileName();
            case Post p -> p.getBody().length() > 60 ? p.getBody().substring(0, 60) + "…" : p.getBody();
            default -> type.name();
        };
    }

    /** Owner change (Access Rights → Owner). Only the record's owner or an administrator may do it. */
    public void changeOwner(CrmScope s, RecordType type, UUID id, UUID newOwner) {
        CrmBaseEntity e = find(s, type, id);
        e.setOwnerProfileId(newOwner);
        e.setUpdatedBy(s.profileId());
        switch (type) {
            case COMPANY -> companies.save((Company) e);
            case CONTACT -> contacts.save((Contact) e);
            case OPPORTUNITY -> opportunities.save((Opportunity) e);
            case QUOTE -> quotes.save((Quote) e);
            case ORDER -> orders.save((SalesOrder) e);
            case PRODUCT -> products.save((Product) e);
            case CONTRACT -> contracts.save((Contract) e);
            case TICKET -> tickets.save((Ticket) e);
            case LEAD -> leads.save((Lead) e);
            case ACTIVITY -> activities.save((Activity) e);
            case TAG -> tags.save((TagCatalog) e);
            case ATTACHMENT -> attachments.save((Attachment) e);
            case POST -> posts.save((Post) e);
        }
    }
}
