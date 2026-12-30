package com.ayanlab.core.infra.gcp;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.nio.file.Files;
import java.nio.file.Path;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.util.Base64;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Reads a service-account file from an explicit path. A throwaway RSA key is generated, so no secret is used. */
class GcpServiceAccountTest {

    @TempDir
    Path dir;

    private Path writeKey(String projectId) throws Exception {
        KeyPairGenerator gen = KeyPairGenerator.getInstance("RSA");
        gen.initialize(2048);
        KeyPair pair = gen.generateKeyPair();
        String pem = "-----BEGIN PRIVATE KEY-----\n"
                + Base64.getMimeEncoder(64, "\n".getBytes()).encodeToString(pair.getPrivate().getEncoded())
                + "\n-----END PRIVATE KEY-----\n";
        String json = """
                {"type":"service_account","project_id":"%s","private_key_id":"test",
                 "private_key":"%s","client_email":"svc@%s.iam.gserviceaccount.com",
                 "client_id":"1","token_uri":"https://oauth2.googleapis.com/token"}
                """.formatted(projectId, pem.replace("\n", "\\n"), projectId);
        Path file = dir.resolve("gcp-service-account.json");
        Files.writeString(file, json);
        return file;
    }

    @Test
    void readsCredentialsAndProjectFromExplicitPath() throws Exception {
        Path file = writeKey("ayan-test-project");
        GcpServiceAccount.Loaded loaded = GcpServiceAccount.load(file.toString());
        assertNotNull(loaded.credentials());
        assertEquals("ayan-test-project", loaded.projectId());
    }

    @Test
    void configuredProjectWinsOverKeyFile() throws Exception {
        Path file = writeKey("from-file");
        assertEquals("configured", GcpServiceAccount.projectId("configured", file.toString()));
        assertEquals("from-file", GcpServiceAccount.projectId("", file.toString()));
    }

    @Test
    void missingFileFailsWithClearMessage() {
        IllegalStateException e = assertThrows(IllegalStateException.class,
                () -> GcpServiceAccount.load(dir.resolve("nope.json").toString()));
        assertEquals(true, e.getMessage().contains("service account"));
    }
}
