package com.example.app.service;

import com.example.app.entity.HeureFiasana;

import java.util.List;

public interface HeureFiasanaService {
    void save(HeureFiasana heureFiasana);

    void update(HeureFiasana heureFiasana);

    void delete(Long id);

    HeureFiasana findById(Long id);

    List<HeureFiasana> findAll();
}
