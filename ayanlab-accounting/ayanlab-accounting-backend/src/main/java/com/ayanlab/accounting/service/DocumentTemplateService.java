package com.ayanlab.accounting.service;

import com.ayanlab.accounting.domain.DocumentTemplate;
import com.ayanlab.accounting.repository.DocumentTemplateRepository;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class DocumentTemplateService {

    private final DocumentTemplateRepository templates;

    public DocumentTemplateService(DocumentTemplateRepository templates) {
        this.templates = templates;
    }

    @Transactional(readOnly = true)
    public List<DocumentTemplate> list(String docType) {
        return templates.findAllByDocTypeOrderByNameAsc(requireType(docType));
    }

    @Transactional(readOnly = true)
    public DocumentTemplate get(Long id) {
        return templates.findById(id).orElseThrow(() -> ApiException.notFound("Şablon"));
    }

    @Transactional
    public DocumentTemplate create(String docType, String name, String documentTitle, String headerNote,
                                   String footerNote, boolean showTaxBreakdown, boolean makeDefault) {
        DocumentTemplate t = new DocumentTemplate();
        t.setDocType(requireType(docType));
        apply(t, name, documentTitle, headerNote, footerNote, showTaxBreakdown);
        // İlk şablon her zaman varsayılan olur; istenirse mevcut varsayılan devredilir.
        boolean none = templates.findAllByDocTypeAndDefaultTemplateTrue(t.getDocType()).isEmpty();
        if (makeDefault || none) {
            clearDefault(t.getDocType());
            t.setDefaultTemplate(true);
        }
        return templates.save(t);
    }

    @Transactional
    public DocumentTemplate update(Long id, String name, String documentTitle, String headerNote,
                                   String footerNote, boolean showTaxBreakdown, boolean makeDefault) {
        DocumentTemplate t = get(id);
        apply(t, name, documentTitle, headerNote, footerNote, showTaxBreakdown);
        if (makeDefault && !t.isDefaultTemplate()) {
            clearDefault(t.getDocType());
            t.setDefaultTemplate(true);
        }
        return templates.save(t);
    }

    /** Belge oluşturulurken kullanılacak şablon: varsayılan, yoksa en eski kayıt. */
    @Transactional(readOnly = true)
    public DocumentTemplate defaultFor(String docType) {
        return templates.findFirstByDocTypeAndDefaultTemplateTrueOrderByIdAsc(requireType(docType))
                .orElseThrow(() -> ApiException.badRequest("Bu belge türü için şablon yok"));
    }

    private void clearDefault(String docType) {
        templates.findAllByDocTypeAndDefaultTemplateTrue(docType).forEach(d -> {
            d.setDefaultTemplate(false);
            templates.save(d);
        });
    }

    private static String requireType(String docType) {
        if (!DocumentTemplate.INVOICE.equals(docType) && !DocumentTemplate.QUOTE.equals(docType)) {
            throw ApiException.badRequest("Şablon türü INVOICE veya QUOTE olmalı");
        }
        return docType;
    }

    private static void apply(DocumentTemplate t, String name, String documentTitle, String headerNote,
                              String footerNote, boolean showTaxBreakdown) {
        if (name == null || name.isBlank()) {
            throw ApiException.badRequest("Şablon ismi zorunlu");
        }
        if (documentTitle == null || documentTitle.isBlank()) {
            throw ApiException.badRequest("Belge başlığı zorunlu");
        }
        t.setName(name.trim());
        t.setDocumentTitle(documentTitle.trim());
        t.setHeaderNote(blankToNull(headerNote));
        t.setFooterNote(blankToNull(footerNote));
        t.setShowTaxBreakdown(showTaxBreakdown);
    }

    private static String blankToNull(String s) {
        return s == null || s.isBlank() ? null : s.trim();
    }
}
