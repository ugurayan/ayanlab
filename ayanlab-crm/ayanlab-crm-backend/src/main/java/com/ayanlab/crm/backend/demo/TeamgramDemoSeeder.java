package com.ayanlab.crm.backend.demo;

import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.repository.*;
import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.demo.DemoDataSeeder.*;

/**
 * Demo data for the Teamgram-parity screens: leads, activities, helpdesk, news feed, contracts,
 * forms, control-panel lookups, e-mail templates, webhooks and goals. Runs after {@link DemoDataSeeder}.
 */
@Slf4j
@Component
@Order(110)
@RequiredArgsConstructor
public class TeamgramDemoSeeder implements ApplicationRunner {

    private static final List<String> WIPE_ORDER = List.of(
            "FormSubmission", "FormTemplate", "PostLike", "PostComment", "Post", "Activity", "Ticket", "Lead",
            "Contract", "LookupValue", "EmailTemplate", "Webhook", "Goal");

    @Value("${crm.demo.reset-on-startup:true}")
    private boolean resetOnStartup;

    private final EntityManager em;
    private final CompanyRepository companies;
    private final ContactRepository contacts;
    private final OpportunityRepository opportunities;
    private final LeadRepository leads;
    private final ActivityRepository activities;
    private final TicketRepository tickets;
    private final PostRepository posts;
    private final PostCommentRepository comments;
    private final PostLikeRepository likes;
    private final ContractRepository contracts;
    private final FormTemplateRepository forms;
    private final FormSubmissionRepository submissions;
    private final LookupValueRepository lookups;
    private final EmailTemplateRepository emailTemplates;
    private final WebhookRepository webhooks;
    private final GoalRepository goals;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!resetOnStartup) return;
        for (String entity : WIPE_ORDER) {
            em.createQuery("delete from " + entity + " e where e.orgId = :org").setParameter("org", ORG_ID).executeUpdate();
        }
        seed();
        log.info("[TeamgramDemoSeeder] parity demo data loaded for org {}", ORG_ID);
    }

    private void seed() {
        List<Company> cs = companies.findByOrgIdOrderByNameAsc(ORG_ID);
        List<Contact> ct = contacts.findByOrgIdOrderByLastNameAscFirstNameAsc(ORG_ID);
        List<Opportunity> op = opportunities.findByOrgIdOrderByUpdatedAtDesc(ORG_ID);
        Company c0 = cs.get(0);
        Contact p0 = ct.get(0);

        // ----- lookups (control panel) -----
        lookup("INDUSTRY", "HVAC", "HVAC & Mechanical", 1);
        lookup("INDUSTRY", "ELECTRICAL", "Electrical Contracting", 2);
        lookup("INDUSTRY", "HEALTHCARE", "Healthcare Facilities", 3);
        lookup("INDUSTRY", "LOGISTICS", "Logistics & Fleet", 4);
        lookup("INDUSTRY", "PROPERTY", "Property Management", 5);
        lookup("REGION", "TX", "Texas", 1);
        lookup("REGION", "AZ", "Arizona", 2);
        lookup("REGION", "CA", "California", 3);
        lookup("REGION", "FL", "Florida", 4);
        lookup("RELATIONSHIP_TYPE", "CUSTOMER", "Customer", 1);
        lookup("RELATIONSHIP_TYPE", "PARTNER", "Partner", 2);
        lookup("RELATIONSHIP_TYPE", "VENDOR", "Vendor", 3);
        lookup("LEAD_SOURCE", "WEB_FORM", "Web form", 1);
        lookup("LEAD_SOURCE", "COLD_CALL", "Cold call", 2);
        lookup("LEAD_SOURCE", "REFERRAL", "Referral", 3);
        lookup("LEAD_SOURCE", "TRADE_SHOW", "Trade show", 4);
        lookup("LOSS_REASON", "PRICE", "Price too high", 1);
        lookup("LOSS_REASON", "NO_BUDGET", "No budget this quarter", 2);
        lookup("LOSS_REASON", "NO_RESPONSE", "No response", 3);
        lookup("TICKET_SOURCE", "EMAIL", "Email", 1);
        lookup("TICKET_SOURCE", "PHONE", "Phone", 2);
        lookup("TICKET_SOURCE", "PORTAL", "Customer portal", 3);
        lookup("TICKET_TYPE", "SERVICE", "Service request", 1);
        lookup("TICKET_TYPE", "BILLING", "Billing question", 2);
        lookup("TICKET_TYPE", "WARRANTY", "Warranty claim", 3);
        lookup("TICKET_CATEGORY", "SCHEDULING", "Scheduling", 1);
        lookup("TICKET_CATEGORY", "PARTS", "Parts & equipment", 2);
        lookup("TICKET_CATEGORY", "INVOICE", "Invoices", 3);

        // ----- leads (Müşteri adayları) -----
        lead("Dallas ISD facilities", "Dallas ISD", "Tomás Herrera", "tomas.herrera@dallasisd.example", "(214) 555-0141",
                "WEB_FORM", "NEW", "HOT", "Property Management", "TX", "42000", null);
        lead("Phoenix dental group", "Sonoran Dental Group", "Priya Shah", "priya@sonorandental.example", "(602) 555-0177",
                "REFERRAL", "CONTACTED", "WARM", "Healthcare Facilities", "AZ", "18500", null);
        lead("Austin warehouse retrofit", "Lone Star Cold Storage", "Greg Walsh", "gwalsh@lscold.example", "(512) 555-0193",
                "TRADE_SHOW", "QUALIFIED", "HOT", "Logistics & Fleet", "TX", "76000", c0.getId());
        lead("Miami condo HVAC", "Bayview Residences", "Lina Ortega", "lina@bayview.example", "(305) 555-0112",
                "COLD_CALL", "NEW", "COLD", "Property Management", "FL", "9800", null);
        lead("San Diego office panels", "Pacific Ridge Realty", "Owen Park", "owen@pacificridge.example", "(619) 555-0158",
                "WEB_FORM", "DISQUALIFIED", "COLD", "Property Management", "CA", "5000", null);

        // ----- activities (Aktiviteler) -----
        activity("Pricing call with facilities", "CALL", "OPEN", 1, c0.getId(), "COMPANY", 45, "Confirm the budget owner.");
        activity("Send reference list", "TASK", "OPEN", 3, null, null, null, null);
        activity("Site walk: cold rooms", "VISIT", "OPEN", 5, p0.getId(), "CONTACT", 90, "Bring the thermal camera.");
        activity("Quarterly review meeting", "MEETING", "OPEN", 7, c0.getId(), "COMPANY", 60, null);
        activity("Follow up on signed quote", "OTHER", "DONE", -2, c0.getId(), "COMPANY", null, "Thanked the client for the signature.");
        activity("Renewal reminder email", "OTHER", "OPEN", 14, null, null, null, null);

        // ----- helpdesk tickets (Destek) -----
        ticket("Rooftop unit short cycling", "Unit restarts every 4 minutes since Monday.", "IN_PROGRESS", "HIGH",
                "PHONE", "SERVICE", "SCHEDULING", c0.getId(), p0.getId());
        ticket("Duplicate invoice for March", "Client received the March invoice twice.", "INBOX", "NORMAL",
                "EMAIL", "BILLING", "INVOICE", c0.getId(), null);
        ticket("Panel replacement warranty", "Breaker panel failed inside warranty period.", "WAITING", "URGENT",
                "PORTAL", "WARRANTY", "PARTS", null, null);
        ticket("Access to chiller room", "Need a badge for the new technician.", "RESOLVED", "LOW",
                "EMAIL", "SERVICE", "SCHEDULING", null, null);

        // ----- news feed (Haber akışı) -----
        Post welcome = post("Welcome to the new CRM. Log every call and visit so the pipeline stays honest.", null, null, true, null);
        Post won = post("Panel upgrade at " + c0.getName() + " is signed. Kickoff next month.", "COMPANY", c0.getId(), false, null);
        Post tip = post("Reminder: quotes older than 30 days need a fresh price check before sending.", null, null, false, null);
        comment(won, "Great work, let's celebrate at the next sales review.");
        comment(won, "I'll book the kickoff crew this week.");
        comment(welcome, "Thanks, the activity list helps a lot.");
        like(welcome, ADMIN); like(welcome, MANAGER); like(welcome, REP);
        like(won, MANAGER); like(won, REP2);
        like(tip, VIEWER);

        // ----- contracts (Sözleşmeler) -----
        contract("Annual HVAC maintenance", "ACTIVE", c0.getId(), p0.getId(), LocalDate.now().minusMonths(3),
                LocalDate.now().plusMonths(9), "48000", "Quarterly tune-ups and priority dispatch.");
        contract("Rooftop service plan", "DRAFT", cs.get(Math.min(1, cs.size() - 1)).getId(), null, LocalDate.now(),
                LocalDate.now().plusYears(1), "17400", null);
        contract("Fleet charging depot maintenance", "EXPIRED", cs.get(Math.min(2, cs.size() - 1)).getId(), null,
                LocalDate.now().minusYears(1), LocalDate.now().minusDays(10), "22000", "Renewal pending.");

        // ----- forms (Formlar) -----
        FormTemplate blank = form("Blank form", "Start from an empty form.", "BLANK", "[]", false);
        FormTemplate visits = form("Customer visits", "Monitor the customers you visit and had a meeting with.", "GALLERY",
                "[{\"name\":\"customer\",\"label\":\"Customer\",\"type\":\"text\",\"required\":true},"
                        + "{\"name\":\"visitDate\",\"label\":\"Visit date\",\"type\":\"date\",\"required\":true},"
                        + "{\"name\":\"notes\",\"label\":\"Notes\",\"type\":\"textarea\"}]", true);
        FormTemplate vacation = form("Vacation request", "Keep better track of vacation requests.", "GALLERY",
                "[{\"name\":\"from\",\"label\":\"From\",\"type\":\"date\",\"required\":true},"
                        + "{\"name\":\"to\",\"label\":\"To\",\"type\":\"date\",\"required\":true},"
                        + "{\"name\":\"reason\",\"label\":\"Reason\",\"type\":\"textarea\"}]", true);
        form("Sales reports", "Get daily sales reports from multiple points of sale.", "GALLERY",
                "[{\"name\":\"store\",\"label\":\"Store\",\"type\":\"text\"},{\"name\":\"revenue\",\"label\":\"Revenue\",\"type\":\"number\"}]", false);
        submission(visits, "{\"customer\":\"Sinyal Elektronik\",\"visitDate\":\"" + LocalDate.now() + "\",\"notes\":\"Walked the panel room.\"}");
        submission(visits, "{\"customer\":\"Harbor Freight Partners\",\"visitDate\":\"" + LocalDate.now().minusDays(2) + "\",\"notes\":\"Discussed fleet charging.\"}");
        submission(vacation, "{\"from\":\"" + LocalDate.now().plusDays(10) + "\",\"to\":\"" + LocalDate.now().plusDays(14) + "\",\"reason\":\"Family trip\"}");

        // ----- e-mail templates & webhooks -----
        emailTemplate("Quote follow-up", "Your proposal from {{company}}",
                "Hi {{contact}},\n\nFollowing up on the quote we sent. Happy to walk through any line items.\n\nThanks,\n{{sender}}");
        emailTemplate("Renewal reminder", "Your agreement renews on {{date}}",
                "Hi {{contact}},\n\nYour service agreement renews on {{date}}. Reply to confirm or adjust scope.\n\n{{sender}}");
        webhook("Slack: won deals", "https://hooks.example.com/crm/won", "opportunity.won", true);
        webhook("Ticket intake", "https://hooks.example.com/crm/tickets", "ticket.created", false);

        // ----- goals (Hedefler) -----
        goal("Q-revenue: won value", "WON_VALUE", "250000", "QUARTERLY");
        goal("Deals won per month", "WON_COUNT", "6", "MONTHLY");
        goal("Activities completed per week", "ACTIVITIES_DONE", "25", "MONTHLY");
    }

    // ----- helpers -----

    private void lookup(String kind, String code, String label, int order) {
        LookupValue l = base(new LookupValue());
        l.setKind(kind);
        l.setCode(code);
        l.setLabel(label);
        l.setSortOrder(order);
        l.setActive(true);
        lookups.save(l);
    }

    private void lead(String name, String company, String contact, String email, String phone, String source, String status,
                      String rating, String industry, String region, String value, UUID companyId) {
        Lead l = base(new Lead());
        l.setName(name);
        l.setCompanyName(company);
        l.setContactName(contact);
        l.setEmail(email);
        l.setPhone(phone);
        l.setSource(source);
        l.setStatus(status);
        l.setRating(rating);
        l.setIndustry(industry);
        l.setRegion(region);
        l.setEstimatedValue(new BigDecimal(value));
        l.setCurrency("USD");
        l.setCompanyId(companyId);
        if ("DISQUALIFIED".equals(status)) l.setLossReason("NO_BUDGET");
        leads.save(l);
    }

    private void activity(String subject, String kind, String status, int daysFromNow, UUID relatedId, String relatedType,
                          Integer minutes, String notes) {
        Activity a = base(new Activity());
        a.setSubject(subject);
        a.setKind(kind);
        a.setStatus(status);
        a.setDueAt(Instant.now().plus(daysFromNow, ChronoUnit.DAYS));
        a.setScheduledStart(a.getDueAt());
        a.setRepeatRule("NONE");
        a.getAssigneeProfileIds().add(REP);
        if (relatedId != null && relatedType != null) {
            a.getRelations().add(new Activity.ActivityRelation(relatedType, relatedId));
        }
        a.setDurationMinutes(minutes);
        a.setNotes(notes);
        activities.save(a);
    }

    private void ticket(String subject, String description, String status, String priority, String source, String type,
                        String category, UUID companyId, UUID contactId) {
        Ticket t = base(new Ticket());
        t.setSubject(subject);
        t.setDescription(description);
        t.setStatus(status);
        t.setPriority(priority);
        t.setSource(source);
        t.setType(type);
        t.setCategory(category);
        t.setCompanyId(companyId);
        t.setContactId(contactId);
        t.setAssigneeProfileId(REP2);
        if ("RESOLVED".equals(status)) t.setResolvedAt(Instant.now().minus(1, ChronoUnit.DAYS));
        tickets.save(t);
    }

    private Post post(String body, String relatedType, UUID relatedId, boolean pinned, UUID author) {
        Post p = base(new Post());
        p.setBody(body);
        p.setAuthorProfileId(author != null ? author : ADMIN);
        p.setRelatedType(relatedType);
        p.setRelatedId(relatedId);
        p.setPinned(pinned);
        return posts.save(p);
    }

    private void comment(Post post, String body) {
        PostComment c = base(new PostComment());
        c.setPostId(post.getId());
        c.setBody(body);
        c.setAuthorProfileId(MANAGER);
        comments.save(c);
    }

    private void like(Post post, UUID profileId) {
        PostLike l = base(new PostLike());
        l.setPostId(post.getId());
        l.setProfileId(profileId);
        likes.save(l);
    }

    private void contract(String title, String status, UUID companyId, UUID contactId, LocalDate start, LocalDate end,
                          String value, String notes) {
        Contract c = base(new Contract());
        c.setTitle(title);
        c.setStatus(status);
        c.setCompanyId(companyId);
        c.setContactId(contactId);
        c.setStartDate(start);
        c.setEndDate(end);
        c.setValue(new BigDecimal(value));
        c.setCurrency("USD");
        c.setNotes(notes);
        contracts.save(c);
    }

    private FormTemplate form(String name, String description, String category, String fields, boolean published) {
        FormTemplate f = base(new FormTemplate());
        f.setName(name);
        f.setDescription(description);
        f.setCategory(category);
        f.setFieldsJson(fields);
        f.setPublished(published);
        return forms.save(f);
    }

    private void submission(FormTemplate form, String payload) {
        FormSubmission s = base(new FormSubmission());
        s.setFormId(form.getId());
        s.setPayloadJson(payload);
        s.setSubmittedByProfileId(REP);
        submissions.save(s);
    }

    private void emailTemplate(String name, String subject, String body) {
        EmailTemplate t = base(new EmailTemplate());
        t.setName(name);
        t.setSubject(subject);
        t.setBody(body);
        emailTemplates.save(t);
    }

    private void webhook(String name, String url, String event, boolean active) {
        Webhook w = base(new Webhook());
        w.setName(name);
        w.setUrl(url);
        w.setEventType(event);
        w.setActive(active);
        webhooks.save(w);
    }

    private void goal(String name, String metric, String target, String period) {
        Goal g = base(new Goal());
        g.setName(name);
        g.setMetric(metric);
        g.setTarget(new BigDecimal(target));
        g.setPeriod(period);
        g.setActive(true);
        goals.save(g);
    }

    /** Common tenant/owner/audit columns for demo rows. */
    private static <T extends CrmBaseEntity> T base(T row) {
        row.setOrgId(ORG_ID);
        row.setOwnerProfileId(ADMIN);
        row.setCreatedBy(ADMIN);
        row.setUpdatedBy(ADMIN);
        return row;
    }
}
