package com.example.app.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class ClientBackfillRunner implements ApplicationRunner {

    private static final Logger log = LoggerFactory.getLogger(ClientBackfillRunner.class);

    private final JdbcTemplate jdbcTemplate;

    public ClientBackfillRunner(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void run(ApplicationArguments args) {
        int inserted = jdbcTemplate.update(
                "INSERT INTO Client (id, nom, telephone, email) " +
                        "SELECT DISTINCT d.client_id, CONCAT('Client ', d.client_id), 'A renseigner', NULL " +
                        "FROM Demande d " +
                        "LEFT JOIN Client c ON c.id = d.client_id " +
                        "WHERE d.client_id IS NOT NULL AND c.id IS NULL"
        );

        if (inserted > 0) {
            log.info("Backfill clients: {} client(s) recreated from existing demandes.", inserted);
        }
    }
}
