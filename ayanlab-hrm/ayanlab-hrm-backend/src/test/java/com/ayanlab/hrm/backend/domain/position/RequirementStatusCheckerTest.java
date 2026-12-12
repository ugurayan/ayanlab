package com.ayanlab.hrm.backend.domain.position;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;

import com.ayanlab.hrm.backend.domain.attire.AttireSubmissionRepository;
import com.ayanlab.hrm.backend.domain.quiz.QuizAttemptRepository;
import com.ayanlab.hrm.backend.domain.skill.CertificateSubmissionEntity;
import com.ayanlab.hrm.backend.domain.skill.CertificateSubmissionRepository;
import com.ayanlab.hrm.backend.domain.skill.SkillAssessmentRepository;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class RequirementStatusCheckerTest {

    @Mock
    QuizAttemptRepository quizAttempts;
    @Mock
    SkillAssessmentRepository skillAssessments;
    @Mock
    AttireSubmissionRepository attireSubmissions;
    @Mock
    CertificateSubmissionRepository certificates;

    RequirementStatusChecker checker;
    final UUID workerId = UUID.randomUUID();

    @Test
    void approvedUnexpiredCertificatePasses() {
        checker = newChecker();
        when(certificates.findByWorkerIdAndStatus(workerId, "approved"))
                .thenReturn(List.of(cert("TIPS", LocalDate.now().plusDays(30))));
        assertEquals(List.of(), checker.missingSteps(workerId, List.of(req("certificate", "TIPS"))));
    }

    @Test
    void expiredCertificateIsMissing() {
        checker = newChecker();
        when(certificates.findByWorkerIdAndStatus(workerId, "approved"))
                .thenReturn(List.of(cert("TIPS", LocalDate.now().minusDays(1))));
        assertEquals(1, checker.missingSteps(workerId, List.of(req("certificate", "TIPS"))).size());
    }

    @Test
    void certificateWithoutExpiryPasses() {
        checker = newChecker();
        when(certificates.findByWorkerIdAndStatus(workerId, "approved"))
                .thenReturn(List.of(cert("food handler", null)));
        assertEquals(List.of(), checker.missingSteps(workerId, List.of(req("certificate", "Food Handler"))));
    }

    @Test
    void wrongCertificateTypeIsMissing() {
        checker = newChecker();
        when(certificates.findByWorkerIdAndStatus(workerId, "approved"))
                .thenReturn(List.of(cert("ServSafe", null)));
        assertEquals(1, checker.missingSteps(workerId, List.of(req("certificate", "TIPS"))).size());
    }

    @Test
    void missingRequirementCodeFailsClosed() {
        checker = newChecker();
        assertEquals(1, checker.missingSteps(workerId, List.of(req("certificate", null))).size());
    }

    @Test
    void unknownTypesFailClosed() {
        checker = newChecker();
        // language / education / experience have no typed check yet (P2): must not silently pass.
        assertEquals(1, checker.missingSteps(workerId, List.of(req("language", "en"))).size());
    }

    private RequirementStatusChecker newChecker() {
        return new RequirementStatusChecker(quizAttempts, skillAssessments, attireSubmissions, certificates);
    }

    private static PositionRequirement req(String type, String code) {
        PositionRequirement r = new PositionRequirement();
        r.setPositionId(UUID.randomUUID());
        r.setRequirementType(type);
        r.setRequirementCode(code);
        r.setLabel(type);
        return r;
    }

    private static CertificateSubmissionEntity cert(String type, LocalDate expiresOn) {
        CertificateSubmissionEntity c = new CertificateSubmissionEntity();
        c.setType(type);
        c.setStatus("approved");
        c.setExpiresOn(expiresOn);
        return c;
    }
}
