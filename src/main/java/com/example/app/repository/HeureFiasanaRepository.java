package com.example.app.repository;

import com.example.app.entity.HeureFiasana;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface HeureFiasanaRepository extends JpaRepository<HeureFiasana, Long> {
    @Query(value = "SELECT * FROM HeureFiasana ORDER BY id ASC LIMIT 1", nativeQuery = true)
    List<HeureFiasana> listAllOrderedByIdAsc();

    @Override
    @Query(value = "SELECT * FROM HeureFiasana WHERE id = :id", nativeQuery = true)
    Optional<HeureFiasana> findById(@Param("id") Long id);
}
