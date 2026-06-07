package com.example.app.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.example.app.entity.Demande;
import com.example.app.service.ClientService;
import com.example.app.service.DemandeService;


@Controller
public class ListeDemandeController {
    private final ClientService clientService;
    private final DemandeService demandeService;


    public ListeDemandeController(ClientService clientService, DemandeService demandeService) {
        this.clientService = clientService;
        this.demandeService = demandeService;
    }

@GetMapping("/listeDemandes/{clientId}")
public String listeDemandes(@PathVariable Long clientId, Model model) {
    
    List<Demande> demandes = demandeService.findByClientId(clientId);
    model.addAttribute("demandes", demandes);
    
    return "liste-demandes"; // Assurez-vous d'avoir une vue correspondante pour afficher les demandes


    
    
}
}
