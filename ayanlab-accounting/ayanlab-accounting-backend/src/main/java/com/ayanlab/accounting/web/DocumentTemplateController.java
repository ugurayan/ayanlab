package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.DocumentTemplate;
import com.ayanlab.accounting.service.DocumentTemplateService;
import jakarta.validation.Valid;
import java.util.List;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api/document-templates")
public class DocumentTemplateController {

    private final DocumentTemplateService service;

    public DocumentTemplateController(DocumentTemplateService service) {
        this.service = service;
    }

    @GetMapping
    public List<Map<String, Object>> list(@RequestParam(defaultValue = "INVOICE") String type) {
        return service.list(type).stream().map(DocumentTemplateController::view).toList();
    }

    @GetMapping("/{id}")
    public Map<String, Object> get(@PathVariable Long id) {
        return view(service.get(id));
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Map<String, Object> create(@Valid @RequestBody Api.DocumentTemplateRequest req) {
        return view(service.create(req.docType(), req.name(), req.documentTitle(), req.headerNote(),
                req.footerNote(), req.showTaxBreakdown() == null || req.showTaxBreakdown(),
                Boolean.TRUE.equals(req.defaultTemplate())));
    }

    @PutMapping("/{id}")
    public Map<String, Object> update(@PathVariable Long id, @Valid @RequestBody Api.DocumentTemplateRequest req) {
        return view(service.update(id, req.name(), req.documentTitle(), req.headerNote(), req.footerNote(),
                req.showTaxBreakdown() == null || req.showTaxBreakdown(),
                Boolean.TRUE.equals(req.defaultTemplate())));
    }

    static Map<String, Object> view(DocumentTemplate t) {
        return Map.of(
                "id", t.getId(),
                "docType", t.getDocType(),
                "name", t.getName(),
                "documentTitle", t.getDocumentTitle(),
                "headerNote", t.getHeaderNote() == null ? "" : t.getHeaderNote(),
                "footerNote", t.getFooterNote() == null ? "" : t.getFooterNote(),
                "showTaxBreakdown", t.isShowTaxBreakdown(),
                "defaultTemplate", t.isDefaultTemplate());
    }
}
