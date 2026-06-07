package com.example.app.service;

import java.util.List;
import java.util.Optional;

import com.example.app.entity.Statut;

public interface StatutService {
    void save(Statut statut);

    void update(Statut statut);

    void delete(Long id);

    Statut findById(Long id);

    List<Statut> findAll(); 

    String getStatutsNameByIdStatus(long id);

}
