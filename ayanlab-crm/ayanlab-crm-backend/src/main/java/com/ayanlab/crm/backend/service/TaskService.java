package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Activity;
import com.ayanlab.crm.backend.dto.CrmDtos.ActivityRequest;
import com.ayanlab.crm.backend.repository.ActivityRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Activities (Teamgram "Aktiviteler"): calls, to-dos, visits, meetings and emails with due dates. */
@Service
@RequiredArgsConstructor
public class TaskService {

    static final Set<String> KINDS = Set.of("CALL", "TODO", "VISIT", "MEETING", "EMAIL");
    static final Set<String> STATUSES = Set.of("OPEN", "DONE");

    private final ActivityRepository activities;

    /** scope: "mine" (assigned to me, default), "all", "done". */
    @Transactional(readOnly = true)
    public List<Activity> list(CrmScope s, String scope, String kind, String q) {
        String needle = normalizeQuery(q);
        String mode = scope == null || scope.isBlank() ? "mine" : scope;
        return activities.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(a -> switch (mode) {
                    case "done" -> "DONE".equals(a.getStatus());
                    case "all" -> true;
                    default -> "OPEN".equals(a.getStatus()) && (a.getAssigneeProfileId() == null
                            || a.getAssigneeProfileId().equals(s.profileId()));
                })
                .filter(a -> kind == null || kind.isBlank() || kind.equalsIgnoreCase(a.getKind()))
                .filter(a -> needle.isEmpty() || contains(a.getSubject(), needle))
                .toList();
    }

    @Transactional
    public Activity create(CrmScope s, ActivityRequest r) {
        Activity a = new Activity();
        a.setOrgId(s.orgId());
        a.setOwnerProfileId(s.profileId());
        a.setCreatedBy(s.profileId());
        a.setUpdatedBy(s.profileId());
        apply(a, r, s);
        return activities.save(a);
    }

    @Transactional
    public Activity update(CrmScope s, UUID id, ActivityRequest r) {
        Activity a = load(s, id);
        apply(a, r, s);
        a.setUpdatedBy(s.profileId());
        return activities.save(a);
    }

    @Transactional
    public Activity setStatus(CrmScope s, UUID id, String status) {
        Activity a = load(s, id);
        String next = required(status, "Status").toUpperCase();
        if (!STATUSES.contains(next)) throw new BadRequestException("Unknown activity status: " + next);
        a.setStatus(next);
        a.setUpdatedBy(s.profileId());
        return activities.save(a);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        activities.delete(load(s, id));
    }

    Activity load(CrmScope s, UUID id) {
        return activities.findById(id).filter(a -> a.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Activity", "id", id));
    }

    private void apply(Activity a, ActivityRequest r, CrmScope s) {
        a.setSubject(required(r.subject(), "Subject"));
        String kind = required(r.kind(), "Kind").toUpperCase();
        if (!KINDS.contains(kind)) throw new BadRequestException("Unknown activity kind: " + kind);
        a.setKind(kind);
        String status = r.status() == null ? (a.getStatus() == null ? "OPEN" : a.getStatus()) : r.status().toUpperCase();
        if (!STATUSES.contains(status)) throw new BadRequestException("Unknown activity status: " + status);
        a.setStatus(status);
        a.setDueAt(r.dueAt() != null ? r.dueAt() : (a.getDueAt() != null ? a.getDueAt() : Instant.now()));
        a.setAssigneeProfileId(r.assigneeProfileId() != null ? r.assigneeProfileId() : s.profileId());
        a.setRelatedType(trimOrNull(r.relatedType()));
        a.setRelatedId(r.relatedId());
        a.setDurationMinutes(r.durationMinutes());
        a.setNotes(trimOrNull(r.notes()));
    }
}
