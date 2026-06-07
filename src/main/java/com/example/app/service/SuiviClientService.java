package com.example.app.service;

import java.util.List;

import com.example.app.entity.SuiviClient;

public interface SuiviClientService {
    void save(SuiviClient suiviClient);

    void update(SuiviClient suiviClient);

    void delete(Long id);

    SuiviClient findById(Long id);

    List<SuiviClient> findAll();
}
