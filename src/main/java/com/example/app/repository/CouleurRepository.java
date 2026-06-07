package com.example.app.repository;

import com.example.app.entity.Couleur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface CouleurRepository extends JpaRepository<Couleur, Long> {

    @Query(value = "SELECT * FROM Niveau ORDER BY id ASC", nativeQuery = true)
    List<Couleur> listAllOrderedByIdAsc();

    @Override
    @Query(value = "SELECT * FROM Niveau WHERE id = :id", nativeQuery = true)
    Optional<Couleur> findById(@Param("id") Long id);
}
