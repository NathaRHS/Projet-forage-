package com.example.app.repository;

import com.example.app.entity.DemandeStatut;
import com.example.app.entity.Statut;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface DemandeStatutRepository extends JpaRepository<DemandeStatut, Long> {

        @Query(value = "SELECT * FROM DemandeStatut ORDER BY id ASC", nativeQuery = true)
        List<DemandeStatut> listAllOrderedByIdAsc();

        @Query(value = "SELECT * FROM DemandeStatut " +
                        "WHERE demande_id = :demandeId " +
                        "ORDER BY date_statut DESC, id DESC " +
                        "LIMIT 1", nativeQuery = true)
        Optional<DemandeStatut> findLatestByDemandeId(
                        @Param("demandeId") Long demandeId);

        @Query(value = "SELECT * FROM DemandeStatut WHERE demande_id = :id AND statut_id = :statutId", nativeQuery = true)
        Optional<DemandeStatut> checkIfAlready(@Param("id") Long id, @Param("statutId") Long statutId);

        @Override
        @Query(value = "SELECT * FROM DemandeStatut WHERE id = :id", nativeQuery = true)
        Optional<DemandeStatut> findById(@Param("id") Long id);

        @Query(value = "SELECT statut_id ,  COUNT(statut_id) as isa FROM DemandeStatut GROUP BY statut_id", nativeQuery = true)
        List<Object[]> countByStatutId();

        @Query(value = "SELECT * FROM DemandeStatut WHERE statut_id = :statutId ORDER BY date_statut DESC, id DESC", nativeQuery = true)
        List<DemandeStatut> findByStatutIdOrderedByDateDesc(@Param("statutId") Long statutId);
        

        @Query(value = "SELECT date_statut FROM DemandeStatut ORDER BY id DESC LIMIT 1",nativeQuery = true)
        LocalDateTime getLastDate();

        @Query(
                value = "SELECT * FROM DemandeStatut " +
                        "WHERE demande_id = :demandeId " +
                        "AND (date_statut < :dateStatut OR (date_statut = :dateStatut AND id < :demandeStatutId)) " +
                        "ORDER BY date_statut DESC, id DESC " +
                        "LIMIT 1",
                nativeQuery = true
        )
        Optional<DemandeStatut> findPreviousForDemande(
                        @Param("demandeId") Long demandeId,
                        @Param("dateStatut") LocalDateTime dateStatut,
                        @Param("demandeStatutId") Long demandeStatutId);

        @Query(
                value = "SELECT * FROM DemandeStatut " +
                        "WHERE demande_id = :demandeId " +
                        "AND (date_statut > :dateStatut OR (date_statut = :dateStatut AND id > :demandeStatutId)) " +
                        "ORDER BY date_statut ASC, id ASC " +
                        "LIMIT 1",
                nativeQuery = true
        )
        Optional<DemandeStatut> findNextForDemande(
                        @Param("demandeId") Long demandeId,
                        @Param("dateStatut") LocalDateTime dateStatut,
                        @Param("demandeStatutId") Long demandeStatutId);
}

