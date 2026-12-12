package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.UUID;

/** Resolves any polymorphic record (company, contact, ...) inside the caller's organization. */
@Service
@RequiredArgsConstructor
public class RecordLookup {

    private final CompanyRepository companies;
    private final ContactRepository contacts;
    private final OpportunityRepository opportunities;
    private final QuoteRepository quotes;
    private final SalesOrderRepository orders;
    private final ProductRepository products;

    public CrmBaseEntity find(CrmScope s, RecordType type, UUID id) {
        CrmBaseEntity e = switch (type) {
            case COMPANY -> companies.findById(id).orElse(null);
            case CONTACT -> contacts.findById(id).orElse(null);
            case OPPORTUNITY -> opportunities.findById(id).orElse(null);
            case QUOTE -> quotes.findById(id).orElse(null);
            case ORDER -> orders.findById(id).orElse(null);
            case PRODUCT -> products.findById(id).orElse(null);
        };
        if (e == null || !s.orgId().equals(e.getOrgId())) {
            throw new ResourceNotFoundException(type.name(), "id", id);
        }
        return e;
    }

    public UUID ownerOf(CrmScope s, RecordType type, UUID id) {
        return find(s, type, id).getOwnerProfileId();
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
        }
    }
}
