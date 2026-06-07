package com.example.app.repository;

import com.example.app.entity.Devis;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface DevisRepository extends JpaRepository<Devis, Long> {

    @Query(value = "SELECT * FROM Devis ORDER BY id ASC", nativeQuery = true)
    List<Devis> listAllOrderedByIdAsc();

    @Override
    @Query(value = "SELECT * FROM Devis WHERE id = :id", nativeQuery = true)
    Optional<Devis> findById(@Param("id") Long id);

    @Query(value = "SELECT * FROM Devis WHERE demande_id = :demandeId", nativeQuery = true)
    List<Devis> findByDemandeId(@Param("demandeId") Long demandeId);
}


