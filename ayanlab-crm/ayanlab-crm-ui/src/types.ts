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

export interface Company { id: string; name: string; email?: string; phone?: string; city?: string; country?: string; industry?: string; tags?: string[] }
export interface Contact { id: string; firstName: string; lastName: string; jobTitle?: string; email?: string; mobile?: string; companyId?: string; starred?: boolean; city?: string; country?: string }
export interface Opportunity { id: string; name: string; companyId?: string; contactId?: string; expectedAmount: number; currency: string; stage: string; status: string; probability: number; expectedCloseDate?: string; }
export interface Product { id: string; sku: string; name: string; unitPrice: number; currency: string; taxRate: number; active: boolean; description?: string }
export interface Quote { id: string; quoteNumber: string; subject: string; status: string; companyId?: string; total: number; subtotal: number; taxTotal: number; discountAmount: number; currency: string; validUntil?: string; }
export interface SalesOrder { id: string; orderNumber: string; direction: string; status: string; companyId?: string; total: number; currency: string; orderDate?: string; dueDate?: string; }
export interface Department { id: string; name: string; code?: string }
export interface Member { id: string; displayName: string; jobTitle?: string; departmentId?: string; active: boolean }
export interface Reminder { id: string; title: string; dueAt: string; done: boolean }
export interface Lead { id: string; name: string; companyName?: string; contactName?: string; email?: string; phone?: string; source?: string; status: string; rating?: string; industry?: string; region?: string; estimatedValue: number; currency: string; lossReason?: string; companyId?: string; description?: string }
export interface Activity { id: string; subject: string; kind: string; status: string; dueAt: string; assigneeProfileId?: string; notes?: string; durationMinutes?: number }
export interface Ticket { id: string; subject: string; description?: string; status: string; priority: string; source?: string; type?: string; category?: string; companyId?: string; contactId?: string; resolvedAt?: string; createdAt: string }
export interface FeedPost { id: string; body: string; authorProfileId: string; pinned: boolean; createdAt: string; commentCount: number; likeCount: number; likedByMe: boolean }
export interface FeedComment { id: string; body: string; authorProfileId: string; createdAt: string }
export interface Contract { id: string; title: string; status: string; companyId?: string; contactId?: string; startDate?: string; endDate?: string; value: number; currency: string; notes?: string }
export interface FormTemplate { id: string; name: string; description?: string; category?: string; fieldsJson: string; published: boolean }
export interface Lookup { id: string; kind: string; code: string; label: string; sortOrder: number; active: boolean }
export interface EmailTemplate { id: string; name: string; subject?: string; body?: string }
export interface Webhook { id: string; name: string; url: string; eventType: string; active: boolean }
export interface Goal { id: string; name: string; metric: string; target: number; period: string; active: boolean }
