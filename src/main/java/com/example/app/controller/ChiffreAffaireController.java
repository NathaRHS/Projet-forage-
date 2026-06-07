package com.example.app.controller;

import com.example.app.entity.DetailDevis;
import com.example.app.service.DetailDevisService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.math.BigDecimal;
import java.util.List;

@Controller
public class ChiffreAffaireController {

    private final DetailDevisService detailDevisService;

    public ChiffreAffaireController(DetailDevisService detailDevisService) {
        this.detailDevisService = detailDevisService;
    }

    @GetMapping("/chiffre-affaire")
    public String chiffreAffairePage(Model model) {
        List<DetailDevis> detailsDevis = detailDevisService.findAll();
        BigDecimal chiffreAffaire = detailDevisService.calculChiffreAffaire();

        model.addAttribute("detailsDevis", detailsDevis);
        model.addAttribute("chiffreAffaire", chiffreAffaire);
        model.addAttribute("nombreLignes", detailsDevis.size());
        return "crud-chiffre-affaire";
    }
}
