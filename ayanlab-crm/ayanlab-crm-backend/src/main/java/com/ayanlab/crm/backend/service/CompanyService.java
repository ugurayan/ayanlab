package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Company;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.dto.CrmDtos.CompanyRequest;
import com.ayanlab.crm.backend.repository.CompanyRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

@Service
@RequiredArgsConstructor
public class CompanyService {

    private final CompanyRepository companies;
    private final AccessService access;
    private final TagService tags;

    @Transactional(readOnly = true)
    public List<Company> list(CrmScope s, String q) {
        String needle = normalizeQuery(q);
        return companies.findByOrgIdOrderByNameAsc(s.orgId()).stream()
                .filter(c -> access.canView(s, RecordType.COMPANY, c.getId(), c.getOwnerProfileId()))
                .filter(c -> needle.isEmpty() || contains(c.getName(), needle) || contains(c.getTradingName(), needle)
                        || contains(c.getEmail(), needle) || contains(c.getCity(), needle)
                        || contains(c.getIndustry(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Company get(CrmScope s, UUID id) {
        Company c = load(s, id);
        access.requireView(s, RecordType.COMPANY, id, c.getOwnerProfileId());
        return c;
    }

    @Transactional(readOnly = true)
    public List<String> tagsOf(CrmScope s, UUID id) {
        return tags.tagsOf(s, RecordType.COMPANY, id);
    }

    @Transactional
    public Company create(CrmScope s, CompanyRequest r) {
        Company c = new Company();
        c.setOrgId(s.orgId());
        c.setOwnerProfileId(s.profileId());
        c.setCreatedBy(s.profileId());
        c.setUpdatedBy(s.profileId());
        apply(c, r);
        companies.save(c);
        tags.replace(s, RecordType.COMPANY, c.getId(), r.tags());
        return c;
    }

    @Transactional
    public Company update(CrmScope s, UUID id, CompanyRequest r) {
        Company c = load(s, id);
        access.requireEdit(s, RecordType.COMPANY, id, c.getOwnerProfileId());
        apply(c, r);
        c.setUpdatedBy(s.profileId());
        companies.save(c);
        tags.replace(s, RecordType.COMPANY, id, r.tags());
        return c;
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        Company c = load(s, id);
        access.requireEdit(s, RecordType.COMPANY, id, c.getOwnerProfileId());
        companies.delete(c);
        access.clear(s, RecordType.COMPANY, id);
        tags.clear(s, RecordType.COMPANY, id);
    }

    Company load(CrmScope s, UUID id) {
        return companies.findById(id).filter(c -> c.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Company", "id", id));
    }

    private void apply(Company c, CompanyRequest r) {
        c.setName(required(r.name(), "Company name"));
        c.setTradingName(trimOrNull(r.tradingName()));
        c.setPhone(trimOrNull(r.phone()));
        c.setMobile(trimOrNull(r.mobile()));
        c.setFax(trimOrNull(r.fax()));
        c.setEmail(trimOrNull(r.email()));
        c.setWebsite(trimOrNull(r.website()));
        c.setAddressLine1(trimOrNull(r.addressLine1()));
        c.setAddressLine2(trimOrNull(r.addressLine2()));
        c.setCity(trimOrNull(r.city()));
        c.setState(trimOrNull(r.state()));
        c.setPostalCode(trimOrNull(r.postalCode()));
        c.setCountry(trimOrNull(r.country()) != null ? r.country().trim() : "US");
        c.setTaxId(trimOrNull(r.taxId()));
        c.setPaymentDueDays(r.paymentDueDays());
        c.setDescription(trimOrNull(r.description()));
        c.setIndustry(trimOrNull(r.industry()));
        c.setPublishToFeed(Boolean.TRUE.equals(r.publishToFeed()));
        c.setTaxOffice(trimOrNull(r.taxOffice()));
        c.setFacebookUrl(trimOrNull(r.facebookUrl()));
        c.setXUsername(trimOrNull(r.xUsername()));
        c.setLinkedinUrl(trimOrNull(r.linkedinUrl()));
        c.setInstagramUrl(trimOrNull(r.instagramUrl()));
        c.setGeoLat(r.geoLat());
        c.setGeoLng(r.geoLng());
        c.setLeadSource(trimOrNull(r.leadSource()));
    }
}
