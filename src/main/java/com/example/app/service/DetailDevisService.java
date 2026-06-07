package com.example.app.service;

import com.example.app.entity.DetailDevis;

import java.math.BigDecimal;
import java.util.List;

public interface DetailDevisService {
    void save(DetailDevis detailDevis);

    void update(DetailDevis detailDevis);

    void delete(Long id);

    DetailDevis findById(Long id);

    List<DetailDevis> findAll();

    List<DetailDevis> findByDevisId(Long devisId);

    int getFuckList();

    List<DetailDevis>findByDevisIdWithCalcul(Long devisId);

    BigDecimal calculChiffreAffaire();
}
