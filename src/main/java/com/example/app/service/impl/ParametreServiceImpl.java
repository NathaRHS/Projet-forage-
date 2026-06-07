package com.example.app.service.impl;

import com.example.app.entity.Couleur;
import com.example.app.entity.Parametre;
import com.example.app.repository.ParametreRepository;
import com.example.app.service.ParametreService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class ParametreServiceImpl implements ParametreService {

    private final ParametreRepository parametreRepository;

    public ParametreServiceImpl(ParametreRepository parametreRepository) {
        this.parametreRepository = parametreRepository;
    }

    @Override
    @Transactional
    public void save(Parametre parametre) {
        parametreRepository.save(parametre);
    }

    @Override
    @Transactional
    public void update(Parametre parametre) {
        parametreRepository.save(parametre);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (parametreRepository.existsById(id)) {
            parametreRepository.deleteById(id);
        }
    }

    @Override
    public Parametre findById(Long id) {
        return parametreRepository.findById(id).orElse(null);
    }

    @Override
    public List<Parametre> findAll() {
        return parametreRepository.listAllOrdered();
    }

    @Override
    public Couleur findNiveauByStatutsAndHeures(Long statutDebutId, Long statutFinId, int heures) {
        return parametreRepository.findByStatutsAndHeures(statutDebutId, statutFinId, heures)
                .map(Parametre::getNiveau)
                .orElse(null);
    }
}
