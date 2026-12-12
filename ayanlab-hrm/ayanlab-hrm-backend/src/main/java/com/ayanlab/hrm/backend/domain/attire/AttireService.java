package com.ayanlab.hrm.backend.domain.attire;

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
public class AttireService {

    private final AttireTypeRepository types;
    private final AttireSubmissionRepository submissions;
    private final ReviewItemService reviewItems;

    @Transactional(readOnly = true)
    public List<AttireTypeEntity> listTypes() {
        return types.findAll();
    }

    @Transactional
    public AttireSubmissionEntity submit(UUID attireTypeId, String photoKey, CoreContext ctx) {
        UUID workerId = requireUser(ctx);
        if (!types.existsById(attireTypeId)) {
            throw new BadRequestException("attire type not found");
        }
        AttireSubmissionEntity sub = new AttireSubmissionEntity();
        sub.setWorkerId(workerId);
        sub.setAttireTypeId(attireTypeId);
        sub.setPhotoKey(photoKey);
        sub.setStatus("submitted");
        submissions.save(sub);
        reviewItems.enqueue("attire_photo", workerId, photoKey, sub.getId(), ctx);
        sub.setStatus("in_review");
        return submissions.save(sub);
    }

    private static UUID requireUser(CoreContext ctx) {
        if (ctx == null || ctx.getUserId() == null) {
            throw new BadRequestException("authenticated user required");
        }
        return ctx.getUserId();
    }
}
