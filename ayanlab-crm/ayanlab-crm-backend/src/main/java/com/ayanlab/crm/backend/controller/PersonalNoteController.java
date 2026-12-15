package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.domain.PersonalNote;
import com.ayanlab.crm.backend.dto.CrmDtos.PersonalNoteRequest;
import com.ayanlab.crm.backend.service.PersonalNoteService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

/** The signed-in member's own notes. No permission code: every member has a notes board. */
@RestController
@RequestMapping("/crm/api/personal-notes")
@RequiredArgsConstructor
public class PersonalNoteController extends CrmController {

    private final PersonalNoteService notes;

    @GetMapping
    public ResponseEntity<ApiResponse<List<PersonalNote>>> list(@ClientHeaders ClientHeadersPayload headers,
                                                                @RequestParam(defaultValue = "notes") String folder) {
        return exec("list-personal-notes", "GET", "/crm/api/personal-notes", headers, null, s -> notes.list(s, folder));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<PersonalNote>> create(@ClientHeaders ClientHeadersPayload headers, @RequestBody PersonalNoteRequest body) {
        return exec("create-personal-note", "POST", "/crm/api/personal-notes", headers, body, s -> notes.create(s, body));
    }

    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<PersonalNote>> update(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id,
                                                            @RequestBody PersonalNoteRequest body) {
        return exec("update-personal-note", "PUT", "/crm/api/personal-notes/" + id, headers, body, s -> notes.update(s, id, body));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Map<String, Object>>> delete(@ClientHeaders ClientHeadersPayload headers, @PathVariable UUID id) {
        return exec("delete-personal-note", "DELETE", "/crm/api/personal-notes/" + id, headers, null, s -> {
            notes.delete(s, id);
            return Map.<String, Object>of("deleted", true);
        });
    }
}
