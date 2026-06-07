package com.example.app.service.impl;

import com.example.app.entity.SuiviClient;
import com.example.app.repository.SuiviClientRepository;
import com.example.app.service.SuiviClientService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class SuiviClientServiceImpl implements SuiviClientService {

    private final SuiviClientRepository suiviClientRepository;

    public SuiviClientServiceImpl(SuiviClientRepository suiviClientRepository) {
        this.suiviClientRepository = suiviClientRepository;
    }

    @Override
    @Transactional
    public void save(SuiviClient suiviClient) {
        suiviClientRepository.save(suiviClient);
    }

    @Override
    @Transactional
    public void update(SuiviClient suiviClient) {
        suiviClientRepository.save(suiviClient);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (suiviClientRepository.existsById(id)) {
            suiviClientRepository.deleteById(id);
        }
    }

    @Override
    public SuiviClient findById(Long id) {
        return suiviClientRepository.findById(id).orElse(null);
    }

    @Override
    public List<SuiviClient> findAll() {
        return suiviClientRepository.listAllOrderedByIdAsc();
    }
}
