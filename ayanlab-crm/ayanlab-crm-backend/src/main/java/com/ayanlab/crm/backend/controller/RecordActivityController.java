package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.crm.backend.domain.Attachment;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.domain.Note;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/** Notes, attachments, access rights and tags attached to any CRM record. */
@RestController
@RequiredArgsConstructor
@RequestMapping("/crm/api")
public class RecordActivityController extends CrmController {

    private final ActivityService activity;
    private final AccessService access;
    private final TagService tags;
    private final RecordLookup lookup;

    @GetMapping("/records/{type}/{id}/notes")
    @RequirePermission("crm:notes:read")
    public ResponseEntity<ApiResponse<List<Note>>> notes(@ClientHeaders ClientHeadersPayload headers,
                                                         @PathVariable RecordType type, @PathVariable UUID id) {
        return exec("list-notes", "GET", "/crm/api/records/" + type + "/" + id + "/notes", headers, null,
                s -> activity.notes(s, type, id));
    }

    @PostMapping("/records/{type}/{id}/notes")
    @RequirePermission("crm:notes:create")
    public ResponseEntity<ApiResponse<Note>> addNote(@ClientHeaders ClientHeadersPayload headers,
                                                     @PathVariable RecordType type, @PathVariable UUID id,
                                                     @RequestBody NoteRequest body) {
        return exec("add-note", "POST", "/crm/api/records/" + type + "/" + id + "/notes", headers, body,
                s -> activity.addNote(s, type, id, body.body()));
    }

    @DeleteMapping("/notes/{noteId}")
    @RequirePermission("crm:notes:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteNote(@ClientHeaders ClientHeadersPayload headers,
                                                                       @PathVariable UUID noteId) {
        return exec("delete-note", "DELETE", "/crm/api/notes/" + noteId, headers, null, s -> {
            activity.deleteNote(s, noteId);
            return Map.<String, Object>of("deleted", true);
        });
    }

    @GetMapping("/attachments")
    @RequirePermission("crm:attachments:read")
    public ResponseEntity<ApiResponse<List<AttachmentView>>> visibleAttachments(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-visible-attachments", "GET", "/crm/api/attachments", headers, null, s -> activity.visibleAttachments(s));
    }

    @GetMapping("/records/{type}/{id}/attachments")
    @RequirePermission("crm:attachments:read")
    public ResponseEntity<ApiResponse<List<AttachmentView>>> attachments(@ClientHeaders ClientHeadersPayload headers,
                                                                         @PathVariable RecordType type,
                                                                         @PathVariable UUID id) {
        return exec("list-attachments", "GET", "/crm/api/records/" + type + "/" + id + "/attachments", headers, null,
                s -> activity.attachments(s, type, id));
    }

    @PostMapping(value = "/records/{type}/{id}/attachments", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @RequirePermission("crm:attachments:create")
    public ResponseEntity<ApiResponse<AttachmentView>> upload(@ClientHeaders ClientHeadersPayload headers,
                                                              @PathVariable RecordType type, @PathVariable UUID id,
                                                              @RequestParam("file") MultipartFile file) {
        byte[] bytes;
        try {
            bytes = file.getBytes();
        } catch (IOException e) {
            throw new BadRequestException("Could not read the uploaded file");
        }
        return exec("upload-attachment", "POST", "/crm/api/records/" + type + "/" + id + "/attachments", headers, null,
                s -> activity.upload(s, type, id, file.getOriginalFilename(), file.getContentType(), bytes));
    }

    @GetMapping("/attachments/{id}/download")
    @RequirePermission("crm:attachments:read")
    public ResponseEntity<byte[]> download(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        CrmScope s = CrmScope.of(buildContextFromHeaders(headers));
        Attachment a = activity.download(s, id);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + a.getFileName().replace("\"", "") + "\"")
                .contentType(MediaType.APPLICATION_OCTET_STREAM)
                .body(a.getContent());
    }

    @DeleteMapping("/attachments/{id}")
    @RequirePermission("crm:attachments:delete")
    public ResponseEntity<ApiResponse<Map<String, Object>>> deleteAttachment(@ClientHeaders ClientHeadersPayload headers,
                                                                             @PathVariable UUID id) {
        return exec("delete-attachment", "DELETE", "/crm/api/attachments/" + id, headers, null, s -> {
            activity.deleteAttachment(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }

    /** Access rights are visible to anyone who can see the record; changing them needs update rights on the module. */
    @GetMapping("/records/{type}/{id}/access")
    public ResponseEntity<ApiResponse<AccessView>> getAccess(@ClientHeaders ClientHeadersPayload headers,
                                                             @PathVariable RecordType type, @PathVariable UUID id) {
        return exec("get-access", "GET", "/crm/api/records/" + type + "/" + id + "/access", headers, null, s -> {
            UUID owner = lookup.ownerOf(s, type, id);
            access.requireView(s, type, id, owner);
            return access.view(s, type, id, owner);
        });
    }

    @PutMapping("/records/{type}/{id}/access")
    public ResponseEntity<ApiResponse<AccessView>> putAccess(@ClientHeaders ClientHeadersPayload headers,
                                                             @PathVariable RecordType type, @PathVariable UUID id,
                                                             @RequestBody AccessRequest body) {
        return exec("put-access", "PUT", "/crm/api/records/" + type + "/" + id + "/access", headers, body, s -> {
            s.require(modulePermission(type, "update"));
            UUID owner = lookup.ownerOf(s, type, id);
            access.requireEdit(s, type, id, owner);
            if (body.ownerProfileId() != null && !body.ownerProfileId().equals(owner)) {
                if (!s.admin() && !s.profileId().equals(owner)) {
                    throw new ForbiddenException("Only the owner or an administrator can change the owner");
                }
                lookup.changeOwner(s, type, id, body.ownerProfileId());
                owner = body.ownerProfileId();
            }
            access.replace(s, type, id, body);
            return access.view(s, type, id, owner);
        });
    }

    @GetMapping("/records/{type}/{id}/tags")
    @RequirePermission("crm:tags:read")
    public ResponseEntity<ApiResponse<List<String>>> recordTags(@ClientHeaders ClientHeadersPayload headers,
                                                                @PathVariable RecordType type, @PathVariable UUID id) {
        return exec("get-record-tags", "GET", "/crm/api/records/" + type + "/" + id + "/tags", headers, null, s -> {
            access.requireView(s, type, id, lookup.ownerOf(s, type, id));
            return tags.tagsOf(s, type, id);
        });
    }

    @PutMapping("/records/{type}/{id}/tags")
    @RequirePermission("crm:tags:create")
    public ResponseEntity<ApiResponse<List<String>>> setRecordTags(@ClientHeaders ClientHeadersPayload headers,
                                                                   @PathVariable RecordType type, @PathVariable UUID id,
                                                                   @RequestBody TagAssignRequest body) {
        return exec("set-record-tags", "PUT", "/crm/api/records/" + type + "/" + id + "/tags", headers, body, s -> {
            s.require(modulePermission(type, "update"));
            access.requireEdit(s, type, id, lookup.ownerOf(s, type, id));
            tags.replace(s, type, id, body.tags());
            return tags.tagsOf(s, type, id);
        });
    }

    static String modulePermission(RecordType type, String action) {
        String module = switch (type) {
            case COMPANY -> "companies";
            case CONTACT -> "contacts";
            case OPPORTUNITY -> "opportunities";
            case QUOTE -> "quotes";
            case ORDER -> "orders";
            case PRODUCT -> "products";
            case CONTRACT -> "contracts";
            case TICKET -> "tickets";
            case LEAD -> "leads";
            case ACTIVITY -> "activities";
            case TAG -> "tags";
            case ATTACHMENT -> "attachments";
            case POST -> "feed";
        };
        return "crm:" + module + ":" + action;
    }
}
