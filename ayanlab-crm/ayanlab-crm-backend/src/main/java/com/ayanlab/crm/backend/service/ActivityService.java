package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Attachment;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.domain.Note;
import com.ayanlab.crm.backend.domain.Reminder;
import com.ayanlab.crm.backend.dto.CrmDtos.AttachmentView;
import com.ayanlab.crm.backend.dto.CrmDtos.ReminderRequest;
import com.ayanlab.crm.backend.repository.AttachmentRepository;
import com.ayanlab.crm.backend.repository.NoteRepository;
import com.ayanlab.crm.backend.repository.ReminderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Notes, reminders and attachments. Record-linked items follow the record's access rights. */
@Service
@RequiredArgsConstructor
public class ActivityService {

    public static final long MAX_ATTACHMENT_BYTES = 5L * 1024 * 1024;

    private final NoteRepository notes;
    private final ReminderRepository reminders;
    private final AttachmentRepository attachments;
    private final RecordLookup lookup;
    private final AccessService access;

    // ----- notes -----

    @Transactional(readOnly = true)
    public List<Note> notes(CrmScope s, RecordType type, UUID recordId) {
        access.requireView(s, type, recordId, lookup.ownerOf(s, type, recordId));
        return notes.findByOrgIdAndRecordTypeAndRecordIdOrderByCreatedAtDesc(s.orgId(), type, recordId);
    }

    @Transactional
    public Note addNote(CrmScope s, RecordType type, UUID recordId, String body) {
        access.requireView(s, type, recordId, lookup.ownerOf(s, type, recordId));
        Note n = new Note();
        n.setOrgId(s.orgId());
        n.setOwnerProfileId(s.profileId());
        n.setCreatedBy(s.profileId());
        n.setUpdatedBy(s.profileId());
        n.setRecordType(type);
        n.setRecordId(recordId);
        n.setBody(required(body, "Note"));
        return notes.save(n);
    }

    @Transactional
    public void deleteNote(CrmScope s, UUID noteId) {
        Note n = notes.findById(noteId).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Note", "id", noteId));
        if (!s.admin() && !s.profileId().equals(n.getOwnerProfileId())) {
            throw new ForbiddenException("Only the author can delete this note");
        }
        notes.delete(n);
    }

    // ----- reminders -----

    @Transactional(readOnly = true)
    public List<Reminder> reminders(CrmScope s, boolean openOnly) {
        return reminders.findByOrgIdOrderByDueAtAsc(s.orgId()).stream()
                .filter(r -> !openOnly || !Boolean.TRUE.equals(r.getDone()))
                .toList();
    }

    @Transactional
    public Reminder createReminder(CrmScope s, ReminderRequest r) {
        if (r.dueAt() == null) throw new BadRequestException("Due date is required");
        if (r.recordType() != null && r.recordId() != null) {
            access.requireView(s, r.recordType(), r.recordId(), lookup.ownerOf(s, r.recordType(), r.recordId()));
        }
        Reminder rem = new Reminder();
        rem.setOrgId(s.orgId());
        rem.setOwnerProfileId(s.profileId());
        rem.setCreatedBy(s.profileId());
        rem.setUpdatedBy(s.profileId());
        rem.setTitle(required(r.title(), "Reminder title"));
        rem.setDetails(trimOrNull(r.details()));
        rem.setDueAt(r.dueAt());
        rem.setRecordType(r.recordType());
        rem.setRecordId(r.recordId());
        rem.setDone(Boolean.TRUE.equals(r.done()));
        return reminders.save(rem);
    }

    @Transactional
    public Reminder updateReminder(CrmScope s, UUID id, ReminderRequest r) {
        Reminder rem = reminders.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Reminder", "id", id));
        if (!s.admin() && !s.profileId().equals(rem.getOwnerProfileId())) {
            throw new ForbiddenException("Only the owner can change this reminder");
        }
        if (r.title() != null && !r.title().isBlank()) rem.setTitle(r.title().trim());
        if (r.details() != null) rem.setDetails(trimOrNull(r.details()));
        if (r.dueAt() != null) rem.setDueAt(r.dueAt());
        if (r.done() != null) rem.setDone(r.done());
        rem.setUpdatedBy(s.profileId());
        return reminders.save(rem);
    }

    @Transactional
    public void deleteReminder(CrmScope s, UUID id) {
        Reminder rem = reminders.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Reminder", "id", id));
        if (!s.admin() && !s.profileId().equals(rem.getOwnerProfileId())) {
            throw new ForbiddenException("Only the owner can delete this reminder");
        }
        reminders.delete(rem);
    }

    // ----- attachments -----

    @Transactional(readOnly = true)
    public List<AttachmentView> attachments(CrmScope s, RecordType type, UUID recordId) {
        access.requireView(s, type, recordId, lookup.ownerOf(s, type, recordId));
        return attachments.findByOrgIdAndRecordTypeAndRecordIdOrderByCreatedAtDesc(s.orgId(), type, recordId)
                .stream().map(ActivityService::view).toList();
    }

    /** Every attachment the caller may read, newest first. Used by the feed's file picker. */
    @Transactional(readOnly = true)
    public List<AttachmentView> visibleAttachments(CrmScope s) {
        return attachments.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .filter(a -> {
                    try {
                        return access.canView(s, a.getRecordType(), a.getRecordId(),
                                lookup.ownerOf(s, a.getRecordType(), a.getRecordId()));
                    } catch (com.ayanlab.core.exception.ResourceNotFoundException gone) {
                        return false;
                    }
                })
                .map(ActivityService::view).toList();
    }

    @Transactional
    public AttachmentView upload(CrmScope s, RecordType type, UUID recordId, String fileName,
                                 String contentType, byte[] content) {
        access.requireView(s, type, recordId, lookup.ownerOf(s, type, recordId));
        if (content == null || content.length == 0) throw new BadRequestException("File is empty");
        if (content.length > MAX_ATTACHMENT_BYTES) throw new BadRequestException("File exceeds the 5 MB limit");
        Attachment a = new Attachment();
        a.setOrgId(s.orgId());
        a.setOwnerProfileId(s.profileId());
        a.setCreatedBy(s.profileId());
        a.setUpdatedBy(s.profileId());
        a.setRecordType(type);
        a.setRecordId(recordId);
        a.setFileName(trimOrNull(fileName) != null ? fileName.trim() : "attachment");
        a.setContentType(trimOrNull(contentType) != null ? contentType.trim() : "application/octet-stream");
        a.setSizeBytes((long) content.length);
        a.setContent(content);
        return view(attachments.save(a));
    }

    @Transactional(readOnly = true)
    public Attachment download(CrmScope s, UUID id) {
        Attachment a = load(s, id);
        access.requireView(s, a.getRecordType(), a.getRecordId(), lookup.ownerOf(s, a.getRecordType(), a.getRecordId()));
        return a;
    }

    @Transactional
    public void deleteAttachment(CrmScope s, UUID id) {
        Attachment a = load(s, id);
        if (!s.admin() && !s.profileId().equals(a.getOwnerProfileId())) {
            access.requireEdit(s, a.getRecordType(), a.getRecordId(), lookup.ownerOf(s, a.getRecordType(), a.getRecordId()));
        }
        attachments.delete(a);
    }

    private Attachment load(CrmScope s, UUID id) {
        return attachments.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Attachment", "id", id));
    }

    public static AttachmentView view(Attachment a) {
        return new AttachmentView(a.getId(), a.getRecordType(), a.getRecordId(), a.getFileName(),
                a.getContentType(), a.getSizeBytes() == null ? 0 : a.getSizeBytes(), a.getCreatedAt(),
                a.getOwnerProfileId());
    }
}
