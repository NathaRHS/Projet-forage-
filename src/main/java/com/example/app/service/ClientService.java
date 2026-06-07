package com.example.app.service;

import com.example.app.entity.Client;

import java.util.List;

public interface ClientService {
    void save(Client client);

    void update(Client client);

    void delete(Long id);

    Client findById(Long id);

    List<Client> findAll();

    List<Client> searchByNom(String nom);

    int countClient();
}
