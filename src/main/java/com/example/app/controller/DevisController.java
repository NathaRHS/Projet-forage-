package com.example.app.controller;

import com.example.app.entity.Demande;
import com.example.app.entity.DetailDevis;
import com.example.app.entity.Devis;
import com.example.app.entity.TypeDevis;
import com.example.app.service.DemandeService;
import com.example.app.service.DetailDevisService;
import com.example.app.service.DevisService;
import com.example.app.service.TypeDevisService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class DevisController {

    private final DevisService devisService;
    private final DemandeService demandeService;
    private final TypeDevisService typeDevisService;
    private final DetailDevisService detailDevisService;

    public DevisController(
            DevisService devisService,
            DemandeService demandeService,
            TypeDevisService typeDevisService,
            DetailDevisService detailDevisService
    ) {
        this.devisService = devisService;
        this.demandeService = demandeService;
        this.typeDevisService = typeDevisService;
        this.detailDevisService = detailDevisService;
    }

    @GetMapping("/devis")
    public String devisPage(
            @RequestParam(value = "editId", required = false) Long editId,
            @RequestParam(value = "selectedId", required = false) Long selectedId,
            Model model
    ) {
        Devis current = editId == null ? null : devisService.findById(editId);
        Devis selectedDevis = selectedId == null ? null : devisService.findById(selectedId);
        List<DetailDevis> detailsDevis = selectedDevis == null ? List.of() : detailDevisService.findByDevisId(selectedId);
        model.addAttribute("devisList", devisService.findAll());
        model.addAttribute("demandes", demandeService.findAll());
        model.addAttribute("typesDevis", typeDevisService.findAll());
        model.addAttribute("devis", current == null ? newDevis() : current);
        model.addAttribute("selectedDevis", selectedDevis);
        model.addAttribute("detailsDevis", detailsDevis);
        model.addAttribute("isEdit", current != null);
        return "crud-devis";
    }

    @PostMapping("/devis/save")
    public String saveDevis(@ModelAttribute("devis") Devis form) {
        Devis devis = form.getId() == null ? new Devis() : devisService.findById(form.getId());
        if (devis == null) {
            devis = new Devis();
        }
        devis.setDemande(demandeService.findById(form.getDemande().getId()));
        devis.setTypeDevis(typeDevisService.findById(form.getTypeDevis().getId()));
        devis.setDateDevis(form.getDateDevis());
        if (form.getId() == null) {
            devisService.save(devis);
        } else {
            devis.setId(form.getId());
            devisService.update(devis);
        }
        return "redirect:/devis";
    }

    @PostMapping("/devis/{id}/delete")
    public String deleteDevis(@PathVariable Long id) {
        devisService.delete(id);
        return "redirect:/devis";
    }

    @PostMapping("/devis/{devisId}/details/{detailId}/delete")
    public String deleteDetailDevisFromDevis(@PathVariable Long devisId, @PathVariable Long detailId) {
        detailDevisService.delete(detailId);
        return "redirect:/devis?selectedId=" + devisId;
    }

    private Devis newDevis() {
        Devis devis = new Devis();
        devis.setDemande(new Demande());
        devis.setTypeDevis(new TypeDevis());
        return devis;
    }
}
