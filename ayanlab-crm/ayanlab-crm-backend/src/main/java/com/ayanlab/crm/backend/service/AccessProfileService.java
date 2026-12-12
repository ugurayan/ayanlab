package com.ayanlab.crm.backend.service;

import com.ayanlab.crm.backend.domain.AccessProfile;
import com.ayanlab.crm.backend.domain.Member;
import com.ayanlab.crm.backend.dto.CrmDtos.AccessProfileRequest;
import com.ayanlab.crm.backend.repository.AccessProfileRepository;
import com.ayanlab.crm.backend.repository.MemberRepository;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;

/** Company-defined access profiles (sets of CRM modules) and their assignment to members. */
@Service
@RequiredArgsConstructor
public class AccessProfileService {

    public record View(UUID id, String name, String description, List<String> modules, int memberCount) {}

    private final AccessProfileRepository profiles;
    private final MemberRepository members;

    @Transactional(readOnly = true)
    public List<View> list(CrmScope s) {
        List<Member> all = members.findByOrgIdOrderByDisplayNameAsc(s.orgId());
        return profiles.findByOrgIdOrderByNameAsc(s.orgId()).stream()
                .map(p -> view(p, (int) all.stream().filter(m -> p.getId().equals(m.getAccessProfileId())).count()))
                .toList();
    }

    @Transactional
    public View create(CrmScope s, AccessProfileRequest r) {
        AccessProfile p = new AccessProfile();
        p.setOrgId(s.orgId());
        p.setOwnerProfileId(s.profileId());
        p.setCreatedBy(s.profileId());
        p.setUpdatedBy(s.profileId());
        apply(p, r);
        return view(profiles.save(p), 0);
    }

    @Transactional
    public View update(CrmScope s, UUID id, AccessProfileRequest r) {
        AccessProfile p = load(s, id);
        apply(p, r);
        p.setUpdatedBy(s.profileId());
        return view(profiles.save(p), countMembers(s, id));
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        AccessProfile p = load(s, id);
        members.findByOrgIdOrderByDisplayNameAsc(s.orgId()).stream()
                .filter(m -> id.equals(m.getAccessProfileId()))
                .forEach(m -> {
                    m.setAccessProfileId(null);
                    members.save(m);
                });
        profiles.delete(p);
    }

    @Transactional
    public Member assign(CrmScope s, UUID memberId, UUID accessProfileId) {
        Member m = members.findById(memberId)
                .filter(x -> s.orgId().equals(x.getOrgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Member not found"));
        if (accessProfileId != null) {
            load(s, accessProfileId);
        }
        m.setAccessProfileId(accessProfileId);
        m.setUpdatedBy(s.profileId());
        return members.save(m);
    }

    /**
     * Modules the given caller may use. {@code null} means unrestricted (administrators, or members without a profile).
     */
    @Transactional(readOnly = true)
    public Set<String> allowedModules(CrmScope s) {
        if (s.admin() || s.has("crm:access:manage")) return null;
        Optional<Member> me = members.findByOrgIdAndProfileId(s.orgId(), s.profileId());
        if (me.isEmpty() || me.get().getAccessProfileId() == null) return null;
        return profiles.findByIdAndOrgId(me.get().getAccessProfileId(), s.orgId())
                .map(p -> Set.copyOf(AccessModules.parse(p.getModules())))
                .orElse(null);
    }

    /** Throws {@link ModuleAccessDeniedException} when a restricted caller touches a module outside their profile. */
    public void assertAllowed(CrmScope s, String module) {
        if (module == null) return;
        Set<String> allowed = allowedModules(s);
        if (allowed != null && !allowed.contains(module)) {
            throw new ModuleAccessDeniedException(module);
        }
    }

    private void apply(AccessProfile p, AccessProfileRequest r) {
        String name = r.name() == null ? "" : r.name().trim();
        if (name.isEmpty()) throw new BadRequestException("Profile name is required");
        if (name.length() > 120) throw new BadRequestException("Profile name is too long");
        List<String> keys = r.modules() == null ? List.of() : r.modules().stream().distinct().toList();
        for (String k : keys) {
            if (!AccessModules.isKnown(k)) throw new BadRequestException("Unknown module: " + k);
        }
        p.setName(name);
        p.setDescription(r.description() == null || r.description().isBlank() ? null : r.description().trim());
        p.setModules(AccessModules.join(keys));
    }

    private AccessProfile load(CrmScope s, UUID id) {
        return profiles.findByIdAndOrgId(id, s.orgId())
                .orElseThrow(() -> new ResourceNotFoundException("Access profile not found"));
    }

    private int countMembers(CrmScope s, UUID profileId) {
        return (int) members.findByOrgIdOrderByDisplayNameAsc(s.orgId()).stream()
                .filter(m -> profileId.equals(m.getAccessProfileId())).count();
    }

    private static View view(AccessProfile p, int memberCount) {
        return new View(p.getId(), p.getName(), p.getDescription(), AccessModules.parse(p.getModules()), memberCount);
    }
}
