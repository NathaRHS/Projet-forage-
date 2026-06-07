package com.example.app.service;

import com.example.app.entity.DemandeStatut;

import java.time.LocalTime;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface DemandeStatutService {
    void save(DemandeStatut demandeStatut);

    void update(DemandeStatut demandeStatut);

    void delete(Long id);

    DemandeStatut findById(Long id);

    List<DemandeStatut> findAll();

    Optional<DemandeStatut> findLatestByDemandeId(Long demandeId);

    Optional<DemandeStatut> findPreviousForDemande(Long demandeId, LocalDateTime dateStatut, Long demandeStatutId);

    Optional<DemandeStatut> findNextForDemande(Long demandeId, LocalDateTime dateStatut, Long demandeStatutId);

    Optional<DemandeStatut> checkIfAlready(Long demandeId, Long statutId);

    List<Object[]> countByStatutId();

    List<DemandeStatut> findByStatutId(Long statutId);

    Long CalculDuree(LocalDateTime date1, LocalDateTime date2);

    LocalDateTime getLastDate();

    Double CalculDureeComplexe(LocalDateTime date1, LocalDateTime date2, LocalTime heureFidirana, LocalTime heureFivoahana);

    Double CalculDureeTsotra(LocalDateTime date1, LocalDateTime date2);

    Long CompterWeekEnds(LocalDateTime date1, LocalDateTime date2);

    void recalculerDurees(DemandeStatut cible, DemandeStatut precedent, LocalTime heureFidirana, LocalTime heureFivoahana);
}
