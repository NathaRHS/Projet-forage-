package com.example.app.controller;

import com.example.app.entity.TypeDevis;
import com.example.app.service.TypeDevisService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class TypeDevisController {

    private final TypeDevisService typeDevisService;

    public TypeDevisController(TypeDevisService typeDevisService) {
        this.typeDevisService = typeDevisService;
    }

    @GetMapping("/types-devis")
    public String typesDevisPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        TypeDevis current = editId == null ? null : typeDevisService.findById(editId);
        model.addAttribute("typesDevis", typeDevisService.findAll());
        model.addAttribute("typeDevis", current == null ? new TypeDevis() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-types-devis";
    }

    @PostMapping("/types-devis/save")
    public String saveTypeDevis(@ModelAttribute("typeDevis") TypeDevis tpDevis) {
        TypeDevis typeDevis = tpDevis.getId() == null ? new TypeDevis() : typeDevisService.findById(tpDevis.getId());
        if (typeDevis == null) {
            typeDevis = new TypeDevis();
        }
        typeDevis.setType(tpDevis.getType());
        if (tpDevis.getId() == null) {
            typeDevisService.save(typeDevis);
        } else {
            typeDevis.setId(tpDevis.getId());
            typeDevisService.update(typeDevis);
        }
        return "redirect:/types-devis";
    }

    @PostMapping("/types-devis/{id}/delete")
    public String deleteTypeDevis(@PathVariable Long id) {
        typeDevisService.delete(id);
        return "redirect:/types-devis";
    }
}
