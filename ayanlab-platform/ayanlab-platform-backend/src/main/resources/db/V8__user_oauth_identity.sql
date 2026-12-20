-- Reference DDL for OAuth identities (Hibernate ddl-auto may apply entity directly).
-- PostgreSQL · schema: core

CREATE TABLE IF NOT EXISTS core."UserOauthIdentity" (
    id UUID PRIMARY KEY,
    "userId" UUID NOT NULL,
    "appId" UUID NOT NULL,
    provider VARCHAR(32) NOT NULL,
    "providerUserId" VARCHAR(191) NOT NULL,
    email VARCHAR(255),
    "displayName" VARCHAR(255),
    "avatarUrl" VARCHAR(1024),
    "createdAt" TIMESTAMPTZ,
    "updatedAt" TIMESTAMPTZ,
    "createdBy" UUID,
    "updatedBy" UUID,
    "isActive" BOOLEAN DEFAULT TRUE,
    "isDeleted" BOOLEAN DEFAULT FALSE,
    "isApproved" BOOLEAN DEFAULT FALSE,
    "approvedBy" UUID,
    "approvedAt" TIMESTAMPTZ,
    CONSTRAINT "UK_UserOauthIdentity_app_provider_subject" UNIQUE ("appId", provider, "providerUserId")
);

CREATE INDEX IF NOT EXISTS "IX_UserOauthIdentity_userId" ON core."UserOauthIdentity" ("userId");
