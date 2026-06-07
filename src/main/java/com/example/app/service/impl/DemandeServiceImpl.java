package com.example.app.service.impl;

import com.example.app.constants.StatutIds;
import com.example.app.entity.Demande;
import com.example.app.entity.DemandeStatut;
import com.example.app.entity.Statut;
import com.example.app.repository.DemandeRepository;
import com.example.app.repository.DemandeStatutRepository;
import com.example.app.repository.StatutRepository;
import com.example.app.service.DemandeService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional(readOnly = true)
public class DemandeServiceImpl implements DemandeService {

    private final DemandeRepository demandeRepository;
    private final StatutRepository statutRepository;
    private final DemandeStatutRepository demandeStatutRepository;

    public DemandeServiceImpl(
            DemandeRepository demandeRepository,
            StatutRepository statutRepository,
            DemandeStatutRepository demandeStatutRepository) {
        this.demandeRepository = demandeRepository;
        this.statutRepository = statutRepository;
        this.demandeStatutRepository = demandeStatutRepository;
    }

    @Override
    @Transactional
    public void save(Demande demande) {
        Demande savedDemande = demandeRepository.save(demande);
        Statut statutInitial = statutRepository.findById(StatutIds.DEMANDE_CREEE)
                .orElseThrow(() -> new IllegalStateException("Statut initial introuvable."));

        LocalDateTime dateStatut = savedDemande.getDateAppel() != null
                ? savedDemande.getDateAppel()
                : LocalDateTime.now();

        DemandeStatut demandeStatut = new DemandeStatut(savedDemande, statutInitial, dateStatut);
        demandeStatutRepository.save(demandeStatut);
    }

    @Override
    @Transactional
    public void update(Demande demande) {
        demandeRepository.save(demande);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (demandeRepository.existsById(id)) {
            demandeRepository.deleteById(id);
        }
    }

    @Override
    public Demande findById(Long id) {
        return demandeRepository.findById(id).orElse(null);
    }

    @Override
    public List<Demande> findAll() {
        return demandeRepository.listAllOrderedByIdAsc();
    }

    @Override
    public List<Demande> findByClientId(Long clientId) {
        return demandeRepository.findByClientId(clientId);
    }

    
}
