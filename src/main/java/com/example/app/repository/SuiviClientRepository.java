package com.example.app.repository;

import com.example.app.entity.SuiviClient;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface SuiviClientRepository extends JpaRepository<SuiviClient, Long> {

    @Query(value = "SELECT * FROM SuiviClient ORDER BY id ASC", nativeQuery = true)
    List<SuiviClient> listAllOrderedByIdAsc();

    @Override
    @Query(value = "SELECT * FROM SuiviClient WHERE id = :id", nativeQuery = true)
    Optional<SuiviClient> findById(@Param("id") Long id);
}
