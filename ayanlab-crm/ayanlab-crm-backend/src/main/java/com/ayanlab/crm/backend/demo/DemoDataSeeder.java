package com.ayanlab.crm.backend.demo;

import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.repository.*;
import com.ayanlab.crm.backend.service.*;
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
import java.util.Set;
import java.util.UUID;

/**
 * Resets the CRM demo organization on every backend start: all CRM rows of the demo org are deleted and the
 * demo dataset is recreated through the regular services (so totals, numbers and access rules are real).
 * The demo accounts themselves are published by the platform ({@code db/authz/crm.json}, {@code demo: true}).
 */
@Slf4j
@Component
@Order(100)
@RequiredArgsConstructor
public class DemoDataSeeder implements ApplicationRunner {

    /** Must match the platform catalog ({@code db/authz/crm.json}). */
    public static final UUID ORG_ID = UUID.fromString("38643f85-44f0-5cca-ae4d-2961a7e0294d");
    public static final UUID ADMIN = UUID.fromString("b572fc31-c0fb-54a4-b726-6095528f97ab");
    public static final UUID MANAGER = UUID.fromString("6dc318bb-0a82-571a-903b-f4376876ad97");
    public static final UUID REP = UUID.fromString("d0acab24-c4b4-59fb-8cfc-3e307bc82444");
    public static final UUID REP2 = UUID.fromString("24c521e8-8b62-5084-a60a-c5c031bb34c5");
    public static final UUID VIEWER = UUID.fromString("d9314777-47b9-567e-a803-cc9f183c1bad");

    private static final List<String> WIPE_ORDER = List.of(
            "Note", "Reminder", "Attachment", "AccessGrant", "RecordTag", "TagCatalog", "Feedback", "Preference",
            "DocumentLine", "SalesOrder", "Quote", "Opportunity", "Product", "Contact", "Company", "AccessProfile", "Member", "Department");

    @Value("${crm.demo.reset-on-startup:true}")
    private boolean resetOnStartup;

    private final EntityManager em;
    private final DepartmentRepository departments;
    private final MemberRepository members;
    private final NoteRepository notes;
    private final ReminderRepository reminders;
    private final ProductService productService;
    private final CompanyService companyService;
    private final ContactService contactService;
    private final OpportunityService opportunityService;
    private final QuoteService quoteService;
    private final OrderService orderService;
    private final AccessService accessService;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!resetOnStartup) {
            log.info("[CrmDemoDataSeeder] disabled by crm.demo.reset-on-startup=false");
            return;
        }
        for (String entity : WIPE_ORDER) {
            em.createQuery("delete from " + entity + " e where e.orgId = :org")
                    .setParameter("org", ORG_ID).executeUpdate();
        }
        seed();
        log.info("[CrmDemoDataSeeder] demo organization reset for org {}", ORG_ID);
    }

    private void seed() {
        CrmScope admin = new CrmScope(ORG_ID, ADMIN, Set.of("crm:departments:delete"));
        CrmScope manager = new CrmScope(ORG_ID, MANAGER, Set.of());
        CrmScope rep = new CrmScope(ORG_ID, REP, Set.of());
        CrmScope rep2 = new CrmScope(ORG_ID, REP2, Set.of());

        // ----- directory -----
        Department east = department("Sales East", "SE");
        Department west = department("Sales West", "SW");
        Department success = department("Customer Success", "CS");
        member(MANAGER, "Maya Chen", "Sales Manager", "manager@crm.test", east);
        member(REP, "Ryan Brooks", "Account Executive", "rep@crm.test", east);
        member(REP2, "Sofia Martinez", "Account Executive", "rep2@crm.test", west);
        member(VIEWER, "Sam Patel", "Customer Success Analyst", "viewer@crm.test", success);
        member(ADMIN, "Jordan Lee", "Operations Director", "admin@crm.test", null);

        // ----- products (US pricing) -----
        Product hvacTune = product(admin, "HVAC-001", "Commercial HVAC Tune-Up", "189.00", "8.25");
        Product rooftop = product(admin, "HVAC-002", "Rooftop Unit Service Plan (Annual)", "1450.00", "8.25");
        Product panel = product(admin, "ELC-010", "Electrical Panel Inspection", "240.00", "8.25");
        Product surge = product(admin, "ELC-020", "Surge Protector 40kA", "320.00", "8.25");
        Product heater = product(admin, "PLB-101", "Water Heater Replacement Labor", "650.00", "0");
        Product backflow = product(admin, "PLB-110", "Backflow Test & Certification", "135.00", "0");
        Product techHour = product(admin, "SUP-900", "Field Technician Hour", "95.00", "0");
        Product maintKit = product(admin, "SUP-950", "Preventive Maintenance Kit", "79.50", "8.25");

        // ----- companies & contacts -----
        Company brightline = company(rep, "Brightline Dental Group", "Austin", "TX", "78701", "+15125550140",
                "billing@brightlinedental.test", "Healthcare", "Enterprise", "Maintenance");
        Company cedar = company(rep, "Cedar Ridge Apartments LLC", "Denver", "CO", "80202", "+13035550177",
                "ops@cedarridge.test", "Real Estate", "Maintenance");
        Company harbor = company(rep2, "Harbor Logistics Inc.", "Oakland", "CA", "94607", "+15105550122",
                "fleet@harborlogistics.test", "Logistics", "Enterprise");
        Company summit = company(manager, "Summit Hotels Partners", "Phoenix", "AZ", "85004", "+16025550199",
                "facilities@summithotels.test", "Hospitality", "VIP", "Enterprise");
        Company greenway = company(admin, "Greenway Credit Union", "Columbus", "OH", "43215", "+16145550163",
                "branch.ops@greenway.test", "Financial Services", "Referral");
        Company northwind = company(rep2, "Northwind Foods Co.", "Seattle", "WA", "98101", "+12065550188",
                "plant@northwindfoods.test", "Food & Beverage", "Q4 push");
        Company supplier = company(manager, "Premier Parts Supply", "Chicago", "IL", "60607", "+13125550111",
                "sales@premierparts.test", "Distribution", "Supplier");

        Contact dana = contact(rep, "Dana", "Whitfield", "Facilities Director", "dana.whitfield@brightlinedental.test", "+15125550141", brightline, true, "VIP");
        Contact marcus = contact(rep, "Marcus", "Bell", "Property Manager", "marcus.bell@cedarridge.test", "+13035550178", cedar, false);
        Contact aiko = contact(rep2, "Aiko", "Tanaka", "Fleet Manager", "aiko.tanaka@harborlogistics.test", "+15105550123", harbor, true);
        Contact leo = contact(manager, "Leo", "Gardner", "VP Operations", "leo.gardner@summithotels.test", "+16025550200", summit, true, "VIP");
        Contact priya = contact(admin, "Priya", "Raman", "Branch Operations Lead", "priya.raman@greenway.test", "+16145550164", greenway, false);
        Contact ethan = contact(rep2, "Ethan", "Brooks", "Plant Engineer", "ethan.brooks@northwindfoods.test", "+12065550189", northwind, false);
        Contact nina = contact(manager, "Nina", "Okafor", "Procurement Lead", "nina.okafor@premierparts.test", "+13125550112", supplier, false);
        Contact owen = contact(rep, "Owen", "Kowalski", "Office Manager", "owen.k@brightlinedental.test", "+15125550142", brightline, false);
        Contact grace = contact(rep2, "Grace", "Lindqvist", "Asset Manager", "grace.l@cedarridge.test", "+13035550179", cedar, false);
        Contact tom = contact(viewerScope(), "Tom", "Harris", "Regional Manager", "tom.harris@greenway.test", "+16145550165", greenway, false);

        // ----- opportunities (pipeline) -----
        Opportunity hvacRenewal = opportunity(rep, "Brightline HVAC maintenance 2027", brightline, dana,
                "18500.00", "Proposal", LocalDate.now().plusDays(45), "Annual PM contract across 6 clinics", "Maintenance");
        Opportunity cedarRoof = opportunity(rep, "Cedar Ridge rooftop renewal", cedar, marcus,
                "42000.00", "Negotiation", LocalDate.now().plusDays(30), "Three rooftop units, service + parts", "Enterprise");
        opportunity(rep2, "Harbor fleet electrical audit", harbor, aiko, "9800.00", "Qualified",
                LocalDate.now().plusDays(60), "Charging depot electrical review", "Maintenance");
        Opportunity summitGen = opportunity(manager, "Summit Hotels generator service", summit, leo,
                "27400.00", "Closed Won", LocalDate.now().minusDays(5), "Two standby generators, 24-month plan", "VIP");
        opportunity(manager, "Greenway branch backflow program", greenway, priya, "6200.00", "Closed Lost",
                LocalDate.now().minusDays(12), "Lost to a regional competitor on price", null);
        opportunity(rep2, "Northwind cold-room maintenance", northwind, ethan, "14500.00", "Lead",
                LocalDate.now().plusDays(90), "Initial site visit requested", "Q4 push");
        opportunity(rep, "Brightline lighting retrofit", brightline, owen, "5000.00", "Lead",
                LocalDate.now().plusDays(120), null, null);

        // ----- quotes -----
        Quote quoteBrightline = quote(rep, "Brightline HVAC annual PM", brightline, dana, hvacRenewal, QuoteStatus.SENT,
                false, DiscountType.PERCENT, "5", List.of(
                        item(hvacTune, "6"), item(maintKit, "6"), title("Phase 2 — Rooftop inspection"), item(rooftop, "1")));
        Quote quoteSummit = quote(manager, "Summit generator service", summit, leo, summitGen, QuoteStatus.ACCEPTED,
                false, DiscountType.AMOUNT, "500", List.of(
                        item(panel, "2"), item(techHour, "16"), item(surge, "2")));
        quote(rep, "Cedar Ridge rooftop renewal", cedar, marcus, cedarRoof, QuoteStatus.DRAFT,
                true, DiscountType.PERCENT, "7.5", List.of(
                        item(rooftop, "3"), item(heater, "1"), item(techHour, "8")));
        quote(rep2, "Harbor electrical audit", harbor, aiko, null, QuoteStatus.REJECTED,
                false, DiscountType.PERCENT, "0", List.of(item(panel, "4"), item(backflow, "2")));

        // ----- orders -----
        DocumentDetail<SalesOrder> fromQuote = orderService.fromQuote(manager, quoteSummit.getId());
        orderService.create(rep2, new OrderRequest(OrderDirection.CUSTOMER, OrderStatus.CONFIRMED, greenway.getId(),
                "USD", LocalDate.now().minusDays(2), LocalDate.now().plusDays(14), "Quarterly backflow testing",
                List.of(item(backflow, "12")), List.of(), null, null, null, null, null, null));
        orderService.create(manager, new OrderRequest(OrderDirection.SUPPLIER, OrderStatus.CONFIRMED, supplier.getId(),
                "USD", LocalDate.now().minusDays(1), LocalDate.now().plusDays(7), "Parts restock for Q1 service calls",
                List.of(item(maintKit, "40")), List.of(), null, null, null, null, null, null));
        log.debug("demo order created from quote {}", fromQuote.document().getOrderNumber());

        // ----- access rights (Teamgram-style restrictions) -----
        accessService.replace(manager, RecordType.COMPANY, summit.getId(), new AccessRequest(
                List.of(new GranteeRef(GranteeType.USER, MANAGER)),
                List.of(new GranteeRef(GranteeType.DEPARTMENT, east.getId())), MANAGER));
        accessService.replace(rep, RecordType.OPPORTUNITY, cedarRoof.getId(), new AccessRequest(
                List.of(new GranteeRef(GranteeType.USER, REP)),
                List.of(new GranteeRef(GranteeType.DEPARTMENT, west.getId())), REP));
        accessService.replace(admin, RecordType.COMPANY, greenway.getId(), new AccessRequest(
                List.of(new GranteeRef(GranteeType.USER, ADMIN)),
                List.of(new GranteeRef(GranteeType.ALL, null)), ADMIN));

        // ----- notes & reminders -----
        note(rep, RecordType.COMPANY, brightline.getId(), "Walked the Austin clinic with Dana. Wants a single invoice per quarter.");
        note(rep, RecordType.OPPORTUNITY, hvacRenewal.getId(), "Proposal v2 sent. Waiting on facilities budget sign-off.");
        note(rep, RecordType.QUOTE, quoteBrightline.getId(), "Quote sent via email; follow up Thursday.");
        note(rep2, RecordType.COMPANY, harbor.getId(), "Fleet has 38 vans; charging depot is the priority.");
        note(manager, RecordType.OPPORTUNITY, summitGen.getId(), "Signed. Kickoff scheduled for next month.");
        note(manager, RecordType.CONTACT, leo.getId(), "Prefers phone calls before 10am Arizona time.");
        note(admin, RecordType.COMPANY, greenway.getId(), "Quarterly review on the calendar; keep pricing transparent.");
        note(rep2, RecordType.CONTACT, ethan.getId(), "Requested a site walk for the cold rooms.");

        reminder(rep, "Call Dana about the PM budget", "Confirm facilities budget owner", 1, RecordType.OPPORTUNITY, hvacRenewal.getId());
        reminder(rep, "Send Cedar Ridge revised rooftop pricing", null, 2, RecordType.OPPORTUNITY, cedarRoof.getId());
        reminder(rep2, "Schedule Northwind site walk", null, 4, RecordType.CONTACT, ethan.getId());
        reminder(manager, "Quarterly pipeline review", "Team call with Sales East and West", 6, null, null);
        reminder(admin, "Renew Greenway vendor agreement", null, 20, RecordType.COMPANY, greenway.getId());
    }

    // ----- helpers -----

    private static CrmScope viewerScope() {
        return new CrmScope(ORG_ID, VIEWER, Set.of());
    }

    private Department department(String name, String code) {
        Department d = new Department();
        d.setOrgId(ORG_ID);
        d.setOwnerProfileId(ADMIN);
        d.setName(name);
        d.setCode(code);
        return departments.save(d);
    }

    private void member(UUID profileId, String name, String title, String email, Department dept) {
        Member m = new Member();
        m.setOrgId(ORG_ID);
        m.setOwnerProfileId(profileId);
        m.setProfileId(profileId);
        m.setDisplayName(name);
        m.setJobTitle(title);
        m.setEmail(email);
        m.setDepartmentId(dept == null ? null : dept.getId());
        m.setActive(true);
        members.save(m);
    }

    private Product product(CrmScope s, String sku, String name, String price, String tax) {
        return productService.create(s, new ProductRequest(sku, name, null, null, "pcs", null, null,
                new BigDecimal(price), "USD", new BigDecimal(tax), null, true, null, null));
    }

    private Company company(CrmScope s, String name, String city, String state, String zip, String phone,
                            String email, String industry, String... tags) {
        CompanyRequest r = new CompanyRequest(name, null, phone, null, null, email, null,
                "100 Main Street", null, city, state, zip, "US", null, 30, null, industry, true, List.of(tags),
                null, null, null, null, null, null, null, null);
        return companyService.create(s, r);
    }

    private Contact contact(CrmScope s, String first, String last, String title, String email, String mobile,
                            Company company, boolean starred, String... tags) {
        ContactRequest r = new ContactRequest(first, last, title, email, mobile, null, null, null, null, null,
                null, null, null, "US", null, null, starred, null, company.getId(), List.of(tags),
                null, null, null, null, null, null, null, null, null, null, null, null);
        return contactService.create(s, r);
    }

    private Opportunity opportunity(CrmScope s, String name, Company company, Contact contact, String amount,
                                    String stage, LocalDate close, String details, String tag) {
        OpportunityRequest r = new OpportunityRequest(name, company.getId(), contact.getId(),
                new BigDecimal(amount), "USD", stage, close, details, tag == null ? List.of() : List.of(tag), null);
        return opportunityService.create(s, r);
    }

    private static LineRequest item(Product p, String qty) {
        return new LineRequest(LineType.ITEM, p.getId(), p.getName(), null, new BigDecimal(qty),
                p.getUnitPrice(), p.getTaxRate(), null);
    }

    private static LineRequest title(String text) {
        return new LineRequest(LineType.TITLE, null, text, null, null, null, null, null);
    }

    private Quote quote(CrmScope s, String subject, Company company, Contact contact, Opportunity opp,
                        QuoteStatus status, boolean inclTax, DiscountType type, String discount,
                        List<LineRequest> lines) {
        QuoteRequest r = new QuoteRequest(subject, company.getId(), contact.getId(),
                opp == null ? null : opp.getId(), status, inclTax, type, new BigDecimal(discount), "USD",
                LocalDate.now().plusDays(30), lines, List.of());
        return quoteService.create(s, r).document();
    }

    private void note(CrmScope s, RecordType type, UUID recordId, String body) {
        Note n = new Note();
        n.setOrgId(ORG_ID);
        n.setOwnerProfileId(s.profileId());
        n.setCreatedBy(s.profileId());
        n.setUpdatedBy(s.profileId());
        n.setRecordType(type);
        n.setRecordId(recordId);
        n.setBody(body);
        notes.save(n);
    }

    private void reminder(CrmScope s, String title, String details, int daysFromNow, RecordType type, UUID recordId) {
        Reminder r = new Reminder();
        r.setOrgId(ORG_ID);
        r.setOwnerProfileId(s.profileId());
        r.setCreatedBy(s.profileId());
        r.setUpdatedBy(s.profileId());
        r.setTitle(title);
        r.setDetails(details);
        r.setDueAt(Instant.now().plus(daysFromNow, ChronoUnit.DAYS));
        r.setRecordType(type);
        r.setRecordId(recordId);
        r.setDone(false);
        reminders.save(r);
    }
}
