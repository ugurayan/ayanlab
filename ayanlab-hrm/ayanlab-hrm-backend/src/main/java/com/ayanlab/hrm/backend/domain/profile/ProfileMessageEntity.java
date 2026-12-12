package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.hrm.backend.domain.DomainEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.UUID;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/**
 * Profile-scoped mailbox. Schema reserved; composer UX later.
 * Shape: from, to[], subject, body, bcc[], cc[], referenceId, attachments[].
 */
@Getter
@Setter
@Entity
@Table(name = "ProfileMessage")
public class ProfileMessageEntity extends DomainEntity {

    @Column(name = "profileId", nullable = false)
    private UUID profileId;

    @Column(name = "fromAddress")
    private String fromAddress;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "toAddresses", columnDefinition = "jsonb")
    private String toAddressesJson;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "ccAddresses", columnDefinition = "jsonb")
    private String ccAddressesJson;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "bccAddresses", columnDefinition = "jsonb")
    private String bccAddressesJson;

    private String subject;

    @Column(columnDefinition = "text")
    private String body;

    /** Previous message id in a thread. */
    @Column(name = "referenceId")
    private UUID referenceId;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(columnDefinition = "jsonb")
    private String attachmentsJson;
}
