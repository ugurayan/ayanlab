package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** A personal note on the Notes board: text or checklist, labels, colour, optional reminder, archive and pin. Owner only. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_personal_note")
public class PersonalNote extends CrmBaseEntity {

    @Column(length = 200)
    private String title;

    @Column(columnDefinition = "text")
    private String body;

    @Column(length = 20)
    private String color = "default";

    private Boolean archived = false;

    private Boolean pinned = false;

    /** Reminder time shown on the card; the Reminders view lists notes that have one. */
    private Instant remindAt;

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "crm_personal_note_label", joinColumns = @JoinColumn(name = "note_id"))
    @Column(name = "label", length = 60)
    private Set<String> labels = new LinkedHashSet<>();

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "crm_personal_note_item", joinColumns = @JoinColumn(name = "note_id"))
    @OrderColumn(name = "position")
    private List<Activity.ChecklistItem> checklist = new ArrayList<>();
}
