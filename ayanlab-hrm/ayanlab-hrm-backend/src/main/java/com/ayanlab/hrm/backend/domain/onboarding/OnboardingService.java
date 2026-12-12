package com.ayanlab.hrm.backend.domain.onboarding;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.hrm.backend.domain.review.ReviewItemService;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class OnboardingService {

    private final OnboardingStepRepository steps;
    private final ReviewItemService reviewItems;

    private static final List<String[]> DEFAULTS = List.of(
            new String[] {"identity", "Identity attestation", "Confirm legal work eligibility"},
            new String[] {"tax_stub", "Tax / payout info", "Display-only stub — no payment in MVP"},
            new String[] {"emergency", "Emergency contact", "Name and phone for emergencies"});

    @Transactional
    public List<OnboardingStepEntity> listOrSeed(CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        List<OnboardingStepEntity> existing = steps.findByWorkerIdOrderByCreatedAtAsc(workerId);
        if (!existing.isEmpty()) {
            return existing;
        }
        for (String[] row : DEFAULTS) {
            OnboardingStepEntity s = new OnboardingStepEntity();
            s.setWorkerId(workerId);
            s.setCode(row[0]);
            s.setTitle(row[1]);
            s.setDescription(row[2]);
            s.setStatus("pending");
            steps.save(s);
        }
        return steps.findByWorkerIdOrderByCreatedAtAsc(workerId);
    }

    @Transactional
    public OnboardingStepEntity submit(String code, String payloadKey, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        listOrSeed(ctx);
        OnboardingStepEntity step = steps
                .findByWorkerIdAndCode(workerId, code)
                .orElseThrow(() -> new BadRequestException("onboarding step not found"));
        step.setPayloadKey(payloadKey);
        step.setStatus("submitted");
        steps.save(step);
        reviewItems.enqueue("onboarding_document", workerId, payloadKey, step.getId(), ctx);
        step.setStatus("submitted");
        return steps.save(step);
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
