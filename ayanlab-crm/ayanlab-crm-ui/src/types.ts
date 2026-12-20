export interface Session {
  accessToken: string;
  refreshToken: string;
  userId: string;
  profileId: string;
  orgId: string;
  email: string;
  name: string;
  permissions: string[];
  roles: string[];
}

export interface Company { id: string; name: string; email?: string; phone?: string; city?: string; country?: string; industry?: string; tags?: string[]; taxId?: string; taxOffice?: string; paymentDueDays?: number; leadSource?: string; facebookUrl?: string; linkedinUrl?: string; instagramUrl?: string; xUsername?: string; geoLat?: number; geoLng?: number }
export interface Contact { id: string; firstName: string; lastName: string; jobTitle?: string; email?: string; mobile?: string; companyId?: string; starred?: boolean; city?: string; country?: string }
export interface Opportunity { id: string; name: string; companyId?: string; contactId?: string; expectedAmount: number; currency: string; stage: string; status: string; probability: number; expectedCloseDate?: string; }
export interface Product { id: string; sku?: string; name: string; brand?: string; model?: string; measurementUnit?: string; categoryId?: string; imageAttachmentId?: string; unitPrice: number; unitCost?: number; costCurrency?: string; currency: string; taxRate: number; active: boolean; description?: string }
export interface ProductCategory { id: string; name: string }
export interface Quote { id: string; quoteNumber: string; subject: string; status: string; companyId?: string; total: number; subtotal: number; taxTotal: number; discountAmount: number; currency: string; validUntil?: string; }
export interface SalesOrder { id: string; orderNumber: string; direction: string; status: string; companyId?: string; total: number; currency: string; orderDate?: string; dueDate?: string; }
export interface Department { id: string; name: string; code?: string }
export interface Member { id: string; profileId?: string; displayName: string; jobTitle?: string; departmentId?: string; active: boolean }
export interface Reminder { id: string; title: string; dueAt: string; done: boolean }
export interface Lead { id: string; name: string; companyName?: string; contactName?: string; email?: string; phone?: string; source?: string; status: string; rating?: string; industry?: string; region?: string; estimatedValue: number; currency: string; lossReason?: string; companyId?: string; description?: string }
export interface ActivityRelation { relatedType: string; relatedId: string }
export interface ChecklistItem { text: string; done: boolean }
export interface Activity { id: string; subject: string; kind: string; status: string; notes?: string; scheduledStart?: string; showTimeOfDay?: boolean; dueAt: string; repeatRule?: string; durationMinutes?: number; assigneeProfileIds: string[]; relations: ActivityRelation[]; checklist: ChecklistItem[]; publishedToFeed?: boolean }
export interface Ticket { id: string; subject: string; description?: string; status: string; priority: string; source?: string; type?: string; category?: string; companyId?: string; contactId?: string; resolvedAt?: string; createdAt: string; requesterName?: string; requesterCompany?: string; requesterEmail?: string; requesterPhone?: string }
export interface FeedAttachment { type: string; id: string; label: string }
export interface FeedPost { id: string; body: string; authorProfileId: string; pinned: boolean; createdAt: string; commentCount: number; likeCount: number; likedByMe: boolean ; attachments?: FeedAttachment[] }
export interface FeedComment { id: string; body: string; authorProfileId: string; createdAt: string }
export interface Contract { id: string; title: string; status: string; companyId?: string; contactId?: string; startDate?: string; endDate?: string; value: number; currency: string; notes?: string }
export interface FormTemplate { id: string; name: string; description?: string; category?: string; fieldsJson: string; published: boolean; approvalMode?: string }
export interface FormSubmission { id: string; payloadJson: string; approvalStatus?: string | null; submittedByProfileId?: string; createdAt: string }
export interface Address { id: string; addressType: string; line1: string; line2?: string; city?: string; state?: string; postalCode?: string; country?: string; primaryAddress: boolean }
export interface ContactPoint { id: string; channel: string; label?: string; value: string; countryCode?: string; extension?: string; primaryPoint: boolean }
export interface SpecialDate { id: string; label: string; dateValue: string }
export interface RecordLink { id: string; targetType: string; targetId: string; role?: string }
export interface OrderFulfillment { id: string; status: string; scheduledDate?: string; fulfilledAt?: string; notes?: string }
export interface InvoiceDraft { id: string; provider: string; status: string; total: number; currency: string; createdAt: string }
export interface AutomationRule { id: string; name: string; trigger: string; conditionsJson: string; actionsJson: string; active: boolean }
export interface Lookup { id: string; kind: string; code: string; label: string; sortOrder: number; active: boolean }
export interface EmailTemplate { id: string; name: string; subject?: string; body?: string }
export interface Webhook { id: string; name: string; url: string; eventType: string; active: boolean }
export interface Goal { id: string; name: string; metric: string; target: number; period: string; active: boolean; scopeType?: string; scopeId?: string; startDate?: string; tagFilter?: string; tagMode?: string }
export interface AppNotification { id: string; kind: string; title: string; body?: string; link?: string; expiresAt: string; readAt?: string; createdAt: string }
export interface InternalMessage { id: string; senderProfileId: string; recipientProfileId: string; subject?: string; body: string; parentId?: string; readAt?: string; createdAt: string }
export interface PersonalNote { id: string; title?: string; body?: string; color: string; archived: boolean; pinned: boolean; remindAt?: string; labels: string[]; checklist: ChecklistItem[]; updatedAt?: string; createdAt: string }
