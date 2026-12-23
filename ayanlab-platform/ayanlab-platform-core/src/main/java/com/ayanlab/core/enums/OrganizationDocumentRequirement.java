package com.ayanlab.core.enums;

/**
 * Documents an organisation must upload before an approver can approve it. The key is stored on the uploaded
 * file (CloudFile.entityName), so one organisation can have several files per key (re-uploads after a rejection).
 *
 * @createdDate 2026-12-21
 */
public enum OrganizationDocumentRequirement {
    EIN_LETTER(DocumentTypeEnum.PDF, "EIN confirmation letter (IRS CP 575 or 147C)", true),
    BUSINESS_LICENSE(DocumentTypeEnum.PDF, "Business license or registration certificate", true),
    OWNER_ID(DocumentTypeEnum.IMAGE, "Government photo ID of an owner or officer", true),
    SALES_TAX_CERTIFICATE(DocumentTypeEnum.PDF, "Sales tax registration certificate (optional)", false);

    private final DocumentTypeEnum documentType;
    private final String label;
    private final boolean required;

    OrganizationDocumentRequirement(DocumentTypeEnum documentType, String label, boolean required) {
        this.documentType = documentType;
        this.label = label;
        this.required = required;
    }

    public DocumentTypeEnum getDocumentType() { return documentType; }
    public String getLabel() { return label; }
    public boolean isRequired() { return required; }
}
