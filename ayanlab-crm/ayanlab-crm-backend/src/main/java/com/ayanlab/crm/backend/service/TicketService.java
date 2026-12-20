package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Ticket;
import com.ayanlab.crm.backend.dto.CrmDtos.TicketRequest;
import com.ayanlab.crm.backend.repository.TicketRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Helpdesk requests (Teamgram "Destek"): Inbox -> In progress -> Waiting -> Resolved -> Closed. */
@Service
@RequiredArgsConstructor
public class TicketService {

    static final Set<String> STATUSES = Set.of("INBOX", "IN_PROGRESS", "WAITING", "RESOLVED", "CLOSED");
    static final Set<String> PRIORITIES = Set.of("LOW", "NORMAL", "HIGH", "URGENT", "CRITICAL");

    private final TicketRepository tickets;
    private final NotificationService notifications;

    @Transactional(readOnly = true)
    public List<Ticket> list(CrmScope s, String status, String q) {
        String needle = normalizeQuery(q);
        return tickets.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(t -> status == null || status.isBlank() || status.equalsIgnoreCase(t.getStatus()))
                .filter(t -> needle.isEmpty() || contains(t.getSubject(), needle) || contains(t.getDescription(), needle))
                .toList();
    }

    @Transactional(readOnly = true)
    public Ticket get(CrmScope s, UUID id) {
        return load(s, id);
    }

    @Transactional
    public Ticket create(CrmScope s, TicketRequest r) {
        Ticket t = new Ticket();
        t.setOrgId(s.orgId());
        t.setOwnerProfileId(s.profileId());
        t.setCreatedBy(s.profileId());
        t.setUpdatedBy(s.profileId());
        apply(t, r);
        Ticket saved = tickets.save(t);
        notifyAssignee(s, saved, null);
        return saved;
    }

    @Transactional
    public Ticket update(CrmScope s, UUID id, TicketRequest r) {
        Ticket t = load(s, id);
        UUID previous = t.getAssigneeProfileId();
        apply(t, r);
        t.setUpdatedBy(s.profileId());
        Ticket saved = tickets.save(t);
        notifyAssignee(s, saved, previous);
        return saved;
    }

    @Transactional
    public Ticket setStatus(CrmScope s, UUID id, String status) {
        Ticket t = load(s, id);
        String next = required(status, "Status").toUpperCase();
        if (!STATUSES.contains(next)) throw new BadRequestException("Unknown ticket status: " + next);
        t.setStatus(next);
        t.setResolvedAt(next.equals("RESOLVED") || next.equals("CLOSED") ? Instant.now() : null);
        t.setUpdatedBy(s.profileId());
        return tickets.save(t);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        tickets.delete(load(s, id));
    }

    Ticket load(CrmScope s, UUID id) {
        return tickets.findById(id).filter(t -> t.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Ticket", "id", id));
    }

    private void apply(Ticket t, TicketRequest r) {
        t.setSubject(required(r.subject(), "Subject"));
        t.setDescription(trimOrNull(r.description()));
        String status = r.status() == null ? (t.getStatus() == null ? "INBOX" : t.getStatus()) : r.status().toUpperCase();
        if (!STATUSES.contains(status)) throw new BadRequestException("Unknown ticket status: " + status);
        t.setStatus(status);
        String priority = r.priority() == null ? (t.getPriority() == null ? "NORMAL" : t.getPriority()) : r.priority().toUpperCase();
        if (!PRIORITIES.contains(priority)) throw new BadRequestException("Unknown priority: " + priority);
        t.setPriority(priority);
        t.setSource(trimOrNull(r.source()));
        t.setType(trimOrNull(r.type()));
        t.setCategory(trimOrNull(r.category()));
        t.setCompanyId(r.companyId());
        t.setContactId(r.contactId());
        t.setAssigneeProfileId(r.assigneeProfileId());
        t.setRequesterName(trimOrNull(r.requesterName()));
        t.setRequesterCompany(trimOrNull(r.requesterCompany()));
        t.setRequesterEmail(trimOrNull(r.requesterEmail()));
        t.setRequesterPhone(trimOrNull(r.requesterPhone()));
    }

    /** Notifies a newly assigned member (not the caller, and not when the assignee did not change). */
    private void notifyAssignee(CrmScope s, Ticket t, UUID previous) {
        UUID assignee = t.getAssigneeProfileId();
        if (assignee == null || assignee.equals(s.profileId()) || assignee.equals(previous)) return;
        notifications.notify(s.orgId(), java.util.List.of(assignee), "TICKET",
                "Ticket assigned: " + t.getSubject(), t.getPriority() + " priority", "tickets");
    }
}
