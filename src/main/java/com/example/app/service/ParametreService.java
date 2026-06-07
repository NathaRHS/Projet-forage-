package com.example.app.service;

import com.example.app.entity.Couleur;
import com.example.app.entity.Parametre;

import java.util.List;

public interface ParametreService {
    void save(Parametre parametre);
    void update(Parametre parametre);
    void delete(Long id);
    Parametre findById(Long id);
    List<Parametre> findAll();
    Couleur findNiveauByStatutsAndHeures(Long statutDebutId, Long statutFinId, int heures);
}
