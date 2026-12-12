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
@Table(name = "MarketplaceQuiz")
public class QuizEntity extends DomainEntity {

    @Column(nullable = false)
    private String name;

    @Column(name = "passScore")
    private short passScore = 70;

    @Column(name = "retakeDays")
    private short retakeDays = 7;

    @Column(name = "positionId")
    private UUID positionId;

    @Column(columnDefinition = "text")
    private String questionsJson;
}
