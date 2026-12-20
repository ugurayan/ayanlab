package com.ayanlab.crm.backend.domain;

import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.UUID;

/** A record attached to a feed post: contact, company, file, quote, order, tag or task. Read rights are checked per record. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "crm_post_attachment")
public class PostAttachment extends CrmBaseEntity {

    @Column(nullable = false)
    private UUID postId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RecordType recordType;

    @Column(nullable = false)
    private UUID recordId;
}
