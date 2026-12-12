package com.ayanlab.hrm.backend.domain.position;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Admin catalogue of positions (job definitions) and their requirements. */
@Service
@RequiredArgsConstructor
public class MarketplacePositionService {

    private static final Set<String> REQUIREMENT_TYPES =
            Set.of("quiz", "skill", "attire", "certificate", "onboarding", "verification");

    private final MarketplacePositionRepository positions;
    private final PositionRequirementRepository requirements;

    public record PositionUpsert(
            String name, String category, Long avgHourlyCents, UUID jobRoleId, Boolean active, Boolean clearJobRole) {}

    public record RequirementUpsert(
            String requirementType, UUID requirementRef, String requirementCode, String label, Boolean required) {}

    @Transactional(readOnly = true)
    public List<MarketplacePosition> list() {
        return positions.findAll();
    }

    @Transactional
    public MarketplacePosition create(PositionUpsert body) {
        if (body.name() == null || body.name().isBlank()) {
            throw new BadRequestException("name is required");
        }
        MarketplacePosition p = new MarketplacePosition();
        p.setName(body.name().trim());
        p.setCategory(body.category());
        p.setAvgHourlyCents(body.avgHourlyCents());
        p.setJobRoleId(body.jobRoleId());
        if (body.active() != null) {
            p.setActive(body.active());
        }
        return positions.save(p);
    }

    @Transactional
    public MarketplacePosition update(UUID id, PositionUpsert body) {
        MarketplacePosition p =
                positions.findById(id).orElseThrow(() -> new ResourceNotFoundException("position not found"));
        if (body.name() != null) {
            if (body.name().isBlank()) {
                throw new BadRequestException("name cannot be blank");
            }
            p.setName(body.name().trim());
        }
        if (body.category() != null) {
            p.setCategory(body.category());
        }
        if (body.avgHourlyCents() != null) {
            p.setAvgHourlyCents(body.avgHourlyCents());
        }
        if (Boolean.TRUE.equals(body.clearJobRole())) {
            p.setJobRoleId(null);
        } else if (body.jobRoleId() != null) {
            p.setJobRoleId(body.jobRoleId());
        }
        if (body.active() != null) {
            p.setActive(body.active());
        }
        return positions.save(p);
    }

    @Transactional(readOnly = true)
    public List<PositionRequirement> requirementsOf(UUID positionId) {
        positions.findById(positionId).orElseThrow(() -> new ResourceNotFoundException("position not found"));
        return requirements.findByPositionId(positionId);
    }

    @Transactional
    public PositionRequirement addRequirement(UUID positionId, RequirementUpsert body) {
        positions.findById(positionId).orElseThrow(() -> new ResourceNotFoundException("position not found"));
        String type = body.requirementType();
        if (type == null || !REQUIREMENT_TYPES.contains(type)) {
            throw new BadRequestException("requirementType must be one of " + REQUIREMENT_TYPES);
        }
        // certificate: matched by text code; quiz/skill/attire: by catalogue id.
        if ("certificate".equals(type) && (body.requirementCode() == null || body.requirementCode().isBlank())) {
            throw new BadRequestException("requirementCode is required for certificate");
        }
        if (Set.of("quiz", "skill", "attire").contains(type) && body.requirementRef() == null) {
            throw new BadRequestException("requirementRef is required for " + type);
        }
        PositionRequirement r = new PositionRequirement();
        r.setPositionId(positionId);
        r.setRequirementType(type);
        r.setRequirementRef(body.requirementRef());
        r.setRequirementCode(body.requirementCode() == null ? null : body.requirementCode().trim());
        r.setLabel(body.label());
        r.setRequired(body.required() == null || body.required());
        return requirements.save(r);
    }
}
