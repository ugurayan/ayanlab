package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Activity.ChecklistItem;
import com.ayanlab.crm.backend.domain.PersonalNote;
import com.ayanlab.crm.backend.dto.CrmDtos.ChecklistItemRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.PersonalNoteRequest;
import com.ayanlab.crm.backend.repository.PersonalNoteRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Personal notes board. Every note belongs to its owner; nobody else can read or change it. */
@Service
@RequiredArgsConstructor
public class PersonalNoteService {

    static final Set<String> COLORS = Set.of("default", "red", "orange", "yellow", "green", "teal", "blue", "purple", "pink", "gray");

    private final PersonalNoteRepository notes;

    /**
     * folder: "notes" (default, not archived), "archive", "reminders" (notes with a reminder, not archived),
     * "label:<name>" for one label, or "all" for everything including archived notes.
     */
    @Transactional(readOnly = true)
    public List<PersonalNote> list(CrmScope s, String folder) {
        String f = folder == null || folder.isBlank() ? "notes" : folder.trim();
        List<PersonalNote> all = new ArrayList<>(notes.findByOrgIdAndOwnerProfileId(s.orgId(), s.profileId()));
        all.sort(Comparator.comparing((PersonalNote n) -> Boolean.TRUE.equals(n.getPinned())).reversed()
                .thenComparing(n -> n.getUpdatedAt() == null ? n.getCreatedAt() : n.getUpdatedAt(), Comparator.reverseOrder()));
        return all.stream().filter(n -> matches(n, f)).toList();
    }

    private static boolean matches(PersonalNote n, String folder) {
        if (folder.equals("all")) return true;
        boolean archived = Boolean.TRUE.equals(n.getArchived());
        if (folder.equals("archive")) return archived;
        if (archived) return false;
        if (folder.equals("reminders")) return n.getRemindAt() != null;
        if (folder.startsWith("label:")) {
            String label = folder.substring("label:".length()).toLowerCase(Locale.ROOT);
            return n.getLabels().stream().anyMatch(x -> x.toLowerCase(Locale.ROOT).equals(label));
        }
        return true;
    }

    @Transactional
    public PersonalNote create(CrmScope s, PersonalNoteRequest r) {
        PersonalNote n = new PersonalNote();
        n.setOrgId(s.orgId());
        n.setOwnerProfileId(s.profileId());
        n.setCreatedBy(s.profileId());
        n.setUpdatedBy(s.profileId());
        apply(n, r);
        return notes.save(n);
    }

    @Transactional
    public PersonalNote update(CrmScope s, UUID id, PersonalNoteRequest r) {
        PersonalNote n = load(s, id);
        apply(n, r);
        n.setUpdatedBy(s.profileId());
        return notes.save(n);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        notes.delete(load(s, id));
    }

    private PersonalNote load(CrmScope s, UUID id) {
        return notes.findById(id)
                .filter(n -> n.getOrgId().equals(s.orgId()) && n.getOwnerProfileId().equals(s.profileId()))
                .orElseThrow(() -> new ResourceNotFoundException("Note", "id", id));
    }

    private static void apply(PersonalNote n, PersonalNoteRequest r) {
        n.setTitle(trimOrNull(r.title()));
        n.setBody(trimOrNull(r.body()));
        String color = r.color() == null || r.color().isBlank() ? "default" : r.color().trim().toLowerCase(Locale.ROOT);
        if (!COLORS.contains(color)) throw new BadRequestException("Unknown note colour: " + color);
        n.setColor(color);
        n.setArchived(Boolean.TRUE.equals(r.archived()));
        n.setPinned(Boolean.TRUE.equals(r.pinned()));
        n.setRemindAt(r.remindAt());
        Set<String> labels = new LinkedHashSet<>();
        if (r.labels() != null) {
            for (String label : r.labels()) {
                String t = trimOrNull(label);
                if (t != null) labels.add(t.length() > 60 ? t.substring(0, 60) : t);
            }
        }
        n.getLabels().clear();
        n.getLabels().addAll(labels);
        List<ChecklistItem> items = new ArrayList<>();
        if (r.checklist() != null) {
            for (ChecklistItemRequest item : r.checklist()) {
                if (item == null || item.text() == null || item.text().isBlank()) continue;
                items.add(new ChecklistItem(item.text().trim(), Boolean.TRUE.equals(item.done())));
            }
        }
        n.getChecklist().clear();
        n.getChecklist().addAll(items);
        if (n.getTitle() == null && n.getBody() == null && items.isEmpty()) {
            throw new BadRequestException("A note needs a title, text or a checklist item");
        }
    }
}
