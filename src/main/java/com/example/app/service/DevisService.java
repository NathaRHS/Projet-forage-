package com.example.app.service;

import com.example.app.entity.DetailDevis;
import com.example.app.entity.Devis;

import java.time.LocalDateTime;
import java.util.List;

public interface DevisService {
    void save(Devis devis);

    void update(Devis devis);

    void delete(Long id);

    Devis findById(Long id);

    List<Devis> findAll();

    List<Devis> findByDemandeId(Long demandeId);

    void saveWithDetails(Long demandeId, Long typeDevisId, LocalDateTime dateDevis, List<DetailDevis> details);
}
