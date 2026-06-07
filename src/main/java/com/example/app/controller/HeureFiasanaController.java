package com.example.app.controller;

import com.example.app.entity.HeureFiasana;
import com.example.app.service.HeureFiasanaService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HeureFiasanaController {

    private final HeureFiasanaService heureFiasanaService;

    public HeureFiasanaController(HeureFiasanaService heureFiasanaService) {
        this.heureFiasanaService = heureFiasanaService;
    }

    @GetMapping("/heures-fiasana")
    public String heuresFiasanaPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        HeureFiasana current = editId == null ? null : heureFiasanaService.findById(editId);
        model.addAttribute("heuresFiasana", heureFiasanaService.findAll());
        model.addAttribute("heureFiasana", current == null ? new HeureFiasana() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-heures-fiasana";
    }

    @PostMapping("/heures-fiasana/save")
    public String saveHeureFiasana(@ModelAttribute("heureFiasana") HeureFiasana form) {
        HeureFiasana heureFiasana = form.getId() == null ? new HeureFiasana() : heureFiasanaService.findById(form.getId());
        if (heureFiasana == null) {
            heureFiasana = new HeureFiasana();
        }

        heureFiasana.setHeureFidirana(form.getHeureFidirana());
   
        heureFiasana.setHeureFivoahana(form.getHeureFivoahana());

        if (form.getId() == null) {
            heureFiasanaService.save(heureFiasana);
        } else {
            heureFiasana.setId(form.getId());
            heureFiasanaService.update(heureFiasana);
        }
        return "redirect:/heures-fiasana";
    }

    @PostMapping("/heures-fiasana/{id}/delete")
    public String deleteHeureFiasana(@PathVariable Long id) {
        heureFiasanaService.delete(id);
        return "redirect:/heures-fiasana";
    }
}
