package com.ayanlab.hrm.backend.domain.quiz;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.annotation.RequirePermission;
import com.ayanlab.core.controller.BaseController;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/hrm/api/quizzes")
@RequiredArgsConstructor
@Tag(name = "HRM · Quizzes", description = "B1-07 quiz definition + attempts")
public class QuizController extends BaseController {

    private static final String BASE = "/hrm/api/quizzes";
    private final QuizService service;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:quizzes:read")
    public ResponseEntity<ApiResponse<List<QuizEntity>>> list(
            @RequestParam(required = false) UUID position_id, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "quiz-list", "GET", BASE, headers, null, Map.of("position_id", position_id));
        try {
            return ok(service.list(position_id), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(
            value = "/{id}/attempts",
            consumes = MediaType.APPLICATION_JSON_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE)
    @RequirePermission("hrm:quizzes:create")
    public ResponseEntity<ApiResponse<QuizAttemptEntity>> attempt(
            @PathVariable UUID id, @RequestBody AttemptBody body, @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call =
                tracedCall(log, "quiz-attempt", "POST", BASE + "/{id}/attempts", headers, body, Map.of("id", id));
        try {
            QuizAttemptEntity data = service.attempt(id, body.score(), call.context());
            call.trace().success(Map.of("passed", data.isPassed()));
            return createdBody(data, "Attempt recorded", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    public record AttemptBody(short score) {}
}
