package com.example.app.controller;

import com.example.app.entity.DemandeStatut;
import com.example.app.entity.Statut;
import com.example.app.service.ClientService;
import com.example.app.service.DemandeStatutService;
import com.example.app.service.DetailDevisService;
import com.example.app.service.StatutService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Controller
public class DashboardController {

    private final ClientService clientService;
    private final DemandeStatutService demandeStatutService;
    private final StatutService statutService;
    private final DetailDevisService detailDevisService;

    public DashboardController(
            ClientService clientService,
            DemandeStatutService demandeStatutService,
            StatutService statutService,
            DetailDevisService detailDevisService) {
        this.clientService = clientService;
        this.demandeStatutService = demandeStatutService;
        this.statutService = statutService;
        this.detailDevisService = detailDevisService;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        int totalClients = clientService.countClient();
        BigDecimal chiffreAffaire = detailDevisService.calculChiffreAffaire();
        List<Object[]> statutCounts = demandeStatutService.countByStatutId();
        List<Map<String, Object>> statutCountList = new java.util.ArrayList<>();

        for (Object[] row : statutCounts) {
            Map<String, Object> map = new LinkedHashMap<>();
            Long statutId = ((Number) row[0]).longValue();
            String statutName = statutService.getStatutsNameByIdStatus(statutId);
            map.put("statutId", statutId);
            map.put("statutName", statutName);
            map.put("count", row[1]);
            statutCountList.add(map);
        }

        model.addAttribute("totalClients", totalClients);
        model.addAttribute("statutCounts", statutCountList);
        model.addAttribute("chiffreAffaire", chiffreAffaire);
        return "dashboard";
    }

    @GetMapping("/dashboard/statuts/{statutId}/demandes")
    public String dashboardDemandesByStatut(@PathVariable Long statutId, Model model) {
        Statut statut = statutService.findById(statutId);
        if (statut == null) {
            return "redirect:/dashboard";
        }

        List<DemandeStatut> demandeStatuts = demandeStatutService.findByStatutId(statutId);
        model.addAttribute("statut", statut);
        model.addAttribute("demandeStatuts", demandeStatuts);
        return "dashboard-demandes-statut";
    }
}
