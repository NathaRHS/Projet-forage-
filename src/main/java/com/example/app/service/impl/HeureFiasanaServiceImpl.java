package com.example.app.service.impl;

import com.example.app.entity.HeureFiasana;
import com.example.app.repository.HeureFiasanaRepository;
import com.example.app.service.HeureFiasanaService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class HeureFiasanaServiceImpl implements HeureFiasanaService {

    private final HeureFiasanaRepository heureFiasanaRepository;

    public HeureFiasanaServiceImpl(HeureFiasanaRepository heureFiasanaRepository) {
        this.heureFiasanaRepository = heureFiasanaRepository;
    }

    @Override
    @Transactional
    public void save(HeureFiasana heureFiasana) {
        heureFiasanaRepository.save(heureFiasana);
    }

    @Override
    @Transactional
    public void update(HeureFiasana heureFiasana) {
        heureFiasanaRepository.save(heureFiasana);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (heureFiasanaRepository.existsById(id)) {
            heureFiasanaRepository.deleteById(id);
        }
    }

    @Override
    public HeureFiasana findById(Long id) {
        return heureFiasanaRepository.findById(id).orElse(null);
    }

    @Override
    public List<HeureFiasana> findAll() {
        return heureFiasanaRepository.listAllOrderedByIdAsc();
    }
}
