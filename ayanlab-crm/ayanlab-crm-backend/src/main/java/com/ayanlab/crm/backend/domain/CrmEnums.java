package com.ayanlab.crm.backend.domain;

/** Enumerations shared by CRM entities. Persisted as STRING. */
public final class CrmEnums {
    private CrmEnums() {}

    public enum RecordType { COMPANY, CONTACT, OPPORTUNITY, QUOTE, ORDER, PRODUCT, CONTRACT, TICKET, LEAD,
        ACTIVITY, TAG, ATTACHMENT, POST }
    public enum GranteeType { USER, DEPARTMENT, ALL }
    public enum AccessLevel { READER, EDITOR }
    public enum OpportunityStatus { OPEN, ON_HOLD, WON, LOST, ABANDONED, CANCELLED }
    public enum QuoteStatus { DRAFT, SENT, ACCEPTED, REJECTED, EXPIRED }
    public enum OrderDirection { CUSTOMER, SUPPLIER }
    public enum OrderStatus { NEW, CONFIRMED, SHIPPED, CLOSED, CANCELLED }
    public enum DiscountType { PERCENT, AMOUNT }
    public enum LineType { ITEM, TITLE }
    public enum DocumentType { QUOTE, ORDER }
    public enum AddressType { BUSINESS, HOME, DELIVERY, BILLING, OTHER }
    public enum ContactPointChannel { PHONE, MOBILE, WHATSAPP, FAX, EMAIL, WEBSITE, SOCIAL }
    public enum ApprovalStatus { PENDING, APPROVED, REJECTED }
}
