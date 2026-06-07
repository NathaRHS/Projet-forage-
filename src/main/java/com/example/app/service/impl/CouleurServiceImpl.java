package com.example.app.service.impl;

import com.example.app.entity.Couleur;
import com.example.app.repository.CouleurRepository;
import com.example.app.service.CouleurService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class CouleurServiceImpl implements CouleurService {

    private final CouleurRepository couleurRepository;

    public CouleurServiceImpl(CouleurRepository couleurRepository) {
        this.couleurRepository = couleurRepository;
    }

    @Override
    @Transactional
    public void save(Couleur couleur) {
        couleurRepository.save(couleur);
    }

    @Override
    @Transactional
    public void update(Couleur couleur) {
        couleurRepository.save(couleur);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (couleurRepository.existsById(id)) {
            couleurRepository.deleteById(id);
        }
    }

    @Override
    public Couleur findById(Long id) {
        return couleurRepository.findById(id).orElse(null);
    }

    @Override
    public List<Couleur> findAll() {
        return couleurRepository.listAllOrderedByIdAsc();
    }
}
