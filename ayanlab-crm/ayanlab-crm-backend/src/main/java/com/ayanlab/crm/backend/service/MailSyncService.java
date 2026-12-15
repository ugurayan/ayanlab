package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.crm.backend.domain.MailAccount;
import com.ayanlab.crm.backend.domain.MailMessage;
import com.ayanlab.crm.backend.dto.MailDtos.MailSyncResult;
import com.ayanlab.crm.backend.repository.MailAccountRepository;
import com.ayanlab.crm.backend.repository.MailMessageRepository;
import jakarta.mail.Address;
import jakarta.mail.Folder;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.Multipart;
import jakarta.mail.Part;
import jakarta.mail.Session;
import jakarta.mail.Store;
import jakarta.mail.UIDFolder;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.time.Instant;
import java.util.Arrays;
import java.util.Objects;
import java.util.Properties;

/**
 * Copies new messages from each organization's IMAP mailbox into {@code crm_mail_message}.
 * Only enabled accounts are synced. Each run looks at the newest {@link #MAX_FETCH} messages and
 * skips UIDs already stored, so repeated runs only add what is new.
 */
@Service
@RequiredArgsConstructor
public class MailSyncService {

    private static final Logger log = LoggerFactory.getLogger(MailSyncService.class);

    static final int MAX_FETCH = 200;
    static final int MAX_BODY = 20_000;
    private static final int MAX_ADDRESSES = 1000;
    private static final int MAX_SUBJECT = 500;
    private static final int MAX_ERROR = 500;

    private final MailAccountRepository accounts;
    private final MailMessageRepository messages;
    private final MailCrypto crypto;

    /** Background sync for every enabled mailbox. A failure in one account does not stop the others. */
    @Scheduled(fixedDelayString = "${crm.mail.sync-interval-ms:300000}", initialDelayString = "${crm.mail.sync-initial-delay-ms:60000}")
    public void syncEnabledAccounts() {
        for (MailAccount account : accounts.findByEnabledTrue()) {
            try {
                syncAccount(account);
            } catch (RuntimeException e) {
                log.warn("Mailbox sync failed for organization {}: {}", account.getOrgId(), e.getMessage());
            }
        }
    }

    /**
     * Syncs one mailbox now. On failure the reason is stored on the account and returned as a bad request.
     * Not transactional on purpose: each saved message commits on its own.
     */
    public MailSyncResult syncAccount(MailAccount account) {
        Instant now = Instant.now();
        try {
            int fetched = fetch(account);
            account.setLastSyncAt(now);
            account.setLastError(null);
            accounts.save(account);
            return new MailSyncResult(fetched, now);
        } catch (MessagingException | IOException | RuntimeException e) {
            account.setLastError(cut(reasonOf(e), MAX_ERROR));
            accounts.save(account);
            throw new BadRequestException("Mailbox sync failed: " + reasonOf(e));
        }
    }

    private int fetch(MailAccount account) throws MessagingException, IOException {
        String protocol = account.isSsl() ? "imaps" : "imap";
        Properties props = new Properties();
        props.setProperty("mail.store.protocol", protocol);
        props.setProperty("mail." + protocol + ".connectiontimeout", "10000");
        props.setProperty("mail." + protocol + ".timeout", "20000");
        if (!account.isSsl()) props.setProperty("mail.imap.starttls.enable", "true");

        String password = crypto.decrypt(account.getPasswordCipher());
        Session session = Session.getInstance(props);
        int fetched = 0;
        Store store = session.getStore(protocol);
        try {
            store.connect(account.getHost(), account.getPort(), account.getUsername(), password);
            Folder folder = store.getFolder(account.getFolder());
            folder.open(Folder.READ_ONLY);
            try {
                int count = folder.getMessageCount();
                if (count == 0) return 0;
                UIDFolder uids = (UIDFolder) folder;
                int start = Math.max(1, count - MAX_FETCH + 1);
                String folderName = folder.getFullName();
                for (Message m : folder.getMessages(start, count)) {
                    long uid = uids.getUID(m);
                    if (messages.existsByOrgIdAndFolderAndUidValue(account.getOrgId(), folderName, uid)) continue;
                    MailMessage row = new MailMessage();
                    row.setOrgId(account.getOrgId());
                    row.setFolder(folderName);
                    row.setUidValue(uid);
                    row.setFromAddress(addresses(m.getFrom()));
                    row.setToAddresses(addresses(m.getRecipients(Message.RecipientType.TO)));
                    row.setSubject(cut(m.getSubject(), MAX_SUBJECT));
                    row.setBody(cut(bodyOf(m), MAX_BODY));
                    row.setSentAt(m.getSentDate() == null ? null : m.getSentDate().toInstant());
                    messages.save(row);
                    fetched++;
                }
                return fetched;
            } finally {
                folder.close(false);
            }
        } finally {
            store.close();
        }
    }

    /** Plain text when the message has it, otherwise the HTML part as it is. */
    static String bodyOf(Part part) throws MessagingException, IOException {
        String plain = findText(part, "text/plain");
        return plain != null ? plain : Objects.requireNonNullElse(findText(part, "text/html"), "");
    }

    private static String findText(Part part, String mimeType) throws MessagingException, IOException {
        if (part.isMimeType(mimeType)) {
            Object content = part.getContent();
            return content instanceof String s ? s : null;
        }
        if (part.isMimeType("multipart/*")) {
            Multipart multipart = (Multipart) part.getContent();
            for (int i = 0; i < multipart.getCount(); i++) {
                String found = findText(multipart.getBodyPart(i), mimeType);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static String addresses(Address[] list) {
        if (list == null || list.length == 0) return null;
        return cut(Arrays.stream(list).map(Address::toString).reduce((a, b) -> a + ", " + b).orElse(null), MAX_ADDRESSES);
    }

    private static String cut(String value, int max) {
        if (value == null) return null;
        return value.length() > max ? value.substring(0, max) : value;
    }

    private static String reasonOf(Exception e) {
        String message = e.getMessage();
        return message == null || message.isBlank() ? e.getClass().getSimpleName() : message;
    }
}
