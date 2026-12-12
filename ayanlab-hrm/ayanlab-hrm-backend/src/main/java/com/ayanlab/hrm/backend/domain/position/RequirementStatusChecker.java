package com.ayanlab.hrm.backend.domain.position;

import com.ayanlab.hrm.backend.domain.attire.AttireSubmissionRepository;
import com.ayanlab.hrm.backend.domain.quiz.QuizAttemptRepository;
import com.ayanlab.hrm.backend.domain.skill.CertificateSubmissionRepository;
import com.ayanlab.hrm.backend.domain.skill.SkillAssessmentRepository;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class RequirementStatusChecker {

    private final QuizAttemptRepository quizAttempts;
    private final SkillAssessmentRepository skillAssessments;
    private final AttireSubmissionRepository attireSubmissions;
    private final CertificateSubmissionRepository certificates;

    public List<Map<String, Object>> missingSteps(UUID workerId, List<PositionRequirement> reqs) {
        List<Map<String, Object>> missing = new ArrayList<>();
        for (PositionRequirement req : reqs) {
            if (!req.isRequired()) {
                continue;
            }
            boolean ok = switch (req.getRequirementType()) {
                case "quiz" -> req.getRequirementRef() != null
                        && quizAttempts
                                .findFirstByWorkerIdAndQuizIdAndPassedTrue(workerId, req.getRequirementRef())
                                .isPresent();
                case "skill" -> req.getRequirementRef() != null
                        && skillAssessments
                                .findFirstByWorkerIdAndSkillIdAndStatus(
                                        workerId, req.getRequirementRef(), "approved")
                                .isPresent();
                case "attire" -> req.getRequirementRef() != null
                        && attireSubmissions
                                .findFirstByWorkerIdAndAttireTypeIdAndStatus(
                                        workerId, req.getRequirementRef(), "approved")
                                .isPresent();
                case "certificate" -> hasValidCertificate(workerId, req.getRequirementCode());
                // TODO(L0-01 follow-up): onboarding / verification still pass as stubs.
                case "onboarding", "verification" -> true;
                // Fail closed: unknown types (language, education, experience until P2 typed schema)
                // must not silently pass.
                default -> false;
            };
            if (!ok) {
                Map<String, Object> step = new HashMap<>();
                step.put("requirementType", req.getRequirementType());
                step.put("requirementRef", req.getRequirementRef());
                step.put("label", req.getLabel());
                step.put("status", "missing");
                missing.add(step);
            }
        }
        return missing;
    }

    /** Approved, not expired (expiresOn null = no expiry), type matches requirementCode (case-insensitive). */
    boolean hasValidCertificate(UUID workerId, String code) {
        if (code == null || code.isBlank()) {
            return false;
        }
        LocalDate today = LocalDate.now();
        return certificates.findByWorkerIdAndStatus(workerId, "approved").stream()
                .anyMatch(c -> code.trim().equalsIgnoreCase(c.getType() == null ? "" : c.getType().trim())
                        && (c.getExpiresOn() == null || !c.getExpiresOn().isBefore(today)));
    }
}
