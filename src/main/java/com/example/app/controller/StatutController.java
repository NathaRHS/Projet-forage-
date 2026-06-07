package com.example.app.controller;

import com.example.app.constants.StatutIds;
import com.example.app.entity.Statut;
import com.example.app.service.StatutService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class StatutController {

    private final StatutService statutService;

    public StatutController(StatutService statutService) {
        this.statutService = statutService;
    }

    @GetMapping("/statuts")
    public String statutsPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        Statut current = editId == null ? null : statutService.findById(editId);
        model.addAttribute("statuts", statutService.findAll());
        model.addAttribute("statut", current == null ? new Statut() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-statuts";
    }

    @PostMapping("/statuts/save")
    public String saveStatut(@ModelAttribute("statut") Statut form) {
        Statut statut = form.getId() == null ? new Statut() : statutService.findById(form.getId());
        if (statut == null) {
            statut = new Statut();
        }
        statut.setNomStatut(form.getNomStatut());
        statut.setObservation(form.getObservation());
        if (form.getId() == null) {
            statutService.save(statut);
        } else {
            statut.setId(form.getId());
            statutService.update(statut);
        }
        return "redirect:/statuts";
    }

    @PostMapping("/statuts/{id}/delete")
    public String deleteStatut(@PathVariable Long id) {
        if (StatutIds.isFixed(id)) {
            return "redirect:/statuts";
        }
        statutService.delete(id);
        return "redirect:/statuts";
    }
}
