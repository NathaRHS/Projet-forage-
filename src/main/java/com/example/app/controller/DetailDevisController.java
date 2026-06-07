package com.example.app.controller;

import com.example.app.entity.DetailDevis;
import com.example.app.entity.Devis;
import com.example.app.service.DetailDevisService;
import com.example.app.service.DevisService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class DetailDevisController {

    private final DetailDevisService detailDevisService;
    private final DevisService devisService;

    public DetailDevisController(DetailDevisService detailDevisService, DevisService devisService) {
        this.detailDevisService = detailDevisService;
        this.devisService = devisService;
    }

    @GetMapping("/details-devis")
    public String detailsDevisPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        DetailDevis current = editId == null ? null : detailDevisService.findById(editId);
        model.addAttribute("detailsDevis", detailDevisService.findAll());
        model.addAttribute("devisList", devisService.findAll());
        model.addAttribute("detailDevis", current == null ? newDetailDevis() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-details-devis";
    }

    @GetMapping({"/detail-devis/{id}", "/details-devis/{id}"})
    public String detailDevisForOneDevis(@PathVariable Long id, Model model) {
        Devis devis = devisService.findById(id);
        if (devis == null) {
            return "redirect:/demandes";
        }
        model.addAttribute("devis", devis);
        model.addAttribute("detailsDevis", detailDevisService.findByDevisIdWithCalcul(id));

        return "detail-devis";
    }

    @PostMapping("/details-devis/save")
    public String saveDetailDevis(@ModelAttribute("detailDevis") DetailDevis form) {
        DetailDevis detailDevis = form.getId() == null ? new DetailDevis() : detailDevisService.findById(form.getId());
        if (detailDevis == null) {
            detailDevis = new DetailDevis();
        }
        detailDevis.setDevis(devisService.findById(form.getDevis().getId()));
        detailDevis.setDescription(form.getDescription());
        detailDevis.setQuantite(form.getQuantite());
        detailDevis.setPrix(resolvePrixAEnregistrer(form));
        detailDevis.setDateDetailDevis(form.getDateDetailDevis());
        if (form.getId() == null) {
            detailDevisService.save(detailDevis);
        } else {
            detailDevis.setId(form.getId());
            detailDevisService.update(detailDevis);
        }
        return "redirect:/details-devis";
    }

    @PostMapping("/details-devis/{id}/delete")
    public String deleteDetailDevis(@PathVariable Long id) {
        detailDevisService.delete(id);
        return "redirect:/details-devis";
    }

    private DetailDevis newDetailDevis() {
        DetailDevis detailDevis = new DetailDevis();
        detailDevis.setDevis(new Devis());
        return detailDevis;
    }

    private Float resolvePrixAEnregistrer(DetailDevis form) {
        if (form.getId() != null) {
            return form.getPrix();
        }
        return DetailDevis.appliquerRemise(form.getPrix());
    }
}
