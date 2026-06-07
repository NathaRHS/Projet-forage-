package com.example.app.repository;

import com.example.app.entity.Parametre;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface ParametreRepository extends JpaRepository<Parametre, Long> {

    @Query(value = "SELECT * FROM Parametre ORDER BY statut_debut_id ASC, statut_fin_id ASC, intervalle1 ASC", nativeQuery = true)
    List<Parametre> listAllOrdered();

    @Query(value = "SELECT * FROM Parametre " +
            "WHERE statut_debut_id = :debutId " +
            "AND statut_fin_id = :finId " +
            "AND :heures >= intervalle1 " +
            "AND :heures <= intervalle2 " +
            "ORDER BY intervalle2 DESC LIMIT 1",
            nativeQuery = true)
    Optional<Parametre> findByStatutsAndHeures(
            @Param("debutId") Long debutId,
            @Param("finId") Long finId,
            @Param("heures") int heures);
}
