package com.example.app.controller;

import com.example.app.entity.Couleur;
import com.example.app.entity.Parametre;
import com.example.app.entity.Statut;
import com.example.app.service.CouleurService;
import com.example.app.service.ParametreService;
import com.example.app.service.StatutService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ParametreController {

    private final ParametreService parametreService;
    private final StatutService statutService;
    private final CouleurService couleurService;

    public ParametreController(ParametreService parametreService, StatutService statutService, CouleurService couleurService) {
        this.parametreService = parametreService;
        this.statutService = statutService;
        this.couleurService = couleurService;
    }

    @GetMapping("/parametres")
    public String parametresPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        Parametre current = editId == null ? null : parametreService.findById(editId);
        model.addAttribute("parametres", parametreService.findAll());
        model.addAttribute("parametre", current == null ? newParametre() : current);
        model.addAttribute("statuts", statutService.findAll());
        model.addAttribute("niveaux", couleurService.findAll());
        model.addAttribute("isEdit", current != null);
        return "crud-parametres";
    }

    @PostMapping("/parametres/save")
    public String saveParametre(@ModelAttribute("parametre") Parametre form) {
        Parametre parametre = form.getId() == null ? new Parametre() : parametreService.findById(form.getId());
        if (parametre == null) {
            parametre = new Parametre();
        }
        if (form.getStatutDebut() != null && form.getStatutDebut().getId() != null) {
            parametre.setStatutDebut(statutService.findById(form.getStatutDebut().getId()));
        }
        if (form.getStatutFin() != null && form.getStatutFin().getId() != null) {
            parametre.setStatutFin(statutService.findById(form.getStatutFin().getId()));
        }
        if (form.getNiveau() != null && form.getNiveau().getId() != null) {
            parametre.setNiveau(couleurService.findById(form.getNiveau().getId()));
        }
        parametre.setIntervalle1(form.getIntervalle1());
        parametre.setIntervalle2(form.getIntervalle2());
        if (form.getId() == null) {
            parametreService.save(parametre);
        } else {
            parametre.setId(form.getId());
            parametreService.update(parametre);
        }
        return "redirect:/parametres";
    }

    @PostMapping("/parametres/{id}/delete")
    public String deleteParametre(@PathVariable Long id) {
        parametreService.delete(id);
        return "redirect:/parametres";
    }

    private Parametre newParametre() {
        Parametre p = new Parametre();
        p.setStatutDebut(new Statut());
        p.setStatutFin(new Statut());
        p.setNiveau(new Couleur());
        return p;
    }
}
