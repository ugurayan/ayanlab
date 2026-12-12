package com.ayanlab.crm.backend.service;

import com.ayanlab.crm.backend.domain.CrmEnums.DocumentType;
import com.ayanlab.crm.backend.domain.CrmEnums.LineType;
import com.ayanlab.crm.backend.domain.DocumentLine;
import com.ayanlab.crm.backend.dto.CrmDtos.LineRequest;
import com.ayanlab.crm.backend.repository.DocumentLineRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

/** Persists the priced lines of quotes and orders. */
@Component
@RequiredArgsConstructor
public class DocumentLineStore {

    private final DocumentLineRepository lines;

    public List<DocumentLine> load(DocumentType type, UUID documentId) {
        return lines.findByDocumentTypeAndDocumentIdOrderBySortOrderAsc(type, documentId);
    }

    @Transactional
    public void replace(CrmScope s, DocumentType type, UUID documentId, List<LineRequest> requests,
                        DocumentCalculator.Totals totals) {
        lines.deleteByDocumentTypeAndDocumentId(type, documentId);
        if (requests == null) return;
        for (int i = 0; i < requests.size(); i++) {
            LineRequest r = requests.get(i);
            DocumentCalculator.LineCalc calc = totals.lines().get(i);
            DocumentLine line = new DocumentLine();
            line.setOrgId(s.orgId());
            line.setOwnerProfileId(s.profileId());
            line.setDocumentType(type);
            line.setDocumentId(documentId);
            line.setLineType(r.lineType() == null ? LineType.ITEM : r.lineType());
            line.setProductId(r.productId());
            line.setTitle(CrmValidation.trimOrNull(r.title()));
            line.setDescription(CrmValidation.trimOrNull(r.description()));
            line.setQuantity(CrmValidation.nz(r.quantity(), BigDecimal.ONE));
            line.setUnitPrice(CrmValidation.nz(r.unitPrice(), BigDecimal.ZERO));
            line.setTaxRate(CrmValidation.nz(r.taxRate(), BigDecimal.ZERO));
            line.setNetAmount(calc.net());
            line.setTaxAmount(calc.tax());
            line.setLineTotal(calc.gross());
            line.setSortOrder(r.sortOrder() != null ? r.sortOrder() : i);
            lines.save(line);
        }
    }

    /** Copies every line of one document to another (quote → order). Totals are copied by the caller. */
    @Transactional
    public void copy(CrmScope s, DocumentType fromType, UUID fromId, DocumentType toType, UUID toId) {
        lines.deleteByDocumentTypeAndDocumentId(toType, toId);
        for (DocumentLine src : load(fromType, fromId)) {
            DocumentLine line = new DocumentLine();
            line.setOrgId(s.orgId());
            line.setOwnerProfileId(s.profileId());
            line.setDocumentType(toType);
            line.setDocumentId(toId);
            line.setLineType(src.getLineType());
            line.setProductId(src.getProductId());
            line.setTitle(src.getTitle());
            line.setDescription(src.getDescription());
            line.setQuantity(src.getQuantity());
            line.setUnitPrice(src.getUnitPrice());
            line.setTaxRate(src.getTaxRate());
            line.setNetAmount(src.getNetAmount());
            line.setTaxAmount(src.getTaxAmount());
            line.setLineTotal(src.getLineTotal());
            line.setSortOrder(src.getSortOrder());
            lines.save(line);
        }
    }
}
