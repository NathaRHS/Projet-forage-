package com.example.app.controller;

import java.util.Collections;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.example.app.entity.Demande;
import com.example.app.service.DemandeService;
import com.example.app.service.DevisService;

@Controller
public class DetailDemandeController {
    private final DemandeService demandeService;
    private final DevisService devisService;

    public DetailDemandeController(
            DemandeService demandeService,
            DevisService devisService) {
        this.demandeService = demandeService;
        this.devisService = devisService;
    }

    @GetMapping({"/detail-demande/{demandeId}", "/details-demande/{demandeId}"})
    public String detailDemande(@PathVariable Long demandeId, Model model) {
        Demande demande = demandeService.findById(demandeId);
        if (demande == null) {
            return "redirect:/demandes";
        }

        model.addAttribute("demande", demande);
        model.addAttribute("devisList", devisService.findByDemandeId(demandeId));
        model.addAttribute("details", Collections.emptyList());
        return "detail-demande";
    }
}
