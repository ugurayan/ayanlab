package com.ayanlab.hrm.backend.domain.review;

import com.ayanlab.hrm.backend.domain.attire.AttireSubmissionRepository;
import com.ayanlab.hrm.backend.domain.employer.EmployerVerificationRepository;
import com.ayanlab.hrm.backend.domain.onboarding.OnboardingStepRepository;
import com.ayanlab.hrm.backend.domain.position.PositionAccessService;
import com.ayanlab.hrm.backend.domain.referral.BusinessSuggestionRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShiftService;
import com.ayanlab.hrm.backend.domain.skill.CertificateSubmissionRepository;
import com.ayanlab.hrm.backend.domain.skill.SkillAssessmentRepository;
import java.util.UUID;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
public class ReviewSideEffects {

    private final PositionAccessService positionAccess;
    private final MarketplaceShiftService shifts;
    private final AttireSubmissionRepository attire;
    private final SkillAssessmentRepository skills;
    private final CertificateSubmissionRepository certs;
    private final EmployerVerificationRepository employerVerifs;
    private final OnboardingStepRepository onboarding;
    private final BusinessSuggestionRepository suggestions;

    public ReviewSideEffects(
            @Lazy PositionAccessService positionAccess,
            @Lazy MarketplaceShiftService shifts,
            AttireSubmissionRepository attire,
            SkillAssessmentRepository skills,
            CertificateSubmissionRepository certs,
            EmployerVerificationRepository employerVerifs,
            OnboardingStepRepository onboarding,
            BusinessSuggestionRepository suggestions) {
        this.positionAccess = positionAccess;
        this.shifts = shifts;
        this.attire = attire;
        this.skills = skills;
        this.certs = certs;
        this.employerVerifs = employerVerifs;
        this.onboarding = onboarding;
        this.suggestions = suggestions;
    }

    @Transactional
    public void afterDecision(ReviewItemEntity item, String decision) {
        UUID ref = item.getRefEntityId();
        if (ref == null) {
            return;
        }
        String status = "approve".equals(decision)
                ? "approved"
                : "request_info".equals(decision) ? "needs_info" : "rejected";
        switch (item.getItemType()) {
            case "position_application" -> positionAccess.onReviewDecided(ref, decision);
            case "employer_shift" -> {
                if ("approve".equals(decision)) {
                    shifts.publishAfterReview(ref);
                }
            }
            case "attire_photo" -> attire.findById(ref).ifPresent(a -> {
                a.setStatus("approve".equals(decision) ? "approved" : "rejected");
                attire.save(a);
            });
            case "skill_video", "skill_phone" -> skills.findById(ref).ifPresent(s -> {
                s.setStatus("approve".equals(decision) ? "approved" : "rejected");
                skills.save(s);
            });
            case "certificate" -> certs.findById(ref).ifPresent(c -> {
                c.setStatus("approve".equals(decision) ? "approved" : "rejected");
                certs.save(c);
            });
            case "employer_org" -> employerVerifs.findById(ref).ifPresent(e -> {
                e.setStatus(status);
                employerVerifs.save(e);
            });
            case "onboarding_document" -> onboarding.findById(ref).ifPresent(o -> {
                o.setStatus("approve".equals(decision) ? "approved" : "rejected");
                onboarding.save(o);
            });
            case "business_contribute" -> suggestions.findById(ref).ifPresent(s -> {
                s.setStatus("approve".equals(decision) ? "approved" : "rejected");
                suggestions.save(s);
            });
            default -> {
                // no-op
            }
        }
    }
}
