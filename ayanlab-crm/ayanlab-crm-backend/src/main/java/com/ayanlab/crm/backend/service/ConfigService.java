package com.ayanlab.crm.backend.service;

import com.ayanlab.crm.backend.repository.MemberRepository;
import com.ayanlab.crm.backend.repository.DepartmentRepository;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.EmailTemplate;
import com.ayanlab.crm.backend.domain.Goal;
import com.ayanlab.crm.backend.domain.LookupValue;
import com.ayanlab.crm.backend.domain.Webhook;
import com.ayanlab.crm.backend.dto.CrmDtos.EmailTemplateRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.GoalRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.LookupRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.WebhookRequest;
import com.ayanlab.crm.backend.repository.EmailTemplateRepository;
import com.ayanlab.crm.backend.repository.GoalRepository;
import com.ayanlab.crm.backend.repository.LookupValueRepository;
import com.ayanlab.crm.backend.repository.WebhookRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/**
 * Control-panel configuration (Teamgram "Ayarlar"): lookups (industries, regions, relationship types,
 * lead sources, loss reasons, ticket sources/types/categories), e-mail templates, webhooks and goals.
 */
@Service
@RequiredArgsConstructor
public class ConfigService {

    /** Lookup kinds the UI can manage. */
    public static final Set<String> LOOKUP_KINDS = Set.of(
            "INDUSTRY", "REGION", "RELATIONSHIP_TYPE", "LEAD_SOURCE", "LOSS_REASON",
            "TICKET_SOURCE", "TICKET_TYPE", "TICKET_CATEGORY");
    static final Set<String> WEBHOOK_EVENTS = Set.of(
            "lead.created", "opportunity.won", "opportunity.lost", "quote.accepted", "order.created", "ticket.created");
    static final Set<String> GOAL_METRICS = Set.of("WON_VALUE", "WON_COUNT", "ACTIVITIES_DONE", "LEADS_CONVERTED");
    static final Set<String> GOAL_PERIODS = Set.of("MONTHLY", "QUARTERLY", "YEARLY");
    static final Set<String> GOAL_SCOPES = Set.of("COMPANY", "DEPARTMENT", "USER");

    private final LookupValueRepository lookups;
    private final EmailTemplateRepository emailTemplates;
    private final WebhookRepository webhooks;
    private final GoalRepository goals;
    private final DepartmentRepository departments;
    private final MemberRepository members;

    // ----- lookups -----

    @Transactional(readOnly = true)
    public List<LookupValue> lookups(CrmScope s, String kind) {
        String k = kind == null || kind.isBlank() ? null : normalizeKind(kind);
        return lookups.findByOrgIdOrderByKindAscSortOrderAsc(s.orgId()).stream()
                .filter(l -> k == null || k.equals(l.getKind())).toList();
    }

    @Transactional
    public LookupValue createLookup(CrmScope s, LookupRequest r) {
        LookupValue l = new LookupValue();
        l.setOrgId(s.orgId());
        l.setOwnerProfileId(s.profileId());
        l.setCreatedBy(s.profileId());
        l.setUpdatedBy(s.profileId());
        applyLookup(l, r);
        return lookups.save(l);
    }

    @Transactional
    public LookupValue updateLookup(CrmScope s, UUID id, LookupRequest r) {
        LookupValue l = loadLookup(s, id);
        applyLookup(l, r);
        l.setUpdatedBy(s.profileId());
        return lookups.save(l);
    }

    @Transactional
    public void deleteLookup(CrmScope s, UUID id) {
        lookups.delete(loadLookup(s, id));
    }

    private LookupValue loadLookup(CrmScope s, UUID id) {
        return lookups.findById(id).filter(l -> l.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Lookup", "id", id));
    }

    private void applyLookup(LookupValue l, LookupRequest r) {
        l.setKind(normalizeKind(required(r.kind(), "Lookup kind")));
        l.setCode(required(r.code(), "Code").toUpperCase().replaceAll("\\s+", "_"));
        l.setLabel(required(r.label(), "Label"));
        l.setSortOrder(r.sortOrder() == null ? 0 : r.sortOrder());
        l.setActive(r.active() == null || r.active());
    }

    private static String normalizeKind(String kind) {
        String k = kind.trim().toUpperCase();
        if (!LOOKUP_KINDS.contains(k)) throw new BadRequestException("Unknown lookup kind: " + k);
        return k;
    }

    // ----- e-mail templates -----

    @Transactional(readOnly = true)
    public List<EmailTemplate> emailTemplates(CrmScope s) {
        return emailTemplates.findByOrgIdOrderByUpdatedAtDesc(s.orgId());
    }

    @Transactional
    public EmailTemplate saveEmailTemplate(CrmScope s, UUID id, EmailTemplateRequest r) {
        EmailTemplate t = id == null ? newRow(s, new EmailTemplate()) : loadOwned(s, emailTemplates.findById(id), "E-mail template", id);
        t.setName(required(r.name(), "Template name"));
        t.setSubject(trimOrNull(r.subject()));
        t.setBody(trimOrNull(r.body()));
        t.setUpdatedBy(s.profileId());
        return emailTemplates.save(t);
    }

    @Transactional
    public void deleteEmailTemplate(CrmScope s, UUID id) {
        emailTemplates.delete(loadOwned(s, emailTemplates.findById(id), "E-mail template", id));
    }

    // ----- webhooks -----

    @Transactional(readOnly = true)
    public List<Webhook> webhooks(CrmScope s) {
        return webhooks.findByOrgIdOrderByUpdatedAtDesc(s.orgId());
    }

    @Transactional
    public Webhook saveWebhook(CrmScope s, UUID id, WebhookRequest r) {
        Webhook w = id == null ? newRow(s, new Webhook()) : loadOwned(s, webhooks.findById(id), "Webhook", id);
        String url = required(r.url(), "URL");
        if (!url.startsWith("https://") && !url.startsWith("http://")) throw new BadRequestException("URL must start with http:// or https://");
        String event = required(r.eventType(), "Event").toLowerCase();
        if (!WEBHOOK_EVENTS.contains(event)) throw new BadRequestException("Unknown event: " + event);
        w.setName(required(r.name(), "Name"));
        w.setUrl(url);
        w.setEventType(event);
        w.setActive(r.active() == null || r.active());
        w.setUpdatedBy(s.profileId());
        return webhooks.save(w);
    }

    @Transactional
    public void deleteWebhook(CrmScope s, UUID id) {
        webhooks.delete(loadOwned(s, webhooks.findById(id), "Webhook", id));
    }

    // ----- goals -----

    @Transactional(readOnly = true)
    public List<Goal> goals(CrmScope s) {
        return goals.findByOrgIdOrderByUpdatedAtDesc(s.orgId());
    }

    @Transactional
    public Goal saveGoal(CrmScope s, UUID id, GoalRequest r) {
        Goal g = id == null ? newRow(s, new Goal()) : loadOwned(s, goals.findById(id), "Goal", id);
        String metric = required(r.metric(), "Metric").toUpperCase();
        if (!GOAL_METRICS.contains(metric)) throw new BadRequestException("Unknown metric: " + metric);
        String period = required(r.period(), "Period").toUpperCase();
        if ("ANNUALLY".equals(period)) period = "YEARLY";
        if (!GOAL_PERIODS.contains(period)) throw new BadRequestException("Unknown period: " + period);
        if (r.target() == null || r.target().compareTo(BigDecimal.ZERO) < 0) throw new BadRequestException("Target must be zero or more");
        g.setName(required(r.name(), "Goal name"));
        g.setMetric(metric);
        g.setTarget(r.target());
        g.setPeriod(period);
        g.setActive(r.active() == null || r.active());
        // The scope is inferred from the chosen id: a department or a member of this organization; no id means the whole company.
        String scopeType = "COMPANY";
        UUID scopeId = null;
        if (r.scopeId() != null) {
            UUID candidate = r.scopeId();
            if (departments.findById(candidate).filter(d -> d.getOrgId().equals(s.orgId())).isPresent()) {
                scopeType = "DEPARTMENT";
            } else if (members.findById(candidate).filter(m -> m.getOrgId().equals(s.orgId())).isPresent()) {
                scopeType = "USER";
            } else {
                throw new BadRequestException("Goal scope must be a department or member of this organization");
            }
            scopeId = candidate;
        }
        if (!GOAL_SCOPES.contains(scopeType)) throw new BadRequestException("Unknown goal scope: " + scopeType);
        g.setScopeType(scopeType);
        g.setScopeId(scopeId);
        g.setStartDate(r.startDate() != null ? r.startDate() : java.time.LocalDate.now().withDayOfMonth(1));
        g.setTagFilter(trimOrNull(r.tagFilter()));
        String tagMode = r.tagMode() == null || r.tagMode().isBlank() ? "ALL" : r.tagMode().trim().toUpperCase();
        if (!Set.of("ANY", "ALL").contains(tagMode)) throw new BadRequestException("Tag mode must be ANY or ALL");
        g.setTagMode(tagMode);
        g.setUpdatedBy(s.profileId());
        return goals.save(g);
    }

    @Transactional
    public void deleteGoal(CrmScope s, UUID id) {
        goals.delete(loadOwned(s, goals.findById(id), "Goal", id));
    }

    // ----- helpers -----

    private static <T extends com.ayanlab.crm.backend.domain.CrmBaseEntity> T newRow(CrmScope s, T row) {
        row.setOrgId(s.orgId());
        row.setOwnerProfileId(s.profileId());
        row.setCreatedBy(s.profileId());
        row.setUpdatedBy(s.profileId());
        return row;
    }

    private static <T extends com.ayanlab.crm.backend.domain.CrmBaseEntity> T loadOwned(
            CrmScope s, java.util.Optional<T> found, String label, UUID id) {
        return found.filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException(label, "id", id));
    }
}
