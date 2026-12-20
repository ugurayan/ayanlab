package com.ayanlab.crm.backend.dto;

import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.domain.DocumentLine;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/** Request and view records for the CRM REST API. */
public final class CrmDtos {

    private CrmDtos() {}

    public record CompanyRequest(String name, String tradingName, String phone, String mobile, String fax,
                                 String email, String website, String addressLine1, String addressLine2,
                                 String city, String state, String postalCode, String country, String taxId,
                                 Integer paymentDueDays, String description, String industry,
                                 Boolean publishToFeed, List<String> tags,
                                 String taxOffice, String facebookUrl, String xUsername, String linkedinUrl,
                                 String instagramUrl, BigDecimal geoLat, BigDecimal geoLng, String leadSource) {}

    public record ContactRequest(String firstName, String lastName, String jobTitle, String email, String mobile,
                                 String whatsapp, String workPhone, String fax, String website, String addressLine1,
                                 String city, String state, String postalCode, String country, String description,
                                 String externalId, Boolean starred, Integer paymentDueDays, UUID companyId,
                                 List<String> tags, String identityNumber, String taxOffice, String consentSource,
                                 LocalDate consentDate, String facebookUrl, String xUsername, String linkedinUrl,
                                 String instagramUrl, String gender, BigDecimal geoLat, BigDecimal geoLng,
                                 String leadSource) {}

    public record OpportunityRequest(String name, UUID companyId, UUID contactId, BigDecimal expectedAmount,
                                     String currency, String stage, LocalDate expectedCloseDate, String details,
                                     List<String> tags, LocalDate startDate) {}

    public record OpportunityStatusRequest(String status) {}

    public record StageRequest(String stage) {}

    public record ProductRequest(String sku, String name, String brand, String model, String measurementUnit,
                                 UUID categoryId, UUID imageAttachmentId, BigDecimal unitPrice, String currency,
                                 BigDecimal taxRate, String description, Boolean active, BigDecimal unitCost, String costCurrency) {}
    public record ProductCategoryRequest(String name) {}
    public record MessageRequest(List<UUID> recipientProfileIds, String subject, String body, UUID parentId) {}
    public record NotificationSettingRequest(Integer retentionDays) {}

    public record LineRequest(LineType lineType, UUID productId, String title, String description,
                              BigDecimal quantity, BigDecimal unitPrice, BigDecimal taxRate, Integer sortOrder) {}

    public record QuoteRequest(String subject, UUID companyId, UUID contactId, UUID opportunityId,
                               QuoteStatus status, Boolean pricesIncludeTax, DiscountType discountType,
                               BigDecimal discountValue, String currency, LocalDate validUntil,
                               List<LineRequest> lines, List<String> tags) {}

    public record OrderRequest(OrderDirection direction, OrderStatus status, UUID companyId, String currency,
                               LocalDate orderDate, LocalDate dueDate, String notes, List<LineRequest> lines,
                               List<String> tags, UUID contactId, UUID opportunityId, String openingText,
                               String closingText, LocalDate scheduledFulfillmentDate, String fulfillmentStage) {}

    public record StatusRequest(String status) {}

    /** A document header plus its priced lines. */
    public record DocumentDetail<T>(T document, List<DocumentLine> lines) {}

    public record NoteRequest(String body) {}

    public record ReminderRequest(String title, String details, Instant dueAt, RecordType recordType,
                                  UUID recordId, Boolean done) {}

    public record AttachmentView(UUID id, RecordType recordType, UUID recordId, String fileName,
                                 String contentType, long sizeBytes, Instant createdAt, UUID ownerProfileId) {}

    public record GranteeRef(GranteeType type, UUID id) {}

    public record AccessRequest(List<GranteeRef> editors, List<GranteeRef> readers, UUID ownerProfileId) {}

    public record GranteeView(GranteeType type, UUID id, String name) {}

    public record AccessView(UUID ownerProfileId, String ownerName, List<GranteeView> editors,
                             List<GranteeView> readers) {}

    public record DepartmentRequest(String name, String code) {}

    public record MemberRequest(UUID departmentId, String displayName, String jobTitle, Boolean active) {}

    public record AccessProfileRequest(String name, String description, List<String> modules) {}

    public record MemberAccessRequest(UUID accessProfileId) {}

    public record TagRequest(String name, String color) {}

    public record TagAssignRequest(List<String> tags) {}

    public record PreferencesRequest(Map<String, String> preferences) {}

    public record FeedbackRequest(String message) {}

    // ----- Teamgram parity: leads, tasks/activities, helpdesk, feed, contracts, forms, settings -----
    public record LeadRequest(String name, String companyName, String contactName, String email, String phone,
                              String source, String status, String rating, String industry, String region,
                              BigDecimal estimatedValue, String currency, String lossReason, UUID companyId,
                              String description) {}
    public record LeadStatusRequest(String status, String lossReason) {}
    public record ActivityRequest(String subject, String kind, String status, String notes,
                                  List<UUID> assigneeProfileIds, Instant scheduledStart, Boolean showTimeOfDay,
                                  Instant dueAt, String repeatRule, Integer durationMinutes,
                                  List<ActivityRelationRequest> relations, Boolean createSeparatePerRelation,
                                  List<ChecklistItemRequest> checklist, Boolean publishToFeed) {}
    public record ActivityRelationRequest(String relatedType, UUID relatedId) {}
    public record ChecklistItemRequest(String text, Boolean done) {}
    public record PersonalNoteRequest(String title, String body, String color, Boolean archived, Boolean pinned,
                                      java.time.Instant remindAt, List<String> labels, List<ChecklistItemRequest> checklist) {}
    public record TicketRequest(String subject, String description, String status, String priority, String source,
                                String type, String category, UUID companyId, UUID contactId,
                                UUID assigneeProfileId,
                                String requesterName, String requesterCompany, String requesterEmail,
                                String requesterPhone) {}
    /** A record picked in the composer: contact, company, attachment, quote, order, tag or task. */
    public record AttachmentRef(RecordType type, UUID id) {}

    public record PostRequest(String body, String relatedType, UUID relatedId, Boolean pinned,
                              List<AttachmentRef> attachments) {
        public PostRequest(String body, String relatedType, UUID relatedId, Boolean pinned) {
            this(body, relatedType, relatedId, pinned, List.of());
        }
    }
    public record CommentRequest(String body) {}
    public record ContractRequest(String title, String status, UUID companyId, UUID contactId, LocalDate startDate,
                                  LocalDate endDate, BigDecimal value, String currency, String notes) {}
    public record FormRequest(String name, String description, String category, String fieldsJson, Boolean published,
                              String approvalMode) {}
    public record FormSubmitRequest(String payloadJson) {}
    public record LookupRequest(String kind, String code, String label, Integer sortOrder, Boolean active) {}
    public record EmailTemplateRequest(String name, String subject, String body) {}
    public record WebhookRequest(String name, String url, String eventType, Boolean active) {}
    public record GoalRequest(String name, String metric, BigDecimal target, String period, Boolean active,
                              String scopeType, UUID scopeId, LocalDate startDate, String tagFilter, String tagMode) {}

    public record AddressRequest(AddressType addressType, String line1, String line2, String city, String state,
                                 String postalCode, String country, Boolean primaryAddress) {}
    public record ContactPointRequest(ContactPointChannel channel, String label, String value, String countryCode,
                                      String extension, Boolean primaryPoint) {}
    public record SpecialDateRequest(String label, LocalDate dateValue) {}
    public record RecordLinkRequest(RecordType targetType, UUID targetId, String role) {}
    public record FulfillmentRequest(LocalDate scheduledDate, String status, String notes) {}
    public record AutomationRequest(String name, String trigger, String conditionsJson, String actionsJson, Boolean active) {}
    public record InvoiceDraftRequest(DocumentType documentType, UUID documentId, String provider) {}
    public record ApprovalDecisionRequest(String decision, String comment) {}
}
