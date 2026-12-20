package com.ayanlab.crm.backend.domain;

import java.time.Instant;
import java.util.UUID;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_ticket")
public class Ticket extends CrmBaseEntity {

    // Requester details when the requester is not (yet) a contact (Teamgram: New request form).

    @Column(length = 200) private String requesterName;

    @Column(length = 200) private String requesterCompany;

    @Column(length = 200) private String requesterEmail;

    @Column(length = 60) private String requesterPhone;

    @Column(nullable=false, length = 200)
    private String subject;

    @Column(columnDefinition = "text")
    private String description;

    @Column(nullable=false, length = 20)
    private String status = "INBOX";

    @Column(nullable=false, length = 10)
    private String priority = "NORMAL";

    @Column(length = 40)
    private String source;

    @Column(length = 40)
    private String type;

    @Column(length = 60)
    private String category;

    private UUID companyId;

    private UUID contactId;

    private UUID assigneeProfileId;

    private Instant resolvedAt;

}
