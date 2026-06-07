package com.example.app.controller;

import com.example.app.entity.Demande;
import com.example.app.entity.Statut;
import com.example.app.entity.SuiviClient;
import com.example.app.service.DemandeService;
import com.example.app.service.StatutService;
import com.example.app.service.SuiviClientService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class SuiviClientController {

    private final SuiviClientService suiviClientService;
    private final DemandeService demandeService;
    private final StatutService statutService;

    public SuiviClientController(
            SuiviClientService suiviClientService,
            DemandeService demandeService,
            StatutService statutService
    ) {
        this.suiviClientService = suiviClientService;
        this.demandeService = demandeService;
        this.statutService = statutService;
    }

    @GetMapping("/suivis-client")
    public String suivisClientPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        SuiviClient current = editId == null ? null : suiviClientService.findById(editId);
        model.addAttribute("suivisClient", suiviClientService.findAll());
        model.addAttribute("demandes", demandeService.findAll());
        model.addAttribute("statuts", statutService.findAll());
        model.addAttribute("suiviClient", current == null ? newSuiviClient() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-suivis-client";
    }

    @PostMapping("/suivis-client/save")
    public String saveSuiviClient(@ModelAttribute("suiviClient") SuiviClient form) {
        SuiviClient suiviClient = form.getId() == null ? new SuiviClient() : suiviClientService.findById(form.getId());
        if (suiviClient == null) {
            suiviClient = new SuiviClient();
        }
        suiviClient.setDemande(demandeService.findById(form.getDemande().getId()));
        suiviClient.setStatut(statutService.findById(form.getStatut().getId()));
        suiviClient.setDateSuivi(form.getDateSuivi());
        if (form.getId() == null) {
            suiviClientService.save(suiviClient);
        } else {
            suiviClient.setId(form.getId());
            suiviClientService.update(suiviClient);
        }
        return "redirect:/suivis-client";
    }

    @PostMapping("/suivis-client/{id}/delete")
    public String deleteSuiviClient(@PathVariable Long id) {
        suiviClientService.delete(id);
        return "redirect:/suivis-client";
    }

    private SuiviClient newSuiviClient() {
        SuiviClient suiviClient = new SuiviClient();
        suiviClient.setDemande(new Demande());
        suiviClient.setStatut(new Statut());
        return suiviClient;
    }
}
