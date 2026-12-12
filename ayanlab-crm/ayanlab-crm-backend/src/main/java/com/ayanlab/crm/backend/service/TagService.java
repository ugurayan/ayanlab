package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.domain.RecordTag;
import com.ayanlab.crm.backend.domain.TagCatalog;
import com.ayanlab.crm.backend.dto.CrmDtos.TagRequest;
import com.ayanlab.crm.backend.repository.RecordTagRepository;
import com.ayanlab.crm.backend.repository.TagCatalogRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.LinkedHashSet;
import java.util.List;
import java.util.UUID;

/** Tags: a per-organization catalog plus the tag names assigned to each record. */
@Service
@RequiredArgsConstructor
public class TagService {

    private static final int MAX_TAG = 60;

    private final TagCatalogRepository catalog;
    private final RecordTagRepository recordTags;

    public List<TagCatalog> catalog(CrmScope s) {
        return catalog.findByOrgIdOrderByNameAsc(s.orgId());
    }

    public List<String> tagsOf(CrmScope s, RecordType type, UUID recordId) {
        return recordTags.findByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId).stream()
                .map(RecordTag::getTagName).sorted().toList();
    }

    /** Replaces the tags of a record; {@code names == null} leaves them unchanged. */
    @Transactional
    public void replace(CrmScope s, RecordType type, UUID recordId, List<String> names) {
        if (names == null) return;
        recordTags.deleteByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId);
        LinkedHashSet<String> normalized = new LinkedHashSet<>();
        for (String raw : names) {
            if (raw == null || raw.isBlank()) continue;
            String name = raw.trim();
            if (name.length() > MAX_TAG) name = name.substring(0, MAX_TAG);
            normalized.add(name);
        }
        for (String name : normalized) {
            RecordTag tag = new RecordTag();
            tag.setOrgId(s.orgId());
            tag.setOwnerProfileId(s.profileId());
            tag.setRecordType(type);
            tag.setRecordId(recordId);
            tag.setTagName(name);
            recordTags.save(tag);
            ensureCatalogEntry(s, name, null);
        }
    }

    @Transactional
    public void clear(CrmScope s, RecordType type, UUID recordId) {
        recordTags.deleteByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId);
    }

    @Transactional
    public TagCatalog createCatalogEntry(CrmScope s, TagRequest request) {
        String name = CrmValidation.required(request.name(), "Tag name");
        if (name.length() > MAX_TAG) throw new ConflictException("Tag name is too long");
        if (catalog.findByOrgIdAndNameIgnoreCase(s.orgId(), name).isPresent()) {
            throw new ConflictException("Tag already exists: " + name);
        }
        return ensureCatalogEntry(s, name, request.color());
    }

    @Transactional
    public TagCatalog updateCatalogEntry(CrmScope s, UUID id, TagRequest request) {
        TagCatalog tag = catalog.findById(id).filter(t -> t.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new com.ayanlab.core.exception.ResourceNotFoundException("Tag", "id", id));
        if (request.color() != null && !request.color().isBlank()) tag.setColor(request.color().trim());
        if (request.name() != null && !request.name().isBlank()) tag.setName(request.name().trim());
        return catalog.save(tag);
    }

    @Transactional
    public void deleteCatalogEntry(CrmScope s, UUID id) {
        TagCatalog tag = catalog.findById(id).filter(t -> t.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new com.ayanlab.core.exception.ResourceNotFoundException("Tag", "id", id));
        recordTags.deleteByOrgIdAndTagNameIgnoreCase(s.orgId(), tag.getName());
        catalog.delete(tag);
    }

    private TagCatalog ensureCatalogEntry(CrmScope s, String name, String color) {
        return catalog.findByOrgIdAndNameIgnoreCase(s.orgId(), name).orElseGet(() -> {
            TagCatalog created = new TagCatalog();
            created.setOrgId(s.orgId());
            created.setOwnerProfileId(s.profileId());
            created.setName(name);
            if (color != null && !color.isBlank()) created.setColor(color.trim());
            return catalog.save(created);
        });
    }
}
