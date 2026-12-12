package com.ayanlab.hrm.backend.domain.skill;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import java.time.Instant;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class SkillAssessmentService {

    private final MarketplaceSkillRepository skills;
    private final SkillAssessmentRepository assessments;
    private final CertificateSubmissionRepository certificates;
    private final ReviewItemService reviewItems;

    @Transactional(readOnly = true)
    public List<MarketplaceSkill> list(UUID categoryId) {
        if (categoryId == null) {
            return skills.findAll();
        }
        return skills.findByCategoryId(categoryId);
    }

    @Transactional
    public SkillAssessmentEntity assess(UUID skillId, String method, String mediaKey, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        if (!skills.existsById(skillId)) {
            throw new BadRequestException("skill not found");
        }
        if (!"phone".equals(method) && !"video".equals(method)) {
            throw new BadRequestException("method must be phone or video");
        }
        SkillAssessmentEntity a = new SkillAssessmentEntity();
        a.setWorkerId(workerId);
        a.setSkillId(skillId);
        a.setMethod(method);
        a.setMediaKey(mediaKey);
        a.setStatus("submitted");
        a.setSubmittedAt(Instant.now());
        assessments.save(a);
        String type = "phone".equals(method) ? "skill_phone" : "skill_video";
        reviewItems.enqueue(type, workerId, mediaKey, a.getId(), ctx);
        a.setStatus("in_review");
        return assessments.save(a);
    }

    @Transactional
    public CertificateSubmissionEntity submitCertificate(
            String type, String issuer, String documentKey, LocalDate expiresOn, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        CertificateSubmissionEntity c = new CertificateSubmissionEntity();
        c.setWorkerId(workerId);
        c.setType(type);
        c.setIssuer(issuer);
        c.setDocumentKey(documentKey);
        c.setExpiresOn(expiresOn);
        c.setStatus("pending");
        certificates.save(c);
        reviewItems.enqueue("certificate", workerId, documentKey, c.getId(), ctx);
        return c;
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
