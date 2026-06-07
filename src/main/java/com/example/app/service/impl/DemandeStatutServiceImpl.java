package com.example.app.service.impl;

import com.example.app.entity.DemandeStatut;
import com.example.app.repository.DemandeStatutRepository;
import com.example.app.service.DemandeStatutService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.DayOfWeek;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

@Service
@Transactional(readOnly = true)
public class DemandeStatutServiceImpl implements DemandeStatutService {

    private final DemandeStatutRepository demandeStatutRepository;

    public DemandeStatutServiceImpl(DemandeStatutRepository demandeStatutRepository) {
        this.demandeStatutRepository = demandeStatutRepository;
    }

    @Override
    @Transactional
    public void save(DemandeStatut demandeStatut) {
        demandeStatutRepository.save(demandeStatut);
    }

    @Override
    public List<Object[]> countByStatutId() {
        return demandeStatutRepository.countByStatutId();
    }

    @Override
    @Transactional
    public void update(DemandeStatut demandeStatut) {
        demandeStatutRepository.save(demandeStatut);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        if (demandeStatutRepository.existsById(id)) {
            demandeStatutRepository.deleteById(id);
        }
    }

    @Override
    public DemandeStatut findById(Long id) {
        return demandeStatutRepository.findById(id).orElse(null);
    }

    @Override
    public List<DemandeStatut> findAll() {
        return demandeStatutRepository.listAllOrderedByIdAsc();
    }

    @Override
    public Optional<DemandeStatut> findLatestByDemandeId(Long demandeId) {
        return demandeStatutRepository.findLatestByDemandeId(demandeId);
    }

    @Override
    public Optional<DemandeStatut> findPreviousForDemande(Long demandeId, LocalDateTime dateStatut, Long demandeStatutId) {
        if (demandeId == null || dateStatut == null || demandeStatutId == null) {
            return Optional.empty();
        }
        return demandeStatutRepository.findPreviousForDemande(demandeId, dateStatut, demandeStatutId);
    }

    @Override
    public Optional<DemandeStatut> findNextForDemande(Long demandeId, LocalDateTime dateStatut, Long demandeStatutId) {
        if (demandeId == null || dateStatut == null || demandeStatutId == null) {
            return Optional.empty();
        }
        return demandeStatutRepository.findNextForDemande(demandeId, dateStatut, demandeStatutId);
    }

    @Override
    public Optional<DemandeStatut> checkIfAlready(Long demandeId, Long statutId) {
        return demandeStatutRepository.checkIfAlready(demandeId, statutId);
    }

    @Override
    public List<DemandeStatut> findByStatutId(Long statutId) {
        return demandeStatutRepository.findByStatutIdOrderedByDateDesc(statutId);
    }

    @Override
    public Long CalculDuree(LocalDateTime date1, LocalDateTime date2) {
        Duration d = Duration.between(date1, date2);
        return d.toHours();
    }

    @Override
    public Double CalculDureeComplexe(
            LocalDateTime date1,
            LocalDateTime date2,
            LocalTime heureFidirana,
            LocalTime heureFivoahana) {
        if (date1 == null || date2 == null || heureFidirana == null || heureFivoahana == null) {
            return 0.0;
        }
        if (!date2.isAfter(date1) || !heureFivoahana.isAfter(heureFidirana)) {
            return 0.0;
        }

        LocalDate dateDebut = date1.toLocalDate();
        LocalDate dateFin = date2.toLocalDate();
        LocalDateTime debutTravailPremierJour = dateDebut.atTime(heureFidirana);
        LocalDateTime finTravailPremierJour = dateDebut.atTime(heureFivoahana);
        LocalDateTime debutTravailDernierJour = dateFin.atTime(heureFidirana);
        LocalDateTime finTravailDernierJour = dateFin.atTime(heureFivoahana);

        // System.out.println("=== CalculDureeComplexe ===");
        // System.out.println("date1 = " + date1);
        // System.out.println("date2 = " + date2);
        // System.out.println("heureFidirana = " + heureFidirana);
        // System.out.println("heureFivoahana = " + heureFivoahana);
        // System.out.println("dateDebut = " + dateDebut);
        // System.out.println("dateFin = " + dateFin);
        // System.out.println("debutTravailPremierJour = " + debutTravailPremierJour);
        // System.out.println("finTravailPremierJour = " + finTravailPremierJour);
        // System.out.println("debutTravailDernierJour = " + debutTravailDernierJour);
        // System.out.println("finTravailDernierJour = " + finTravailDernierJour);

        if (dateDebut.isEqual(dateFin)) {
            if (estWeekEnd(dateDebut)) {
                System.out.println("Meme jour, mais week-end: duree complexe = 0");
                return 0.0;
            }

            LocalDateTime debutEffectif = dateLaPlusTardive(date1, debutTravailPremierJour);
            LocalDateTime finEffective = dateLaPlusTot(date2, finTravailPremierJour);
            long dureeMemeJourEnMinutes = calculerMinutesNonNegatives(debutEffectif, finEffective);
            double dureeMemeJour = convertirMinutesEnHeuresDecimales(dureeMemeJourEnMinutes);

            System.out.println("Meme jour ouvrable");
            System.out.println("debutEffectif = " + debutEffectif);
            System.out.println("finEffective = " + finEffective);
            System.out.println("dureeMemeJourEnMinutes = " + dureeMemeJourEnMinutes);
            System.out.println("dureeMemeJour = " + dureeMemeJour);
            System.out.println("=== Fin CalculDureeComplexe ===");
            return dureeMemeJour;
        }

        long minutesPremierJour = estWeekEnd(dateDebut)
                ? 0L
                : calculerMinutesNonNegatives(dateLaPlusTardive(date1, debutTravailPremierJour), finTravailPremierJour);

        long minutesDernierJour = estWeekEnd(dateFin)
                ? 0L
                : calculerMinutesNonNegatives(debutTravailDernierJour, dateLaPlusTot(date2, finTravailDernierJour));

        long minutesParJourOuvrable = Duration.between(heureFidirana, heureFivoahana).toMinutes();
        long nombreJoursOuvrablesComplets = compterJoursOuvrablesEntre(dateDebut.plusDays(1), dateFin.minusDays(1));
        long totalMinutesJoursComplets = nombreJoursOuvrablesComplets * minutesParJourOuvrable;
        long dureeComplexeEnMinutes = minutesPremierJour + totalMinutesJoursComplets + minutesDernierJour;
        double dureeComplexe = convertirMinutesEnHeuresDecimales(dureeComplexeEnMinutes);

        // System.out.println("minutesPremierJour = " + minutesPremierJour);
        // System.out.println("minutesParJourOuvrable = " + minutesParJourOuvrable);
        // System.out.println("nombreJoursOuvrablesComplets = " + nombreJoursOuvrablesComplets);
        // System.out.println("totalMinutesJoursComplets = " + totalMinutesJoursComplets);
        // System.out.println("minutesDernierJour = " + minutesDernierJour);
        // System.out.println("dureeComplexeEnMinutes = " + dureeComplexeEnMinutes);
        // System.out.println("dureeComplexe = " + dureeComplexe);
        // System.out.println("=== Fin CalculDureeComplexe ===");

        return dureeComplexe;
    }

    public Double CalculDureeTsotra(LocalDateTime date1, LocalDateTime date2) {
        Duration d = Duration.between(date1, date2);
        long totalMinutes = d.toMinutes();
        double heuresDecimales = totalMinutes / 60.0;
        return heuresDecimales;
    }

    @Override
    public LocalDateTime getLastDate() {
        return demandeStatutRepository.getLastDate();
    }

    @Override
    public Long CompterWeekEnds(LocalDateTime date1, LocalDateTime date2) {
        long count = 0;
        LocalDateTime current = date1;

        while (current.isBefore(date2) || current.isEqual(date2)) {
            if (current.getDayOfWeek().getValue() == 6 || current.getDayOfWeek().getValue() == 7) {
                count++;
            }
            current = current.plusDays(1);
        }

        return count;
    }

    @Override
    public void recalculerDurees(
            DemandeStatut cible,
            DemandeStatut precedent,
            LocalTime heureFidirana,
            LocalTime heureFivoahana) {
        if (cible == null || cible.getDateStatut() == null) {
            return;
        }

        if (precedent == null || precedent.getDateStatut() == null) {
            cible.setDureeTsotra(0.0);
            cible.setDureeComplexe(0.0);
            cible.setHowManyWeekends(0L);
            return;
        }

        LocalDateTime datePrecedente = precedent.getDateStatut();
        LocalDateTime dateCourante = cible.getDateStatut();

        Double dureeTsotra = CalculDureeTsotra(datePrecedente, dateCourante);
        Long nombreWeekEnds = CompterWeekEnds(datePrecedente, dateCourante);
        Double dureeComplexe = CalculDureeComplexe(datePrecedente, dateCourante, heureFidirana, heureFivoahana);

        cible.setDureeTsotra(dureeTsotra);
        cible.setDureeComplexe(dureeComplexe);
        cible.setHowManyWeekends(nombreWeekEnds);
    }

    private long compterJoursOuvrablesEntre(LocalDate dateDebutIncluse, LocalDate dateFinIncluse) {
        if (dateDebutIncluse.isAfter(dateFinIncluse)) {
            return 0L;
        }

        long count = 0L;
        LocalDate dateCourante = dateDebutIncluse;
        while (!dateCourante.isAfter(dateFinIncluse)) {
            if (!estWeekEnd(dateCourante)) {
                count++;
            }
            dateCourante = dateCourante.plusDays(1);
        }
        return count;
    }

    private boolean estWeekEnd(LocalDate date) {
        DayOfWeek jourSemaine = date.getDayOfWeek();
        return jourSemaine == DayOfWeek.SATURDAY || jourSemaine == DayOfWeek.SUNDAY;
    }

    private LocalDateTime dateLaPlusTardive(LocalDateTime premiereDate, LocalDateTime secondeDate) {
        return premiereDate.isAfter(secondeDate) ? premiereDate : secondeDate;
    }

    private LocalDateTime dateLaPlusTot(LocalDateTime premiereDate, LocalDateTime secondeDate) {
        return premiereDate.isBefore(secondeDate) ? premiereDate : secondeDate;
    }

    private long calculerMinutesNonNegatives(LocalDateTime dateDebut, LocalDateTime dateFin) {
        if (!dateFin.isAfter(dateDebut)) {
            return 0L;
        }
        return Duration.between(dateDebut, dateFin).toMinutes();
    }

    private double convertirMinutesEnHeuresDecimales(long dureeEnMinutes) {
        return dureeEnMinutes / 60.0;
    }
}
