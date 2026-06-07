package com.example.app.service;

import com.example.app.entity.Couleur;

import java.util.List;

public interface CouleurService {
    void save(Couleur couleur);
    void update(Couleur couleur);
    void delete(Long id);
    Couleur findById(Long id);
    List<Couleur> findAll();
}
