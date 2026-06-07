package com.example.app.repository;

import com.example.app.entity.DetailDevis;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

public interface DetailDevisRepository extends JpaRepository<DetailDevis, Long> {

    @Query(value = "SELECT * FROM DetailDevis ORDER BY id ASC", nativeQuery = true)
    List<DetailDevis> listAllOrderedByIdAsc();

    @Query(
            value = "SELECT * FROM DetailDevis WHERE devis_id = :devisId ORDER BY id ASC",
            nativeQuery = true
    )
    List<DetailDevis> listByDevisIdOrderedByIdAsc(@Param("devisId") Long devisId);

    @Override
    @Query(value = "SELECT * FROM DetailDevis WHERE id = :id", nativeQuery = true)
    Optional<DetailDevis> findById(@Param("id") Long id);

    @Query(
            value = "SELECT COALESCE(SUM(prix * quantite), 0.00) FROM DetailDevis",
            nativeQuery = true
    )
    BigDecimal calculChiffreAffaire();

        @Query(
                value = "SELECT * FROM DetailDevis WHERE devis_id = :devisId",
                nativeQuery = true
        )
        List<DetailDevis> findByDevisIdWithCalcul(@Param("devisId") Long devisId);

}
