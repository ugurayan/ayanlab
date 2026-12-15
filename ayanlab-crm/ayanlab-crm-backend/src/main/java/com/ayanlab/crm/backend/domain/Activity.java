package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Teamgram-style activity: a typed task with assignees, a schedule, relations and a checklist. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_activity")
public class Activity extends CrmBaseEntity {

    @Column(nullable = false, length = 200)
    private String subject;

    /** TASK, CALL, MEETING, VISIT, EVENT or OTHER. */
    @Column(nullable = false, length = 20)
    private String kind;

    @Column(nullable = false, length = 20)
    private String status = "OPEN";

    /** Description ("Details" in the form). */
    @Column(columnDefinition = "text")
    private String notes;

    /** Planned start, optionally with a time of day. */
    private Instant scheduledStart;

    private Boolean showTimeOfDay;

    /** Due date. */
    private Instant dueAt;

    /** NONE, DAILY, WEEKLY, MONTHLY or YEARLY. Stored for display; occurrences are not generated. */
    @Column(length = 20)
    private String repeatRule;

    private Integer durationMinutes;

    /** Whether a news-feed post was published for this activity. */
    private Boolean publishedToFeed;

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "crm_activity_assignee", joinColumns = @JoinColumn(name = "activity_id"))
    @Column(name = "profile_id", nullable = false)
    private Set<UUID> assigneeProfileIds = new LinkedHashSet<>();

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "crm_activity_relation", joinColumns = @JoinColumn(name = "activity_id"))
    @OrderColumn(name = "position")
    private List<ActivityRelation> relations = new ArrayList<>();

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "crm_activity_checklist", joinColumns = @JoinColumn(name = "activity_id"))
    @OrderColumn(name = "position")
    private List<ChecklistItem> checklist = new ArrayList<>();

    @Embeddable
    @Getter
    @Setter
    @NoArgsConstructor
    public static class ActivityRelation {
        @Column(nullable = false, length = 20)
        private String relatedType;

        @Column(nullable = false)
        private UUID relatedId;

        public ActivityRelation(String relatedType, UUID relatedId) {
            this.relatedType = relatedType;
            this.relatedId = relatedId;
        }
    }

    @Embeddable
    @Getter
    @Setter
    @NoArgsConstructor
    public static class ChecklistItem {
        @Column(nullable = false, length = 300)
        private String text;

        private Boolean done = false;

        public ChecklistItem(String text, Boolean done) {
            this.text = text;
            this.done = done;
        }
    }
}
