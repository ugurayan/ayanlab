package com.ayanlab.security.service;

import com.ayanlab.core.config.JwtConfig;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.enums.ClientTypeEnum;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import com.ayanlab.security.util.JwtSigningKeys;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.util.UUID;

/**
 * Parses and validates JWTs signed with the platform secret. It has no database access, so the
 * product backends can use it too.
 *
 * parseToken() throws when the token is invalid or expired. isTokenValid() returns false instead.
 * buildCoreContextFromToken() reads the claims (app id, user, profile, org, platform) into a CoreContext.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
@Service
@RequiredArgsConstructor
public class JwtTokenParser {

    private final JwtConfig jwtConfig;

    public Claims parseToken(String token) {
        return Jwts.parser().setSigningKey(getSigningKey()).build().parseClaimsJws(token).getBody();
    }

    public boolean isTokenValid(String token) {
        try {
            parseToken(token);
            return true;
        } catch (JwtException e) {
            return false;
        }
    }

    public CoreContext buildCoreContextFromToken(String token) {
        Claims c = parseToken(token);
        CoreContext.CoreContextBuilder builder = CoreContext.builder();
        try {
            Object aid = c.get("aid");
            if (aid != null) builder.appId(UUID.fromString(aid.toString()));
        } catch (Exception ignored) {}
        try {
            Object uid = c.get("uid");
            if (uid != null) builder.userId(UUID.fromString(uid.toString()));
        } catch (Exception ignored) {}
        try {
            Object pid = c.get("pid");
            if (pid != null) builder.profileId(UUID.fromString(pid.toString()));
        } catch (Exception ignored) {}
        try {
            Object oid = c.get("oid");
            if (oid != null) builder.orgId(UUID.fromString(oid.toString()));
        } catch (Exception ignored) {}
        try {
            Object plat = c.get("platform");
            if (plat != null) builder.clientType(ClientTypeEnum.valueOf(plat.toString()));
        } catch (Exception ignored) {
            builder.clientType(ClientTypeEnum.Web);
        }
        return builder.token(token).build();
    }

    private SecretKey getSigningKey() {
        return JwtSigningKeys.hmacShaKeyFromSecret(jwtConfig.getSecret());
    }
}