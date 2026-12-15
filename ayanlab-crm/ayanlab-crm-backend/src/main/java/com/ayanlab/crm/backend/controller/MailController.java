package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.crm.backend.dto.MailDtos.MailAccountRequest;
import com.ayanlab.crm.backend.dto.MailDtos.MailAccountView;
import com.ayanlab.crm.backend.dto.MailDtos.MailMessageView;
import com.ayanlab.crm.backend.dto.MailDtos.MailSyncResult;
import com.ayanlab.crm.backend.service.MailAccountService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/** Company mailbox connection under control-panel settings. Enable/disable is the {@code enabled} flag. */
@RestController
@RequiredArgsConstructor
@RequestMapping("/crm/api/settings/mail")
public class MailController extends CrmController {

    private final MailAccountService mail;

    @GetMapping
    @RequirePermission("crm:settings:read")
    public ResponseEntity<ApiResponse<MailAccountView>> get(@ClientHeaders ClientHeadersPayload headers) {
        return exec("get-mail-account", "GET", "/crm/api/settings/mail", headers, null, mail::view);
    }

    /** The body is not traced: it carries the mailbox password. */
    @PutMapping
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<MailAccountView>> save(@ClientHeaders ClientHeadersPayload headers,
                                                             @RequestBody MailAccountRequest body) {
        return exec("save-mail-account", "PUT", "/crm/api/settings/mail", headers, null, s -> mail.save(s, body));
    }

    @PostMapping("/sync")
    @RequirePermission("crm:settings:update")
    public ResponseEntity<ApiResponse<MailSyncResult>> sync(@ClientHeaders ClientHeadersPayload headers) {
        return exec("sync-mail-account", "POST", "/crm/api/settings/mail/sync", headers, null, mail::syncNow);
    }

    @GetMapping("/messages")
    @RequirePermission("crm:settings:read")
    public ResponseEntity<ApiResponse<List<MailMessageView>>> messages(@ClientHeaders ClientHeadersPayload headers) {
        return exec("list-mail-messages", "GET", "/crm/api/settings/mail/messages", headers, null, mail::messages);
    }
}
