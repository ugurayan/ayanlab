package com.ayanlab.hrm.backend.domain.job;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.hrm.backend.infra.HrmDomainEventPublisher;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class MarketplaceJobService {

    private final MarketplaceJobPostingRepository jobs;
    private final MarketplaceJobApplicationRepository applications;
    private final HrmDomainEventPublisher events;

    @Transactional(readOnly = true)
    public List<MarketplaceJobPosting> listOpen(boolean interviewsOnly, boolean easyOnly) {
        return jobs.findOpen(interviewsOnly, easyOnly);
    }

    @Transactional
    public MarketplaceJobApplication apply(UUID jobId, boolean easyApply, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        MarketplaceJobPosting job =
                jobs.findById(jobId).orElseThrow(() -> new BadRequestException("job not found"));
        if (!"open".equals(job.getStatus())) {
            throw new CoreException("JOB_CLOSED", "Job is closed");
        }
        if (applications.findByJobIdAndWorkerId(jobId, workerId).isPresent()) {
            throw new CoreException("ALREADY_APPLIED", "Already applied");
        }
        MarketplaceJobApplication app = new MarketplaceJobApplication();
        app.setJobId(jobId);
        app.setWorkerId(workerId);
        app.setEasyApply(easyApply || job.isEasyApply());
        app.setStatus("applied");
        applications.save(app);
        events.publish(
                "job.application.created",
                job.getOrgId(),
                ctx.getCorrelationId() == null ? null : ctx.getCorrelationId().toString(),
                app.getId().toString(),
                Map.of(
                        "applicationId",
                        app.getId().toString(),
                        "jobId",
                        jobId.toString(),
                        "workerId",
                        workerId.toString()));
        return app;
    }

    @Transactional(readOnly = true)
    public List<MarketplaceJobApplication> myApplications(CoreContext ctx) {
        return applications.findByWorkerIdOrderByCreatedAtDesc(requireUser(ctx));
    }

    @Transactional
    public MarketplaceJobPosting create(MarketplaceJobPosting body, CoreContext ctx) {
        MarketplaceJobPosting job = body == null ? new MarketplaceJobPosting() : body;
        job.setId(null);
        job.setStatus("open");
        if (job.getOrgId() == null && ctx.getOrgId() != null) {
            job.setOrgId(ctx.getOrgId());
        }
        return jobs.save(job);
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
