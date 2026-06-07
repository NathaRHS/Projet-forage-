package com.example.app.controller;

import com.example.app.entity.Couleur;
import com.example.app.service.CouleurService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class CouleurController {

    private final CouleurService couleurService;

    public CouleurController(CouleurService couleurService) {
        this.couleurService = couleurService;
    }

    @GetMapping("/couleurs")
    public String couleursPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        Couleur current = editId == null ? null : couleurService.findById(editId);
        model.addAttribute("couleurs", couleurService.findAll());
        model.addAttribute("couleur", current == null ? new Couleur() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-couleurs";
    }

    @PostMapping("/couleurs/save")
    public String saveCouleur(@ModelAttribute("couleur") Couleur form) {
        Couleur couleur = form.getId() == null ? new Couleur() : couleurService.findById(form.getId());
        if (couleur == null) {
            couleur = new Couleur();
        }
        couleur.setDesignation(form.getDesignation());
        couleur.setCouleur(form.getCouleur());
        if (form.getId() == null) {
            couleurService.save(couleur);
        } else {
            couleur.setId(form.getId());
            couleurService.update(couleur);
        }
        return "redirect:/couleurs";
    }

    @PostMapping("/couleurs/{id}/delete")
    public String deleteCouleur(@PathVariable Long id) {
        couleurService.delete(id);
        return "redirect:/couleurs";
    }
}
