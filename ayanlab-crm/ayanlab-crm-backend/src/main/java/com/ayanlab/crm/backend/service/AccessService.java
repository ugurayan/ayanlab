package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.dto.CrmDtos.*;
import com.ayanlab.crm.backend.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Record-level access rights (Teamgram "Access Rights").
 * No grants → visible and editable by everyone holding the module permission.
 * With grants → owner, grantees (user / department / all) can see; EDITOR grantees and the owner can edit.
 * Administrators bypass the grants.
 */
@Service
@RequiredArgsConstructor
public class AccessService {

    private final AccessGrantRepository grants;
    private final MemberRepository members;
    private final DepartmentRepository departments;

    public boolean canView(CrmScope s, RecordType type, UUID recordId, UUID owner) {
        if (s.admin() || s.profileId().equals(owner)) return true;
        List<AccessGrant> rules = grants.findByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId);
        if (rules.isEmpty()) return true;
        UUID dept = departmentOf(s);
        return rules.stream().anyMatch(g -> matches(g, s.profileId(), dept));
    }

    public boolean canEdit(CrmScope s, RecordType type, UUID recordId, UUID owner) {
        if (s.admin() || s.profileId().equals(owner)) return true;
        List<AccessGrant> rules = grants.findByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId);
        if (rules.isEmpty()) return true;
        UUID dept = departmentOf(s);
        return rules.stream().anyMatch(g -> g.getLevel() == AccessLevel.EDITOR && matches(g, s.profileId(), dept));
    }

    public void requireView(CrmScope s, RecordType type, UUID recordId, UUID owner) {
        if (!canView(s, type, recordId, owner)) {
            throw new ForbiddenException("You do not have access to this " + type.name().toLowerCase());
        }
    }

    public void requireEdit(CrmScope s, RecordType type, UUID recordId, UUID owner) {
        if (!canEdit(s, type, recordId, owner)) {
            throw new ForbiddenException("Only the owner or an editor can change this " + type.name().toLowerCase());
        }
    }

    public UUID departmentOf(CrmScope s) {
        return members.findByOrgIdAndProfileId(s.orgId(), s.profileId()).map(Member::getDepartmentId).orElse(null);
    }

    public AccessView view(CrmScope s, RecordType type, UUID recordId, UUID owner) {
        Map<UUID, String> memberNames = new HashMap<>();
        members.findByOrgIdOrderByDisplayNameAsc(s.orgId()).forEach(m -> memberNames.put(m.getProfileId(), m.getDisplayName()));
        Map<UUID, String> deptNames = new HashMap<>();
        departments.findByOrgIdOrderByNameAsc(s.orgId()).forEach(d -> deptNames.put(d.getId(), d.getName()));

        List<GranteeView> editors = new ArrayList<>();
        List<GranteeView> readers = new ArrayList<>();
        for (AccessGrant g : grants.findByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId)) {
            String name = switch (g.getGranteeType()) {
                case ALL -> "All users";
                case USER -> memberNames.getOrDefault(g.getGranteeId(), "Unknown user");
                case DEPARTMENT -> deptNames.getOrDefault(g.getGranteeId(), "Unknown department");
            };
            GranteeView view = new GranteeView(g.getGranteeType(), g.getGranteeId(), name);
            (g.getLevel() == AccessLevel.EDITOR ? editors : readers).add(view);
        }
        return new AccessView(owner, memberNames.getOrDefault(owner, "Unknown"), editors, readers);
    }

    /** Replaces all grants of a record. Caller must already have checked edit rights. */
    @Transactional
    public void replace(CrmScope s, RecordType type, UUID recordId, AccessRequest request) {
        grants.deleteByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId);
        save(s, type, recordId, request.editors(), AccessLevel.EDITOR);
        save(s, type, recordId, request.readers(), AccessLevel.READER);
    }

    @Transactional
    public void clear(CrmScope s, RecordType type, UUID recordId) {
        grants.deleteByOrgIdAndRecordTypeAndRecordId(s.orgId(), type, recordId);
    }

    private void save(CrmScope s, RecordType type, UUID recordId, List<GranteeRef> refs, AccessLevel level) {
        if (refs == null) return;
        for (GranteeRef ref : refs) {
            if (ref.type() == null) continue;
            if (ref.type() != GranteeType.ALL && ref.id() == null) continue;
            AccessGrant g = new AccessGrant();
            g.setOrgId(s.orgId());
            g.setOwnerProfileId(s.profileId());
            g.setRecordType(type);
            g.setRecordId(recordId);
            g.setGranteeType(ref.type());
            g.setGranteeId(ref.type() == GranteeType.ALL ? null : ref.id());
            g.setLevel(level);
            grants.save(g);
        }
    }

    private static boolean matches(AccessGrant g, UUID profileId, UUID dept) {
        return switch (g.getGranteeType()) {
            case ALL -> true;
            case USER -> profileId.equals(g.getGranteeId());
            case DEPARTMENT -> dept != null && dept.equals(g.getGranteeId());
        };
    }
}
