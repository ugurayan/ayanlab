package com.ayanlab.crm.backend.domain;

/** Enumerations shared by CRM entities. Persisted as STRING. */
public final class CrmEnums {
    private CrmEnums() {}

    public enum RecordType { COMPANY, CONTACT, OPPORTUNITY, QUOTE, ORDER, PRODUCT }
    public enum GranteeType { USER, DEPARTMENT, ALL }
    public enum AccessLevel { READER, EDITOR }
    public enum OpportunityStatus { OPEN, WON, LOST }
    public enum QuoteStatus { DRAFT, SENT, ACCEPTED, REJECTED, EXPIRED }
    public enum OrderDirection { CUSTOMER, SUPPLIER }
    public enum OrderStatus { NEW, CONFIRMED, SHIPPED, CLOSED, CANCELLED }
    public enum DiscountType { PERCENT, AMOUNT }
    public enum LineType { ITEM, TITLE }
    public enum DocumentType { QUOTE, ORDER }
}
