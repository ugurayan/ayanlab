package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.crm.backend.domain.MailAccount;
import com.ayanlab.crm.backend.dto.MailDtos.MailAccountRequest;
import com.ayanlab.crm.backend.dto.MailDtos.MailAccountView;
import com.ayanlab.crm.backend.dto.MailDtos.MailMessageView;
import com.ayanlab.crm.backend.dto.MailDtos.MailSyncResult;
import com.ayanlab.crm.backend.repository.MailAccountRepository;
import com.ayanlab.crm.backend.repository.MailMessageRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/**
 * Organization-level switch and connection settings for the company mailbox. Editing the settings
 * needs {@code crm:settings:update}. Reading or syncing the mailbox contents is limited to administrators.
 */
@Service
@RequiredArgsConstructor
public class MailAccountService {

    private static final String DEFAULT_FOLDER = "INBOX";

    private final MailAccountRepository accounts;
    private final MailMessageRepository messages;
    private final MailCrypto crypto;
    private final MailSyncService sync;

    @Transactional(readOnly = true)
    public MailAccountView view(CrmScope s) {
        return toView(find(s).orElse(null));
    }

    @Transactional
    public MailAccountView save(CrmScope s, MailAccountRequest r) {
        MailAccount a = find(s).orElseGet(() -> {
            MailAccount created = new MailAccount();
            created.setOrgId(s.orgId());
            created.setCreatedBy(s.profileId());
            return created;
        });
        a.setUpdatedBy(s.profileId());
        if (r.host() != null) a.setHost(trimOrNull(r.host()));
        if (r.port() != null) {
            if (r.port() < 1 || r.port() > 65535) throw new BadRequestException("Port must be between 1 and 65535");
            a.setPort(r.port());
        }
        if (r.ssl() != null) a.setSsl(r.ssl());
        if (r.username() != null) a.setUsername(trimOrNull(r.username()));
        if (r.folder() != null) a.setFolder(trimOrNull(r.folder()) == null ? DEFAULT_FOLDER : trimOrNull(r.folder()));
        if (r.password() != null && !r.password().isBlank()) a.setPasswordCipher(crypto.encrypt(r.password()));
        if (a.getFolder() == null) a.setFolder(DEFAULT_FOLDER);
        if (r.enabled() != null) {
            if (r.enabled()) requireComplete(a);
            a.setEnabled(r.enabled());
        }
        a.setLastError(null);
        accounts.save(a);
        return toView(a);
    }

    /** Stored mail, newest first. Administrators only. */
    @Transactional(readOnly = true)
    public List<MailMessageView> messages(CrmScope s) {
        requireAdmin(s);
        return messages.findTop100ByOrgIdOrderBySentAtDesc(s.orgId()).stream()
                .map(m -> new MailMessageView(m.getId(), m.getFolder(), m.getFromAddress(), m.getToAddresses(),
                        m.getSubject(), m.getBody(), m.getSentAt()))
                .toList();
    }

    /** Runs a sync now for this organization's mailbox. Administrators only. */
    public MailSyncResult syncNow(CrmScope s) {
        requireAdmin(s);
        MailAccount a = find(s).orElseThrow(() -> new BadRequestException("The company mailbox is not configured"));
        if (!a.isEnabled()) throw new BadRequestException("Enable the company mailbox before syncing");
        return sync.syncAccount(a);
    }

    private Optional<MailAccount> find(CrmScope s) {
        return accounts.findFirstByOrgId(s.orgId());
    }

    private void requireAdmin(CrmScope s) {
        if (!s.admin()) throw new ForbiddenException("Only administrators can read the company mailbox");
    }

    private void requireComplete(MailAccount a) {
        if (a.getHost() == null) throw new BadRequestException("Mail server host is required");
        if (a.getUsername() == null) throw new BadRequestException("Mailbox username is required");
        if (a.getPasswordCipher() == null) throw new BadRequestException("Mailbox password is required");
    }

    private MailAccountView toView(MailAccount a) {
        if (a == null) {
            return new MailAccountView(false, null, 993, true, null, DEFAULT_FOLDER, false, crypto.configured(), null, null);
        }
        return new MailAccountView(a.isEnabled(), a.getHost(), a.getPort(), a.isSsl(), a.getUsername(), a.getFolder(),
                a.getPasswordCipher() != null, crypto.configured(), a.getLastSyncAt(), a.getLastError());
    }
}
