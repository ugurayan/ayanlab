package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Contact;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.dto.CrmDtos.ContactRequest;
import com.ayanlab.crm.backend.repository.CompanyRepository;
import com.ayanlab.crm.backend.repository.ContactRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Comparator;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

@Service
@RequiredArgsConstructor
public class ContactService {

    private final ContactRepository contacts;
    private final CompanyRepository companies;
    private final AccessService access;
    private final TagService tags;

    /** Contacts sorted by last name; {@code letter} filters by the first letter of the last name (A–Z index). */
    @Transactional(readOnly = true)
    public List<Contact> list(CrmScope s, String q, String letter, Boolean starredOnly) {
        String needle = normalizeQuery(q);
        String initial = letter == null || letter.isBlank() ? null : letter.trim().substring(0, 1).toUpperCase();
        return contacts.findByOrgIdOrderByLastNameAscFirstNameAsc(s.orgId()).stream()
                .filter(c -> access.canView(s, RecordType.CONTACT, c.getId(), c.getOwnerProfileId()))
                .filter(c -> initial == null || (c.getLastName() != null && c.getLastName().toUpperCase().startsWith(initial)))
                .filter(c -> !Boolean.TRUE.equals(starredOnly) || Boolean.TRUE.equals(c.getStarred()))
                .filter(c -> needle.isEmpty() || contains(c.getFirstName(), needle) || contains(c.getLastName(), needle)
                        || contains(c.getEmail(), needle) || contains(c.getMobile(), needle)
                        || contains(c.getJobTitle(), needle))
                .sorted(Comparator.comparing((Contact c) -> c.getLastName() == null ? "" : c.getLastName().toLowerCase()))
                .toList();
    }

    @Transactional(readOnly = true)
    public Contact get(CrmScope s, UUID id) {
        Contact c = load(s, id);
        access.requireView(s, RecordType.CONTACT, id, c.getOwnerProfileId());
        return c;
    }

    @Transactional(readOnly = true)
    public List<String> tagsOf(CrmScope s, UUID id) {
        return tags.tagsOf(s, RecordType.CONTACT, id);
    }

    @Transactional
    public Contact create(CrmScope s, ContactRequest r) {
        Contact c = new Contact();
        c.setOrgId(s.orgId());
        c.setOwnerProfileId(s.profileId());
        c.setCreatedBy(s.profileId());
        c.setUpdatedBy(s.profileId());
        apply(s, c, r);
        contacts.save(c);
        tags.replace(s, RecordType.CONTACT, c.getId(), r.tags());
        return c;
    }

    @Transactional
    public Contact update(CrmScope s, UUID id, ContactRequest r) {
        Contact c = load(s, id);
        access.requireEdit(s, RecordType.CONTACT, id, c.getOwnerProfileId());
        apply(s, c, r);
        c.setUpdatedBy(s.profileId());
        contacts.save(c);
        tags.replace(s, RecordType.CONTACT, id, r.tags());
        return c;
    }

    @Transactional
    public Contact setStarred(CrmScope s, UUID id, boolean starred) {
        Contact c = load(s, id);
        access.requireEdit(s, RecordType.CONTACT, id, c.getOwnerProfileId());
        c.setStarred(starred);
        c.setUpdatedBy(s.profileId());
        return contacts.save(c);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        Contact c = load(s, id);
        access.requireEdit(s, RecordType.CONTACT, id, c.getOwnerProfileId());
        contacts.delete(c);
        access.clear(s, RecordType.CONTACT, id);
        tags.clear(s, RecordType.CONTACT, id);
    }

    Contact load(CrmScope s, UUID id) {
        return contacts.findById(id).filter(c -> c.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Contact", "id", id));
    }

    private void apply(CrmScope s, Contact c, ContactRequest r) {
        if (r.companyId() != null) {
            companies.findById(r.companyId()).filter(co -> co.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Company", "id", r.companyId()));
        }
        c.setFirstName(required(r.firstName(), "First name"));
        c.setLastName(trimOrNull(r.lastName()));
        c.setJobTitle(trimOrNull(r.jobTitle()));
        c.setEmail(trimOrNull(r.email()));
        c.setMobile(trimOrNull(r.mobile()));
        c.setWhatsapp(trimOrNull(r.whatsapp()));
        c.setWorkPhone(trimOrNull(r.workPhone()));
        c.setFax(trimOrNull(r.fax()));
        c.setWebsite(trimOrNull(r.website()));
        c.setAddressLine1(trimOrNull(r.addressLine1()));
        c.setCity(trimOrNull(r.city()));
        c.setState(trimOrNull(r.state()));
        c.setPostalCode(trimOrNull(r.postalCode()));
        c.setCountry(trimOrNull(r.country()) != null ? r.country().trim() : "US");
        c.setDescription(trimOrNull(r.description()));
        c.setExternalId(trimOrNull(r.externalId()));
        c.setStarred(Boolean.TRUE.equals(r.starred()));
        c.setPaymentDueDays(r.paymentDueDays());
        c.setCompanyId(r.companyId());
        c.setIdentityNumber(trimOrNull(r.identityNumber()));
        c.setTaxOffice(trimOrNull(r.taxOffice()));
        c.setConsentSource(trimOrNull(r.consentSource()));
        c.setConsentDate(r.consentDate());
        c.setFacebookUrl(trimOrNull(r.facebookUrl()));
        c.setXUsername(trimOrNull(r.xUsername()));
        c.setLinkedinUrl(trimOrNull(r.linkedinUrl()));
        c.setInstagramUrl(trimOrNull(r.instagramUrl()));
        c.setGender(trimOrNull(r.gender()));
        c.setGeoLat(r.geoLat());
        c.setGeoLng(r.geoLng());
        c.setLeadSource(trimOrNull(r.leadSource()));
    }
}
