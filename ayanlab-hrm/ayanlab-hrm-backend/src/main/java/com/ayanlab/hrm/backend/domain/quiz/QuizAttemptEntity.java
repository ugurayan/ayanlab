package com.ayanlab.hrm.backend.domain.quiz;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "QuizAttempt")
public class QuizAttemptEntity extends DomainEntity {

    @Column(name = "workerId", nullable = false)
    private UUID workerId;

    @Column(name = "quizId", nullable = false)
    private UUID quizId;

    private short score;

    private boolean passed;
}
