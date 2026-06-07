package com.example.app.service;

import java.util.List;

import com.example.app.entity.TypeDevis;

public interface TypeDevisService {
    void save(TypeDevis typeDevis);

    void update(TypeDevis typeDevis);

    void delete(Long id);

    TypeDevis findById(Long id);

    List<TypeDevis> findAll();
}
