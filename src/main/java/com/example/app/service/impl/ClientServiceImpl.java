package com.example.app.service.impl;

import com.example.app.entity.Client;
import com.example.app.repository.ClientRepository;
import com.example.app.service.ClientService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class ClientServiceImpl implements ClientService {

    private final ClientRepository clientRepository;

    public ClientServiceImpl(ClientRepository clientRepository) {
        this.clientRepository = clientRepository;
    }

    public int countClient() {
        return clientRepository.countClient();
    }

    @Override
    @Transactional
    public void save(Client client) {
        clientRepository.save(client);
    }

    @Override
    @Transactional
    public void update(Client client) {
        clientRepository.save(client);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (clientRepository.existsById(id)) {
            clientRepository.deleteById(id);
        }
    }

    @Override
    public Client findById(Long id) {
        return clientRepository.findById(id).orElse(null);
    }

    @Override
    public List<Client> findAll() {
        return clientRepository.listAllOrderedByIdAsc();
    }

    @Override
    public List<Client> searchByNom(String nom) {
        if (nom == null || nom.trim().isEmpty()) {
            return List.of();
        }
        return clientRepository.searchByNom(nom.trim());
    }
}
