package com.example.app.repository;

import com.example.app.entity.Client;
import org.springframework.data.repository.query.Param;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface ClientRepository extends JpaRepository<Client, Long> {
    @Query(value = "SELECT * FROM Client ORDER BY id ASC", nativeQuery = true)
    List<Client> listAllOrderedByIdAsc();

    @Query(
            value = "SELECT * FROM Client " +
                    "WHERE LOWER(nom) LIKE LOWER(CONCAT('%', :nom, '%')) " +
                    "ORDER BY nom ASC " +
                    "LIMIT 10",
            nativeQuery = true
    )
    List<Client> searchByNom(@Param("nom") String nom);

    @Query(value = "SELECT COUNT(*) FROM Client", nativeQuery = true)
    int countClient();  

    @Override
    @Query(value = "SELECT * FROM Client WHERE id = :id", nativeQuery = true)
    Optional<Client> findById(@Param("id") Long id);
}
