package com.example.app.service;

import com.example.app.entity.Demande;

import java.util.List;

public interface DemandeService {
    void save(Demande demande);

    void update(Demande demande);

    void delete(Long id);

    Demande findById(Long id);

    List<Demande> findAll();
    List<Demande> findByClientId(Long clientId);
    
    
}
