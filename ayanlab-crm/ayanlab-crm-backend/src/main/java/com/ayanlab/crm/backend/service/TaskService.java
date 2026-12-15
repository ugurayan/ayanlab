package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Activity;
import com.ayanlab.crm.backend.domain.Activity.ActivityRelation;
import com.ayanlab.crm.backend.domain.Activity.ChecklistItem;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.dto.CrmDtos.ActivityRelationRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.ActivityRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.ChecklistItemRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.PostRequest;
import com.ayanlab.crm.backend.repository.ActivityRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/**
 * Activities (Teamgram "Activities"): typed tasks with assignees, a planned start, a due date,
 * a repeat rule, record relations, a checklist and an optional news-feed post.
 */
@Service
@RequiredArgsConstructor
public class TaskService {

    static final Set<String> KINDS = Set.of("TASK", "CALL", "MEETING", "VISIT", "EVENT", "OTHER");
    /** Codes from the first release, accepted on write and mapped to the current set. */
    static final java.util.Map<String, String> LEGACY_KINDS = java.util.Map.of("TODO", "TASK", "EMAIL", "OTHER");
    static final Set<String> STATUSES = Set.of("OPEN", "DONE");
    static final Set<String> REPEATS = Set.of("NONE", "DAILY", "WEEKLY", "MONTHLY", "YEARLY");

    private final ActivityRepository activities;
    private final RecordLookup lookup;
    private final AccessService access;
    private final FeedService feed;
    private final NotificationService notifications;

    /** scope: "mine" (assigned to me, default), "all", "done". */
    @Transactional(readOnly = true)
    public List<Activity> list(CrmScope s, String scope, String kind, String q) {
        String needle = normalizeQuery(q);
        String mode = scope == null || scope.isBlank() ? "mine" : scope;
        return activities.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(a -> switch (mode) {
                    case "done" -> "DONE".equals(a.getStatus());
                    case "all" -> true;
                    default -> "OPEN".equals(a.getStatus())
                            && (a.getAssigneeProfileIds().isEmpty() || a.getAssigneeProfileIds().contains(s.profileId()));
                })
                .filter(a -> kind == null || kind.isBlank() || kind.equalsIgnoreCase(a.getKind()))
                .filter(a -> needle.isEmpty() || contains(a.getSubject(), needle))
                .toList();
    }

    /**
     * Creates the activity. When "create separate activities for each primary relation" is set and
     * there are several relations, one activity is created per relation; otherwise one activity
     * carries all relations.
     */
    @Transactional
    public List<Activity> create(CrmScope s, ActivityRequest r) {
        List<ActivityRelation> relations = relations(s, r.relations());
        List<Activity> created = new ArrayList<>();
        if (Boolean.TRUE.equals(r.createSeparatePerRelation()) && relations.size() > 1) {
            for (ActivityRelation rel : relations) {
                created.add(save(s, r, List.of(rel)));
            }
        } else {
            created.add(save(s, r, relations));
        }
        return created;
    }

    @Transactional
    public Activity update(CrmScope s, UUID id, ActivityRequest r) {
        Activity a = load(s, id);
        apply(a, r, s, relations(s, r.relations()));
        a.setUpdatedBy(s.profileId());
        return activities.save(a);
    }

    @Transactional
    public Activity setStatus(CrmScope s, UUID id, String status) {
        Activity a = load(s, id);
        String next = required(status, "Status").toUpperCase(Locale.ROOT);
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

    private Activity save(CrmScope s, ActivityRequest r, List<ActivityRelation> relations) {
        Activity a = new Activity();
        a.setOrgId(s.orgId());
        a.setOwnerProfileId(s.profileId());
        a.setCreatedBy(s.profileId());
        a.setUpdatedBy(s.profileId());
        apply(a, r, s, relations);
        Activity saved = activities.save(a);
        if (Boolean.TRUE.equals(r.publishToFeed())) {
            publish(s, saved);
        }
        // Tell the other assignees they have a new activity.
        java.util.Set<UUID> others = new LinkedHashSet<>(saved.getAssigneeProfileIds());
        others.remove(s.profileId());
        notifications.notify(s.orgId(), others, "ACTIVITY", "New activity: " + saved.getSubject(),
                saved.getKind() + (saved.getDueAt() == null ? "" : " · due " + saved.getDueAt().toString().substring(0, 10)),
                "activities");
        return saved;
    }

    private void apply(Activity a, ActivityRequest r, CrmScope s, List<ActivityRelation> relations) {
        a.setSubject(required(r.subject(), "Subject"));
        a.setKind(kind(r.kind()));

        String status = r.status() == null ? (a.getStatus() == null ? "OPEN" : a.getStatus()) : r.status().toUpperCase(Locale.ROOT);
        if (!STATUSES.contains(status)) throw new BadRequestException("Unknown activity status: " + status);
        a.setStatus(status);

        a.setNotes(trimOrNull(r.notes()));
        a.setScheduledStart(r.scheduledStart());
        a.setShowTimeOfDay(Boolean.TRUE.equals(r.showTimeOfDay()));
        a.setDueAt(r.dueAt() != null ? r.dueAt() : (r.scheduledStart() != null ? r.scheduledStart() : Instant.now()));
        a.setRepeatRule(repeat(r.repeatRule()));
        a.setDurationMinutes(r.durationMinutes());

        // Blank assignees default to the caller, as before.
        Set<UUID> assignees = new LinkedHashSet<>();
        if (r.assigneeProfileIds() != null) r.assigneeProfileIds().stream().filter(java.util.Objects::nonNull).forEach(assignees::add);
        if (assignees.isEmpty()) assignees.add(s.profileId());
        a.getAssigneeProfileIds().clear();
        a.getAssigneeProfileIds().addAll(assignees);

        a.getRelations().clear();
        a.getRelations().addAll(relations);

        a.getChecklist().clear();
        for (ChecklistItem item : checklist(r.checklist())) a.getChecklist().add(item);

        if (r.publishToFeed() != null) a.setPublishedToFeed(r.publishToFeed());
    }

    /** Checks each relation against the caller's view access, so an activity cannot link to a hidden record. */
    private List<ActivityRelation> relations(CrmScope s, List<ActivityRelationRequest> requests) {
        List<ActivityRelation> out = new ArrayList<>();
        if (requests == null) return out;
        for (ActivityRelationRequest rq : requests) {
            if (rq == null || rq.relatedId() == null) continue;
            RecordType type = recordType(rq.relatedType());
            access.requireView(s, type, rq.relatedId(), lookup.ownerOf(s, type, rq.relatedId()));
            out.add(new ActivityRelation(type.name(), rq.relatedId()));
        }
        return out;
    }

    private static RecordType recordType(String raw) {
        try {
            return RecordType.valueOf(required(raw, "Relation type").toUpperCase(Locale.ROOT));
        } catch (IllegalArgumentException e) {
            throw new BadRequestException("Unknown relation type: " + raw);
        }
    }

    private static String kind(String raw) {
        String kind = required(raw, "Activity type").toUpperCase(Locale.ROOT);
        kind = LEGACY_KINDS.getOrDefault(kind, kind);
        if (!KINDS.contains(kind)) throw new BadRequestException("Unknown activity type: " + kind);
        return kind;
    }

    private static String repeat(String raw) {
        if (raw == null || raw.isBlank()) return "NONE";
        String rule = raw.trim().toUpperCase(Locale.ROOT);
        if (!REPEATS.contains(rule)) throw new BadRequestException("Unknown repeat rule: " + rule);
        return rule;
    }

    private static List<ChecklistItem> checklist(List<ChecklistItemRequest> requests) {
        List<ChecklistItem> out = new ArrayList<>();
        if (requests == null) return out;
        for (ChecklistItemRequest rq : requests) {
            if (rq == null || rq.text() == null || rq.text().isBlank()) continue;
            out.add(new ChecklistItem(trimOrNull(rq.text()), Boolean.TRUE.equals(rq.done())));
        }
        return out;
    }

    /** Publishes a news-feed post linked to the activity's first relation. */
    private void publish(CrmScope s, Activity a) {
        String body = "Activity (" + a.getKind() + "): " + a.getSubject()
                + (a.getNotes() == null ? "" : "\n" + a.getNotes());
        ActivityRelation first = a.getRelations().isEmpty() ? null : a.getRelations().get(0);
        feed.create(s, new PostRequest(body, first == null ? null : first.getRelatedType(),
                first == null ? null : first.getRelatedId(), false));
    }
}
