package com.example.app.service.impl;

import com.example.app.entity.DetailDevis;
import com.example.app.repository.DetailDevisRepository;
import com.example.app.service.DetailDevisService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;

@Service
@Transactional(readOnly = true)
public class DetailDevisServiceImpl implements DetailDevisService {

    private final DetailDevisRepository detailDevisRepository;

    public DetailDevisServiceImpl(DetailDevisRepository detailDevisRepository) {
        this.detailDevisRepository = detailDevisRepository;
    }

    @Override
    @Transactional
    public void save(DetailDevis detailDevis) {
        detailDevisRepository.save(detailDevis);
    }

    @Override
    @Transactional
    public void update(DetailDevis detailDevis) {
        detailDevisRepository.save(detailDevis);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (detailDevisRepository.existsById(id)) {
            detailDevisRepository.deleteById(id);
        }
    }

    @Override
    public DetailDevis findById(Long id) {
        return detailDevisRepository.findById(id).orElse(null);
    }

    @Override
    public List<DetailDevis> findAll() {
        return detailDevisRepository.listAllOrderedByIdAsc();
    }

    @Override
    public List<DetailDevis> findByDevisId(Long devisId) {
        return detailDevisRepository.listByDevisIdOrderedByIdAsc(devisId);
    }

    @Override
    public BigDecimal calculChiffreAffaire() {
        return detailDevisRepository.calculChiffreAffaire();
    }

    @Override
    public int getFuckList() {
        int somme = 5;
        return somme;
    }

    @Override
    public List<DetailDevis> findByDevisIdWithCalcul(Long devisId) {
        // TODO Auto-generated method stub
        return detailDevisRepository.findByDevisIdWithCalcul(devisId);}
    
}
