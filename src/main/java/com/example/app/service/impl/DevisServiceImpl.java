package com.example.app.service.impl;

import com.example.app.entity.Demande;
import com.example.app.entity.DetailDevis;
import com.example.app.entity.Devis;
import com.example.app.entity.TypeDevis;
import com.example.app.repository.DemandeRepository;
import com.example.app.repository.DetailDevisRepository;
import com.example.app.repository.DevisRepository;
import com.example.app.repository.TypeDevisRepository;
import com.example.app.service.DevisService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional(readOnly = true)
public class DevisServiceImpl implements DevisService {

    private final DevisRepository devisRepository;
    private final DemandeRepository demandeRepository;
    private final TypeDevisRepository typeDevisRepository;
    private final DetailDevisRepository detailDevisRepository;

    public DevisServiceImpl(
            DevisRepository devisRepository,
            DemandeRepository demandeRepository,
            TypeDevisRepository typeDevisRepository,
            DetailDevisRepository detailDevisRepository
    ) {
        this.devisRepository = devisRepository;
        this.demandeRepository = demandeRepository;
        this.typeDevisRepository = typeDevisRepository;
        this.detailDevisRepository = detailDevisRepository;
    }

    @Override
    @Transactional
    public void save(Devis devis) {
        devisRepository.save(devis);
    }

    @Override
    @Transactional
    public void update(Devis devis) {
        devisRepository.save(devis);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (devisRepository.existsById(id)) {
            devisRepository.deleteById(id);
        }
    }

    @Override
    public Devis findById(Long id) {
        return devisRepository.findById(id).orElse(null);
    }

    @Override
    public List<Devis> findAll() {
        return devisRepository.listAllOrderedByIdAsc();
    }

    @Override
    @Transactional
    public void saveWithDetails(Long demandeId, Long typeDevisId, LocalDateTime dateDevis, List<DetailDevis> details) {
        if (details == null || details.isEmpty()) {
            throw new IllegalArgumentException("Au moins une ligne de detail est requise.");
        }

        Demande demande = demandeRepository.findById(demandeId)
                .orElseThrow(() -> new IllegalArgumentException("Demande introuvable."));
        TypeDevis typeDevis = typeDevisRepository.findById(typeDevisId)
                .orElseThrow(() -> new IllegalArgumentException("Type de devis introuvable."));

        Devis devis = new Devis();
        devis.setDemande(demande);
        devis.setTypeDevis(typeDevis);
        devis.setDateDevis(dateDevis);

        Devis savedDevis = devisRepository.save(devis);
        for (DetailDevis detail : details) {
            detail.setId(null);
            detail.setDevis(savedDevis);
        }
        detailDevisRepository.saveAll(details);
    }

    @Override
    public List<Devis> findByDemandeId(Long demandeId) {
        // TODO Auto-generated method stub
        return devisRepository.findByDemandeId(demandeId);}
}
