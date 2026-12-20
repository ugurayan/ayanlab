package com.ayanlab.crm.backend.service;

import java.util.Set;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.FormSubmission;
import com.ayanlab.crm.backend.domain.FormTemplate;
import com.ayanlab.crm.backend.dto.CrmDtos.FormRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.FormSubmitRequest;
import com.ayanlab.crm.backend.repository.FormSubmissionRepository;
import com.ayanlab.crm.backend.repository.FormTemplateRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Forms (Teamgram "Formlar"): templates from the gallery or blank, plus their submissions. */
@Service
@RequiredArgsConstructor
public class FormService {

    private final FormTemplateRepository templates;
    private final FormSubmissionRepository submissions;

    @Transactional(readOnly = true)
    public List<FormTemplate> list(CrmScope s, String q) {
        String needle = normalizeQuery(q);
        return templates.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(f -> needle.isEmpty() || contains(f.getName(), needle) || contains(f.getDescription(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public FormTemplate get(CrmScope s, UUID id) {
        return load(s, id);
    }

    @Transactional
    public FormTemplate create(CrmScope s, FormRequest r) {
        FormTemplate f = new FormTemplate();
        f.setOrgId(s.orgId());
        f.setOwnerProfileId(s.profileId());
        f.setCreatedBy(s.profileId());
        f.setUpdatedBy(s.profileId());
        apply(f, r);
        return templates.save(f);
    }

    @Transactional
    public FormTemplate update(CrmScope s, UUID id, FormRequest r) {
        FormTemplate f = load(s, id);
        apply(f, r);
        f.setUpdatedBy(s.profileId());
        return templates.save(f);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        templates.delete(load(s, id));
    }

    @Transactional
    public FormSubmission submit(CrmScope s, UUID formId, FormSubmitRequest r) {
        FormTemplate f = load(s, formId);
        if (!Boolean.TRUE.equals(f.getPublished())) {
            throw new com.ayanlab.core.exception.BadRequestException("This form is not published");
        }
        FormSubmission sub = new FormSubmission();
        sub.setOrgId(s.orgId());
        sub.setOwnerProfileId(s.profileId());
        sub.setCreatedBy(s.profileId());
        sub.setUpdatedBy(s.profileId());
        sub.setFormId(formId);
        sub.setSubmittedByProfileId(s.profileId());
        sub.setPayloadJson(required(r.payloadJson(), "Payload"));
        if (f.getApprovalMode() != null && !"NONE".equals(f.getApprovalMode())) {
            sub.setApprovalStatus("PENDING");
        }
        return submissions.save(sub);
    }

    @Transactional(readOnly = true)
    public List<FormSubmission> submissions(CrmScope s, UUID formId) {
        load(s, formId);
        return submissions.findByOrgIdAndFormIdOrderByCreatedAtDesc(s.orgId(), formId);
    }

    FormTemplate load(CrmScope s, UUID id) {
        return templates.findById(id).filter(f -> f.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Form", "id", id));
    }

    private void apply(FormTemplate f, FormRequest r) {
        f.setName(required(r.name(), "Form name"));
        f.setDescription(trimOrNull(r.description()));
        f.setCategory(trimOrNull(r.category()));
        f.setFieldsJson(trimOrNull(r.fieldsJson()) == null ? "[]" : r.fieldsJson());
        f.setPublished(Boolean.TRUE.equals(r.published()));
        String mode = r.approvalMode() == null || r.approvalMode().isBlank() ? "NONE" : r.approvalMode().trim().toUpperCase();
        if (!Set.of("NONE", "REQUIRED", "MUST_BE_APPROVED_FIRST").contains(mode)) {
            throw new com.ayanlab.core.exception.BadRequestException("Unknown approval mode: " + mode);
        }
        f.setApprovalMode(mode);
    }
}
