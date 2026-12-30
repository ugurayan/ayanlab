package com.ayanlab.core.entity;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

@Entity
@Table(
        name = "UserOauthIdentity",
        schema = "core",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "UK_UserOauthIdentity_app_provider_subject",
                        columnNames = {"appId", "provider", "providerUserId"}
                )
        },
        indexes = {
                @Index(name = "IX_UserOauthIdentity_userId", columnList = "userId")
        }
)
/**
 * The link between a user and an account at a social provider (provider and the provider's user id), with
 * the email, display name and picture last seen. Used to recognise returning users on social sign-in.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserOauthIdentity extends BaseEntity {

    @JsonProperty("userId")
    @Column(nullable = false, name = "userId")
    private UUID userId;

    @JsonProperty("appId")
    @Column(nullable = false, name = "appId")
    private UUID appId;

    /** google | facebook | github | linkedin */
    @JsonProperty("provider")
    @Column(nullable = false, name = "provider", length = 32)
    private String provider;

    @JsonProperty("providerUserId")
    @Column(nullable = false, name = "providerUserId", length = 191)
    private String providerUserId;

    @JsonProperty("email")
    @Column(name = "email")
    private String email;

    @JsonProperty("displayName")
    @Column(name = "displayName")
    private String displayName;

    @JsonProperty("avatarUrl")
    @Column(name = "avatarUrl", length = 1024)
    private String avatarUrl;
}
