package com.example.app.repository;

import com.example.app.entity.TypeDevis;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface TypeDevisRepository extends JpaRepository<TypeDevis, Long> {
    @Query(value = "SELECT * FROM TypeDevis ORDER BY id ASC", nativeQuery = true)
    List<TypeDevis> listAllOrderedByIdAsc();

    @Override
    @Query(value = "SELECT * FROM TypeDevis WHERE id = :id", nativeQuery = true)
    Optional<TypeDevis> findById(@Param("id") Long id);
}
