package com.example.app.service.impl;

import com.example.app.entity.Statut;
import com.example.app.repository.StatutRepository;
import com.example.app.service.StatutService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional(readOnly = true)
public class StatutServiceImpl implements StatutService {

    private final StatutRepository statutRepository;

    public StatutServiceImpl(StatutRepository statutRepository) {
        this.statutRepository = statutRepository;
    }

    @Override
    @Transactional
    public void save(Statut statut) {
        statutRepository.save(statut);
    }

    @Override
    @Transactional
    public void update(Statut statut) {
        statutRepository.save(statut);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (statutRepository.existsById(id)) {
            statutRepository.deleteById(id);
        }
    }

    @Override
    public Statut findById(Long id) {
        return statutRepository.findById(id).orElse(null);
    }

    @Override
    public List<Statut> findAll() {
        return statutRepository.listAllOrderedByIdAsc();
    }

    @Override
    public String getStatutsNameByIdStatus(long id) {
        Optional<Statut> statutOpt = statutRepository.findById(id);
        return statutOpt.map(Statut::getNomStatut).orElse("Statut non trouvé");
    }
}
