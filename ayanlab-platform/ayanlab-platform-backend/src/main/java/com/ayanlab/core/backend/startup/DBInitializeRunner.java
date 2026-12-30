package com.ayanlab.core.backend.startup;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

/**
 * Runs at startup and only prints a notice. It does not create tables.
 * Why: schema creation is left to Hibernate (spring.jpa.hibernate.ddl-auto=update). The old SQL scripts are
 * disabled, so this runner just warns if platform.db.init-on-startup or the rename option is set, which no longer
 * does anything.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Component
public class DBInitializeRunner implements CommandLineRunner {

    @Value("${platform.db.init-on-startup:false}")
    private boolean initOnStartup;

    @Value("${platform.db.rename-on-startup:false}")
    private boolean renameOnStartup;

    @Override
    public void run(String... args) {
        if (initOnStartup || renameOnStartup) {
            System.out.println("[DBInitializeRunner] SQL scripts are disabled. Hibernate/JPA will manage schema creation (spring.jpa.hibernate.ddl-auto=update).\nIf you previously relied on manual SQL, set platform.db.init-on-startup and ensure scripts exist.");
        }
    }
}
