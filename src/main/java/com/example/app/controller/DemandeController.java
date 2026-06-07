package com.example.app.controller;

import com.example.app.dto.DemandeDevisForm;
import com.example.app.dto.DetailDevisLineForm;
import com.example.app.entity.Client;
import com.example.app.entity.Couleur;
import com.example.app.entity.Demande;
import com.example.app.entity.DemandeStatut;
import com.example.app.entity.DetailDevis;
import com.example.app.service.ClientService;
import com.example.app.service.DemandeService;
import com.example.app.service.DemandeStatutService;
import com.example.app.service.DevisService;
import com.example.app.service.ParametreService;
import com.example.app.service.TypeDevisService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Controller
public class DemandeController {

    private final DemandeService demandeService;
    private final ClientService clientService;
    private final TypeDevisService typeDevisService;
    private final DevisService devisService;
    private final DemandeStatutService demandeStatutService;
    private final ParametreService parametreService;

    public DemandeController(
            DemandeService demandeService,
            ClientService clientService,
            TypeDevisService typeDevisService,
            DevisService devisService,
            DemandeStatutService demandeStatutService,
            ParametreService parametreService) {
        this.demandeService = demandeService;
        this.clientService = clientService;
        this.typeDevisService = typeDevisService;
        this.devisService = devisService;
        this.demandeStatutService = demandeStatutService;
        this.parametreService = parametreService;
    }

    @GetMapping("/demandes")
    public String demandesPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        Demande current = editId == null ? null : demandeService.findById(editId);

        List<Demande> allDemandes = demandeService.findAll();
        Map<Long, String> couleurCssParDemande = new LinkedHashMap<>();
        for (Demande d : allDemandes) {
            if (d.getId() == null) continue;
            Optional<DemandeStatut> latest = demandeStatutService.findLatestByDemandeId(d.getId());
            if (latest.isPresent() && latest.get().getDureeComplexe() != null) {
                int heureArrondie = calculerHeureArrondie(latest.get().getDureeComplexe());
                Long finId = latest.get().getStatut() != null ? latest.get().getStatut().getId() : null;
                Long debutId = finId != null && finId > 1 ? finId - 1 : null;
                if (debutId != null) {
                    Couleur niveau = parametreService.findNiveauByStatutsAndHeures(debutId, finId, heureArrondie);
                    if (niveau != null) {
                        couleurCssParDemande.put(d.getId(), convertirCouleurCss(niveau.getCouleur()));
                    }
                }
            }
        }

        model.addAttribute("demandes", allDemandes);
        model.addAttribute("demande", current == null ? newDemande() : current);
        model.addAttribute("typesDevis", typeDevisService.findAll());
        model.addAttribute("devisCreationForm", newDemandeDevisForm());
        model.addAttribute("isEdit", current != null);
        model.addAttribute("couleurCssParDemande", couleurCssParDemande);
        return "crud-demandes";
    }

    @PostMapping("/demandes/save")
    public String saveDemande(@ModelAttribute("demande") Demande dm) {
        Demande demande = dm.getId() == null ? new Demande() : demandeService.findById(dm.getId());
        if (demande == null) {
            demande = new Demande();
        }
        demande.setClient(clientService.findById(dm.getClient().getId()));
        demande.setLieu(dm.getLieu());
        demande.setDistance(dm.getDistance());
        demande.setDateAppel(dm.getDateAppel());
        if (dm.getId() == null) {
            demandeService.save(demande);
        } else {
            demande.setId(dm.getId());
            demandeService.update(demande);
        }
        return "redirect:/demandes";
    }

    @GetMapping("/demandes/{id}/summary")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> demandeSummary(@PathVariable Long id) {
        Demande demande = demandeService.findById(id);
        if (demande == null) {
            return ResponseEntity.notFound().build();
        }

        Map<String, Object> row = new LinkedHashMap<>();
        row.put("id", demande.getId());
        row.put("clientNom", demande.getClient().getNom());
        row.put("clientTelephone", demande.getClient().getTelephone());
        row.put("lieu", demande.getLieu());
        row.put("distance", demande.getDistance());
        row.put("dateAppel", demande.getDateAppel() == null ? null : demande.getDateAppel().toString());
        return ResponseEntity.ok(row);
    }

    @PostMapping("/demandes/devis/save")
    public String saveDevisForDemande(@ModelAttribute("devisCreationForm") DemandeDevisForm form) {
        if (form.getDemandeId() == null || form.getTypeDevisId() == null || form.getDateDevis() == null) {
            return "redirect:/demandes";
        }

        List<DetailDevis> details = form.getDetails() == null ? List.of()
        /*
            Elah sady efa tsy tonga matetika
            Mbola matory koa elah rehefa aty
        */
                : form.getDetails().stream()
                        .filter(this::isCompleteDetail)
                        .map(this::toDetailDevis)
                        .toList();

        if (details.isEmpty()) {
            return "redirect:/demandes";
        }

        devisService.saveWithDetails(form.getDemandeId(), form.getTypeDevisId(), form.getDateDevis(), details);
        return "redirect:/demandes";
    }

    @PostMapping("/demandes/{id}/delete")
    public String deleteDemande(@PathVariable Long id) {
        demandeService.delete(id);
        return "redirect:/demandes";
    }

    private int calculerHeureArrondie(Double dureeComplexe) {
        if (dureeComplexe == null || dureeComplexe < 0) return 0;
        int heuresEntieres = (int) Math.floor(dureeComplexe);
        int minutes = (int) Math.round((dureeComplexe - heuresEntieres) * 60);
        if (minutes == 60) { heuresEntieres++; minutes = 0; }
        return minutes >= 30 ? heuresEntieres + 1 : heuresEntieres;
    }

    private String convertirCouleurCss(String couleurNom) {
        if (couleurNom == null) return "";
        return switch (couleurNom.toLowerCase().trim()) {
            case "jaune" -> "#FFD700";
            case "rouge" -> "#FF4444";
            case "orange" -> "#FFA500";
            case "vert" -> "#4CAF50";
            default -> couleurNom;
        };
    }

    private Demande newDemande() {
        Demande demande = new Demande();
        demande.setClient(new Client());
        return demande;
    }

    private DemandeDevisForm newDemandeDevisForm() {
        DemandeDevisForm form = new DemandeDevisForm();
        form.getDetails().add(new DetailDevisLineForm());
        return form;
    }

    private boolean isCompleteDetail(DetailDevisLineForm detail) {
        return detail != null
                && detail.getDescription() != null
                && !detail.getDescription().trim().isEmpty()
                && detail.getQuantite() != null
                && detail.getQuantite() > 0
                && detail.getPrix() != null
                && detail.getDateDetailDevis() != null;
    }

    private DetailDevis toDetailDevis(DetailDevisLineForm line) {
        DetailDevis detail = new DetailDevis();
        detail.setDescription(line.getDescription().trim());
        detail.setQuantite(line.getQuantite());
        detail.setPrix(DetailDevis.appliquerRemise(line.getPrix()));
        detail.setDateDetailDevis(line.getDateDetailDevis());
        return detail;
    }
}
