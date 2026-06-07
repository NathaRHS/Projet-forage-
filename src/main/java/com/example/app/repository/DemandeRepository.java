package com.example.app.repository;

import com.example.app.entity.Demande;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface DemandeRepository extends JpaRepository<Demande, Long> {
    @Query(value = "SELECT * FROM Demande ORDER BY id ASC", nativeQuery = true)
    List<Demande> listAllOrderedByIdAsc();

    @Override
    @Query(value = "SELECT * FROM Demande WHERE id = :id", nativeQuery = true)
    Optional<Demande> findById(@Param("id") Long id);

    @Query(value = "SELECT * FROM Demande WHERE client_id = :clientId", nativeQuery = true)
    List<Demande> findByClientId(@Param("clientId") Long clientId);
}
