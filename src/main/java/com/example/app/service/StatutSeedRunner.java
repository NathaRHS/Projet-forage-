package com.example.app.service;

import com.example.app.constants.StatutIds;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class StatutSeedRunner implements ApplicationRunner {

    private final JdbcTemplate jdbcTemplate;

    public StatutSeedRunner(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void run(ApplicationArguments args) {
        seedStatut(StatutIds.DEMANDE_CREEE, "Demande creee", "Demande creee");
        seedStatut(StatutIds.DEVIS_ETUDE_ACCEPTE, "Devis etude accepte", "Devis etude accepte");
        seedStatut(StatutIds.DEVIS_ETUDE_REFUSE, "Devis etude refuse", "Devis etude refuse");
        seedStatut(StatutIds.DEVIS_FORAGE_CREE, "Devis forage cree", "Devis forage cree");
        seedStatut(StatutIds.DEVIS_FORAGE_ACCEPTE, "Devis forage accepte", "Devis forage accepte");
        seedStatut(StatutIds.DEVIS_FORAGE_REFUSE, "Devis forage refuse", "Devis forage refuse");
    }

    private void seedStatut(long id, String nomStatut, String observation) {
        jdbcTemplate.update(
                "INSERT INTO Statut (id, nom_statut, observation) VALUES (?, ?, ?) " +
                        "ON DUPLICATE KEY UPDATE nom_statut = VALUES(nom_statut)",
                id,
                nomStatut,
                observation == null ? "" : observation
        );
    }
}
