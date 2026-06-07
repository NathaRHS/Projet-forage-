package com.example.app.controller;

import com.example.app.entity.Couleur;
import com.example.app.entity.Demande;
import com.example.app.entity.DemandeStatut;
import com.example.app.entity.HeureFiasana;
import com.example.app.entity.Statut;
import com.example.app.service.DemandeService;
import com.example.app.service.DemandeStatutService;
import com.example.app.service.HeureFiasanaService;
import com.example.app.service.ParametreService;
import com.example.app.service.StatutService;

import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class DemandeStatutController {

    private final DemandeStatutService demandeStatutService;
    private final DemandeService demandeService;
    private final StatutService statutService;
    private final ParametreService parametreService;
    public final HeureFiasanaService heureFiasanaService;

    public DemandeStatutController(
            DemandeStatutService demandeStatutService,
            DemandeService demandeService,
            StatutService statutService,
            HeureFiasanaService heureFiasanaService,
            ParametreService parametreService) {
        this.demandeStatutService = demandeStatutService;
        this.demandeService = demandeService;
        this.statutService = statutService;
        this.heureFiasanaService = heureFiasanaService;
        this.parametreService = parametreService;
    }

    @GetMapping("/demande-statuts")
    public String demandeStatutsPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        DemandeStatut current = editId == null ? null : demandeStatutService.findById(editId);
        LocalDateTime date = demandeStatutService.getLastDate();
        List<DemandeStatut> demandeStatuts = demandeStatutService.findAll();
        Map<Long, Integer> heuresArrondiesParDemandeStatut = new LinkedHashMap<>();
        Map<Long, String> couleursCssParDemandeStatut = new LinkedHashMap<>();
        Map<Long, String> nomsCouleurParDemandeStatut = new LinkedHashMap<>();
        Map<Long, String> couleursCssTsotraParDemandeStatut = new LinkedHashMap<>();
        Map<Long, String> nomsCouleurTsotraParDemandeStatut = new LinkedHashMap<>();

        for (DemandeStatut item : demandeStatuts) {
            if (item == null || item.getId() == null || item.getDureeComplexe() == null) {
                continue;
            }

            int heureArrondie = calculerHeureArrondie(item.getDureeComplexe());
            Long finId = item.getStatut() != null ? item.getStatut().getId() : null;
            Long debutId = finId != null && finId > 1 ? finId - 1 : null;
            Couleur niveau = (debutId != null)
                    ? parametreService.findNiveauByStatutsAndHeures(debutId, finId, heureArrondie)
                    : null;

            heuresArrondiesParDemandeStatut.put(item.getId(), heureArrondie);
            couleursCssParDemandeStatut.put(item.getId(),
                    niveau == null ? "" : convertirCouleurCss(niveau.getCouleur()));
            nomsCouleurParDemandeStatut.put(item.getId(),
                    niveau == null ? "-" : niveau.getDesignation());

            if (item.getDureeTsotra() != null) {
                int heureTsotra = calculerHeureArrondie(item.getDureeTsotra());
                Couleur niveauTsotra = (debutId != null)
                        ? parametreService.findNiveauByStatutsAndHeures(debutId, finId, heureTsotra)
                        : null;
                couleursCssTsotraParDemandeStatut.put(item.getId(),
                        niveauTsotra == null ? "" : convertirCouleurCss(niveauTsotra.getCouleur()));
                nomsCouleurTsotraParDemandeStatut.put(item.getId(),
                        niveauTsotra == null ? "-" : niveauTsotra.getDesignation());
                heuresArrondiesParDemandeStatut.put(item.getId() + 100000L, heureTsotra);
            }
        }

        model.addAttribute("demandeStatuts", demandeStatuts);
        model.addAttribute("demandes", demandeService.findAll());
        model.addAttribute("statuts", statutService.findAll());
        model.addAttribute("demandeStatut", current == null ? newDemandeStatut() : current);
        model.addAttribute("isEdit", current != null);
        model.addAttribute("lastDate", date);
        model.addAttribute("heuresArrondiesParDemandeStatut", heuresArrondiesParDemandeStatut);
        model.addAttribute("couleursCssParDemandeStatut", couleursCssParDemandeStatut);
        model.addAttribute("nomsCouleurParDemandeStatut", nomsCouleurParDemandeStatut);
        model.addAttribute("couleursCssTsotraParDemandeStatut", couleursCssTsotraParDemandeStatut);
        model.addAttribute("nomsCouleurTsotraParDemandeStatut", nomsCouleurTsotraParDemandeStatut);
        System.err.println("Last passage date: " + (date != null ? date.toString() : "null"));

        return "crud-demande-statuts";
    }

    @PostMapping("/demande-statuts/save")
    public String saveDemandeStatut(@ModelAttribute("demandeStatut") DemandeStatut form, Model model) throws Exception {
        DemandeStatut existing = form.getId() == null ? null : demandeStatutService.findById(form.getId());
        List<HeureFiasana> heuresFiasana = heureFiasanaService.findAll();
        Demande demande = null;
        if (form.getDemande() != null && form.getDemande().getId() != null) {
            demande = demandeService.findById(form.getDemande().getId());
        } else if (form.getId() != null) {
            DemandeStatut current = demandeStatutService.findById(form.getId());
            if (current != null) {
                demande = current.getDemande();
            }
        }

        Statut statut = null;
        if (form.getStatut() != null && form.getStatut().getId() != null) {
            statut = statutService.findById(form.getStatut().getId());
        }

        if (demande == null || statut == null) {
            return "redirect:/demande-statuts";
        }

        HeureFiasana horaireTravail = heuresFiasana.isEmpty() ? null : heuresFiasana.get(0);
        LocalDateTime dateStatut = form.getDateStatut();
        if (horaireTravail != null && dateStatut != null
                && (dateStatut.toLocalTime().isBefore(horaireTravail.getHeureFidirana())
                        || dateStatut.toLocalTime().isAfter(horaireTravail.getHeureFivoahana()))) {
            model.addAttribute("messageError", "Lera tsy mety");
        }

        boolean isEdit = form.getId() != null && existing != null;

        if (isEdit) {
            boolean statutChange = !existing.getStatut().getId().equals(statut.getId());

            if (statutChange) {
                DemandeStatut newDemandeStatut = new DemandeStatut();
                newDemandeStatut.setDemande(demande);
                newDemandeStatut.setStatut(statut);
                newDemandeStatut.setDateStatut(form.getDateStatut());
                newDemandeStatut.setObservation(form.getObservation());

                Optional<DemandeStatut> precedent = demandeStatutService.findPreviousForDemande(
                        demande.getId(), form.getDateStatut(), Long.MAX_VALUE);
                demandeStatutService.recalculerDurees(
                        newDemandeStatut,
                        precedent.orElse(null),
                        horaireTravail == null ? null : horaireTravail.getHeureFidirana(),
                        horaireTravail == null ? null : horaireTravail.getHeureFivoahana());

                Optional<DemandeStatut> sameStatut = demandeStatutService.checkIfAlready(
                        demande.getId(), statut.getId());
                if (!sameStatut.isPresent()) {
                    demandeStatutService.save(newDemandeStatut);
                    recalculerStatutSuivant(newDemandeStatut, horaireTravail);
                }
            } else {
                Long ancienVoisinSuivantId = trouverVoisinSuivantId(existing);

                existing.setDemande(demande);
                existing.setStatut(statut);
                existing.setDateStatut(form.getDateStatut());
                existing.setObservation(form.getObservation());
                demandeStatutService.update(existing);

                recalculerStatutParId(existing.getId(), horaireTravail);

                if (ancienVoisinSuivantId != null && !ancienVoisinSuivantId.equals(existing.getId())) {
                    recalculerStatutParId(ancienVoisinSuivantId, horaireTravail);
                }

                Long nouveauVoisinSuivantId = trouverVoisinSuivantId(existing);
                if (nouveauVoisinSuivantId != null
                        && !nouveauVoisinSuivantId.equals(existing.getId())
                        && !nouveauVoisinSuivantId.equals(ancienVoisinSuivantId)) {
                    recalculerStatutParId(nouveauVoisinSuivantId, horaireTravail);
                }
            }

            return "redirect:/demande-statuts";
        }

        DemandeStatut newDemandeStatut = new DemandeStatut();
        newDemandeStatut.setDemande(demande);
        newDemandeStatut.setStatut(statut);
        newDemandeStatut.setDateStatut(form.getDateStatut());
        newDemandeStatut.setObservation(form.getObservation());
        Optional<DemandeStatut> precedent = demandeStatutService.findPreviousForDemande(
                demande.getId(), form.getDateStatut(), Long.MAX_VALUE);
        demandeStatutService.recalculerDurees(
                newDemandeStatut,
                precedent.orElse(null),
                horaireTravail == null ? null : horaireTravail.getHeureFidirana(),
                horaireTravail == null ? null : horaireTravail.getHeureFivoahana());

        Optional<DemandeStatut> sameStatut = demandeStatutService.checkIfAlready(
                demande.getId(), statut.getId());
        if (!sameStatut.isPresent()) {
            demandeStatutService.save(newDemandeStatut);
            recalculerStatutSuivant(newDemandeStatut, horaireTravail);
        }
        return "redirect:/demande-statuts";
    }

    @PostMapping("/demande-statuts/{id}/delete")
    public String deleteDemandeStatut(@PathVariable Long id) {
        demandeStatutService.delete(id);
        return "redirect:/demande-statuts";
    }

    private DemandeStatut newDemandeStatut() {
        DemandeStatut demandeStatut = new DemandeStatut();
        demandeStatut.setDemande(new Demande());
        demandeStatut.setStatut(new Statut());
        return demandeStatut;
    }

    private void recalculerAutourDuStatut(DemandeStatut statutModifie, HeureFiasana horaireTravail) {
        if (statutModifie == null || statutModifie.getDemande() == null || statutModifie.getDemande().getId() == null
                || statutModifie.getDateStatut() == null || statutModifie.getId() == null) {
            return;
        }

        Optional<DemandeStatut> precedent = demandeStatutService.findPreviousForDemande(
                statutModifie.getDemande().getId(),
                statutModifie.getDateStatut(),
                statutModifie.getId());

        demandeStatutService.recalculerDurees(
                statutModifie,
                precedent.orElse(null),
                horaireTravail == null ? null : horaireTravail.getHeureFidirana(),
                horaireTravail == null ? null : horaireTravail.getHeureFivoahana());

        recalculerStatutSuivant(statutModifie, horaireTravail);
    }

    private void recalculerStatutParId(Long statutId, HeureFiasana horaireTravail) {
        if (statutId == null) return;
        DemandeStatut statut = demandeStatutService.findById(statutId);
        if (statut == null) return;
        recalculerAutourDuStatut(statut, horaireTravail);
        demandeStatutService.update(statut);
    }

    private Long trouverVoisinSuivantId(DemandeStatut statutReference) {
        if (statutReference == null
                || statutReference.getId() == null
                || statutReference.getDemande() == null
                || statutReference.getDemande().getId() == null
                || statutReference.getDateStatut() == null) {
            return null;
        }
        return demandeStatutService.findNextForDemande(
                statutReference.getDemande().getId(),
                statutReference.getDateStatut(),
                statutReference.getId())
                .map(DemandeStatut::getId)
                .orElse(null);
    }

    private void recalculerStatutSuivant(DemandeStatut statutReference, HeureFiasana horaireTravail) {
        if (statutReference == null || statutReference.getDemande() == null
                || statutReference.getDemande().getId() == null
                || statutReference.getDateStatut() == null || statutReference.getId() == null) {
            return;
        }
        Optional<DemandeStatut> suivant = demandeStatutService.findNextForDemande(
                statutReference.getDemande().getId(),
                statutReference.getDateStatut(),
                statutReference.getId());
        if (suivant.isEmpty()) return;
        DemandeStatut statutSuivant = suivant.get();
        demandeStatutService.recalculerDurees(
                statutSuivant,
                statutReference,
                horaireTravail == null ? null : horaireTravail.getHeureFidirana(),
                horaireTravail == null ? null : horaireTravail.getHeureFivoahana());
        demandeStatutService.update(statutSuivant);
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
}
