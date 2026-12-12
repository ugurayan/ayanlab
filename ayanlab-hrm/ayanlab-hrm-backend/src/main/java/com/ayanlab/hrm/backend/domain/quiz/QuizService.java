package com.ayanlab.hrm.backend.domain.quiz;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.position.PositionAccessService;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class QuizService {

    private final QuizRepository quizzes;
    private final QuizAttemptRepository attempts;
    private final PositionAccessService positionAccess;

    @Transactional(readOnly = true)
    public List<QuizEntity> list(UUID positionId) {
        if (positionId == null) {
            return quizzes.findAll();
        }
        return quizzes.findByPositionId(positionId);
    }

    @Transactional
    public QuizAttemptEntity attempt(UUID quizId, short score, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        QuizEntity quiz = quizzes.findById(quizId).orElseThrow(() -> new BadRequestException("quiz not found"));

        List<QuizAttemptEntity> prior = attempts.findByWorkerIdAndQuizIdOrderByCreatedAtDesc(workerId, quizId);
        if (!prior.isEmpty() && !prior.getFirst().isPassed()) {
            Instant next = prior.getFirst().getCreatedAt().plus(quiz.getRetakeDays(), ChronoUnit.DAYS);
            if (Instant.now().isBefore(next)) {
                throw new BadRequestException("retake not allowed until " + next);
            }
        }

        QuizAttemptEntity attempt = new QuizAttemptEntity();
        attempt.setWorkerId(workerId);
        attempt.setQuizId(quizId);
        attempt.setScore(score);
        attempt.setPassed(score >= quiz.getPassScore());
        attempts.save(attempt);

        if (attempt.isPassed() && quiz.getPositionId() != null) {
            positionAccess.reevaluateAfterCredential(workerId, quiz.getPositionId(), ctx);
        }
        return attempt;
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
