package com.example.app.service.impl;

import com.example.app.entity.TypeDevis;
import com.example.app.repository.TypeDevisRepository;
import com.example.app.service.TypeDevisService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class TypeDevisServiceImpl implements TypeDevisService {

    private final TypeDevisRepository typeDevisRepository;

    public TypeDevisServiceImpl(TypeDevisRepository typeDevisRepository) {
        this.typeDevisRepository = typeDevisRepository;
    }

    @Override
    @Transactional
    public void save(TypeDevis typeDevis) {
        typeDevisRepository.save(typeDevis);
    }

    @Override
    @Transactional
    public void update(TypeDevis typeDevis) {
        typeDevisRepository.save(typeDevis);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (typeDevisRepository.existsById(id)) {
            typeDevisRepository.deleteById(id);
        }
    }

    @Override
    public TypeDevis findById(Long id) {
        return typeDevisRepository.findById(id).orElse(null);
    }

    @Override
    public List<TypeDevis> findAll() {
        return typeDevisRepository.listAllOrderedByIdAsc();
    }
}
