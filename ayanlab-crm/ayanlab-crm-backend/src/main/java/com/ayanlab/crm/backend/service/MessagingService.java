package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.InternalMessage;
import com.ayanlab.crm.backend.domain.Member;
import com.ayanlab.crm.backend.domain.Presence;
import com.ayanlab.crm.backend.dto.CrmDtos.MessageRequest;
import com.ayanlab.crm.backend.repository.InternalMessageRepository;
import com.ayanlab.crm.backend.repository.PresenceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Internal messages between company members (chat and mail) and online presence. */
@Service
@RequiredArgsConstructor
public class MessagingService {

    /** A member counts as online when a heartbeat arrived within this window. */
    static final Duration ONLINE_WINDOW = Duration.ofSeconds(90);

    /** Statuses a member can choose. Only AVAILABLE makes incoming chat messages play a sound. */
    static final Set<String> STATUSES = Set.of("AVAILABLE", "BUSY", "IN_MEETING", "NOT_AVAILABLE");
    static final String DEFAULT_STATUS = "AVAILABLE";

    private final InternalMessageRepository messages;
    private final PresenceRepository presence;
    private final DirectoryService directory;
    private final NotificationService notifications;

    @Transactional(readOnly = true)
    public List<InternalMessage> inbox(CrmScope s) {
        return messages.findByOrgIdAndRecipientProfileIdAndHiddenByRecipientFalseOrderByCreatedAtDesc(s.orgId(), s.profileId());
    }

    @Transactional(readOnly = true)
    public List<InternalMessage> sent(CrmScope s) {
        return messages.findByOrgIdAndSenderProfileIdAndHiddenBySenderFalseOrderByCreatedAtDesc(s.orgId(), s.profileId());
    }

    @Transactional(readOnly = true)
    public long unreadCount(CrmScope s) {
        return messages.countByOrgIdAndRecipientProfileIdAndReadAtIsNullAndHiddenByRecipientFalse(s.orgId(), s.profileId());
    }

    /** Chat history with one member, oldest first. Opening it marks the peer's messages as read. */
    @Transactional
    public List<InternalMessage> conversation(CrmScope s, UUID peerId) {
        requireMember(s, peerId);
        List<InternalMessage> thread = messages.conversation(s.orgId(), s.profileId(), peerId);
        Instant now = Instant.now();
        for (InternalMessage m : thread) {
            if (m.getRecipientProfileId().equals(s.profileId()) && m.getReadAt() == null) {
                m.setReadAt(now);
                messages.save(m);
            }
        }
        return thread;
    }

    /** Sends one message to each recipient. Recipients get an in-app notification. */
    @Transactional
    public List<InternalMessage> send(CrmScope s, MessageRequest r) {
        String body = required(r.body(), "Message");
        Set<UUID> recipients = new LinkedHashSet<>();
        if (r.recipientProfileIds() != null) r.recipientProfileIds().stream().filter(java.util.Objects::nonNull).forEach(recipients::add);
        if (recipients.isEmpty()) throw new BadRequestException("Choose at least one recipient");
        recipients.remove(s.profileId());
        if (recipients.isEmpty()) throw new BadRequestException("You cannot send a message to yourself");

        String subject = trimOrNull(r.subject());
        if (r.parentId() != null) {
            InternalMessage parent = messages.findById(r.parentId()).filter(p -> p.getOrgId().equals(s.orgId()))
                    .orElseThrow(() -> new ResourceNotFoundException("Message", "id", r.parentId()));
            if (!involves(parent, s.profileId())) throw new ResourceNotFoundException("Message", "id", r.parentId());
            if (subject == null && parent.getSubject() != null) {
                subject = parent.getSubject().startsWith("Re: ") ? parent.getSubject() : "Re: " + parent.getSubject();
            }
        }
        if (subject != null && subject.length() > 200) subject = subject.substring(0, 200);

        Map<UUID, String> names = memberNames(s);
        String senderName = names.getOrDefault(s.profileId(), "A colleague");
        String preview = body.length() > 140 ? body.substring(0, 140) + "…" : body;

        List<InternalMessage> saved = new ArrayList<>();
        for (UUID recipient : recipients) {
            requireMember(s, recipient, names);
            InternalMessage m = new InternalMessage();
            m.setOrgId(s.orgId());
            m.setOwnerProfileId(s.profileId());
            m.setCreatedBy(s.profileId());
            m.setUpdatedBy(s.profileId());
            m.setSenderProfileId(s.profileId());
            m.setRecipientProfileId(recipient);
            m.setSubject(subject);
            m.setBody(body);
            m.setParentId(r.parentId());
            saved.add(messages.save(m));
        }
        notifications.notify(s.orgId(), recipients, "MESSAGE",
                (subject == null ? "New message from " : "") + (subject == null ? senderName : subject),
                subject == null ? preview : senderName + ": " + preview, "messages");
        return saved;
    }

    @Transactional(readOnly = true)
    public List<InternalMessage> trash(CrmScope s) {
        List<InternalMessage> out = new ArrayList<>(messages.findByOrgIdAndRecipientProfileIdAndHiddenByRecipientTrueOrderByCreatedAtDesc(s.orgId(), s.profileId()));
        out.addAll(messages.findByOrgIdAndSenderProfileIdAndHiddenBySenderTrueOrderByCreatedAtDesc(s.orgId(), s.profileId()));
        out.sort((a, b) -> b.getCreatedAt().compareTo(a.getCreatedAt()));
        return out;
    }

    /** Puts a hidden message back into the caller's folders. */
    @Transactional
    public InternalMessage restore(CrmScope s, UUID id) {
        InternalMessage m = load(s, id);
        if (m.getSenderProfileId().equals(s.profileId())) m.setHiddenBySender(false);
        else if (m.getRecipientProfileId().equals(s.profileId())) m.setHiddenByRecipient(false);
        else throw new ResourceNotFoundException("Message", "id", id);
        return messages.save(m);
    }

    /** Unread count per sender, so the chat rail can show a badge on each colleague. */
    @Transactional(readOnly = true)
    public Map<String, Long> unreadBySender(CrmScope s) {
        Map<String, Long> out = new java.util.LinkedHashMap<>();
        for (Object[] row : messages.unreadBySender(s.orgId(), s.profileId())) {
            out.put(String.valueOf(row[0]), ((Number) row[1]).longValue());
        }
        return out;
    }

    @Transactional
    public InternalMessage markRead(CrmScope s, UUID id) {
        InternalMessage m = load(s, id);
        if (!m.getRecipientProfileId().equals(s.profileId())) throw new ResourceNotFoundException("Message", "id", id);
        if (m.getReadAt() == null) m.setReadAt(Instant.now());
        return messages.save(m);
    }

    /** Hides a message from the caller's folders only; the other side keeps its copy. */
    @Transactional
    public void hide(CrmScope s, UUID id) {
        InternalMessage m = load(s, id);
        if (m.getSenderProfileId().equals(s.profileId())) m.setHiddenBySender(true);
        else if (m.getRecipientProfileId().equals(s.profileId())) m.setHiddenByRecipient(true);
        else throw new ResourceNotFoundException("Message", "id", id);
        messages.save(m);
    }

    @Transactional
    public void heartbeat(CrmScope s) {
        Presence p = presence.findById(s.profileId()).orElseGet(Presence::new);
        p.setProfileId(s.profileId());
        p.setOrgId(s.orgId());
        p.setLastSeenAt(Instant.now());
        presence.save(p);
    }

    /** The caller's chosen status. */
    @Transactional(readOnly = true)
    public String myStatus(CrmScope s) {
        return presence.findById(s.profileId()).map(MessagingService::statusOf).orElse(DEFAULT_STATUS);
    }

    @Transactional
    public String setStatus(CrmScope s, String status) {
        String value = status == null ? "" : status.trim().toUpperCase(java.util.Locale.ROOT);
        if (!STATUSES.contains(value)) throw new BadRequestException("Unknown status: " + status);
        Presence p = presence.findById(s.profileId()).orElseGet(Presence::new);
        p.setProfileId(s.profileId());
        p.setOrgId(s.orgId());
        p.setLastSeenAt(Instant.now());
        p.setStatus(value);
        presence.save(p);
        return value;
    }

    /** Every member with a presence record: chosen status and whether they are online now. */
    @Transactional(readOnly = true)
    public List<java.util.Map<String, Object>> roster(CrmScope s) {
        Instant cutoff = Instant.now().minus(ONLINE_WINDOW);
        return presence.findByOrgId(s.orgId()).stream()
                .map(p -> java.util.Map.<String, Object>of(
                        "profileId", p.getProfileId().toString(),
                        "status", statusOf(p),
                        "online", p.getLastSeenAt() != null && p.getLastSeenAt().isAfter(cutoff)))
                .toList();
    }

    private static String statusOf(Presence p) {
        return p.getStatus() == null ? DEFAULT_STATUS : p.getStatus();
    }

    /** Members currently online in the company. */
    @Transactional(readOnly = true)
    public List<UUID> online(CrmScope s) {
        return presence.findByOrgIdAndLastSeenAtAfter(s.orgId(), Instant.now().minus(ONLINE_WINDOW)).stream()
                .map(Presence::getProfileId).toList();
    }

    private InternalMessage load(CrmScope s, UUID id) {
        return messages.findById(id).filter(m -> m.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Message", "id", id));
    }

    private static boolean involves(InternalMessage m, UUID profile) {
        return profile.equals(m.getSenderProfileId()) || profile.equals(m.getRecipientProfileId());
    }

    private Map<UUID, String> memberNames(CrmScope s) {
        return directory.members(s).stream().filter(m -> m.getProfileId() != null)
                .collect(Collectors.toMap(Member::getProfileId, Member::getDisplayName, (a, b) -> a));
    }

    private void requireMember(CrmScope s, UUID profileId) {
        requireMember(s, profileId, memberNames(s));
    }

    private static void requireMember(CrmScope s, UUID profileId, Map<UUID, String> names) {
        if (!names.containsKey(profileId)) {
            throw new BadRequestException("Recipient is not a member of this company");
        }
    }
}
