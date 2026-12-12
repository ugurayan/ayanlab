package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Department;
import com.ayanlab.crm.backend.domain.Member;
import com.ayanlab.crm.backend.dto.CrmDtos.DepartmentRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.MemberRequest;
import com.ayanlab.crm.backend.repository.DepartmentRepository;
import com.ayanlab.crm.backend.repository.MemberRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Departments and members (people who work in the CRM). Members are linked to platform profiles. */
@Service
@RequiredArgsConstructor
public class DirectoryService {

    private final DepartmentRepository departments;
    private final MemberRepository members;

    @Transactional(readOnly = true)
    public List<Department> departments(CrmScope s) {
        return departments.findByOrgIdOrderByNameAsc(s.orgId());
    }

    @Transactional
    public Department createDepartment(CrmScope s, DepartmentRequest r) {
        Department d = new Department();
        d.setOrgId(s.orgId());
        d.setOwnerProfileId(s.profileId());
        d.setCreatedBy(s.profileId());
        d.setUpdatedBy(s.profileId());
        d.setName(required(r.name(), "Department name"));
        d.setCode(trimOrNull(r.code()));
        return departments.save(d);
    }

    @Transactional
    public Department updateDepartment(CrmScope s, UUID id, DepartmentRequest r) {
        Department d = loadDepartment(s, id);
        d.setName(required(r.name(), "Department name"));
        d.setCode(trimOrNull(r.code()));
        d.setUpdatedBy(s.profileId());
        return departments.save(d);
    }

    @Transactional
    public void deleteDepartment(CrmScope s, UUID id) {
        Department d = loadDepartment(s, id);
        members.findByOrgIdOrderByDisplayNameAsc(s.orgId()).stream()
                .filter(m -> id.equals(m.getDepartmentId()))
                .forEach(m -> {
                    m.setDepartmentId(null);
                    members.save(m);
                });
        departments.delete(d);
    }

    @Transactional(readOnly = true)
    public List<Member> members(CrmScope s) {
        return members.findByOrgIdOrderByDisplayNameAsc(s.orgId());
    }

    @Transactional(readOnly = true)
    public Optional<Member> me(CrmScope s) {
        return members.findByOrgIdAndProfileId(s.orgId(), s.profileId());
    }

    @Transactional
    public Member updateMember(CrmScope s, UUID id, MemberRequest r) {
        Member m = members.findById(id).filter(x -> x.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Member", "id", id));
        if (r.departmentId() != null) {
            loadDepartment(s, r.departmentId());
        }
        if (r.departmentId() != null) {
            m.setDepartmentId(r.departmentId());
        }
        if (r.displayName() != null && !r.displayName().isBlank()) m.setDisplayName(r.displayName().trim());
        if (r.jobTitle() != null) m.setJobTitle(trimOrNull(r.jobTitle()));
        if (r.active() != null) m.setActive(r.active());
        m.setUpdatedBy(s.profileId());
        return members.save(m);
    }

    private Department loadDepartment(CrmScope s, UUID id) {
        return departments.findById(id).filter(d -> d.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Department", "id", id));
    }
}
