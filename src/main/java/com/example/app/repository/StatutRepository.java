package com.example.app.repository;

import com.example.app.entity.Statut;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface StatutRepository extends JpaRepository<Statut, Long> {
    @Query(value = "SELECT * FROM Statut ORDER BY id ASC", nativeQuery = true)
    List<Statut> listAllOrderedByIdAsc();

    
    
   

    @Override
    @Query(value = "SELECT * FROM Statut WHERE id = :id", nativeQuery = true)
    Optional<Statut> findById(@Param("id") Long id);
}
