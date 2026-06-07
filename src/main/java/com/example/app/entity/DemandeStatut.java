package com.example.app.entity;

import org.springframework.format.annotation.DateTimeFormat;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "DemandeStatut")
public class DemandeStatut {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "demande_id", nullable = false)
    private Demande demande;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "statut_id", nullable = false)
    private Statut statut;

    @Column(name = "observation")
    private String observation;


    @Column(name = "date_statut", nullable = false)
    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private LocalDateTime dateStatut;

     @Column(name = "dureeTsotra" ,nullable = true)
     private Double dureeTsotra = 0.0;
     
    @Column(name = "dureeComplexe" ,nullable = true)
     private Double dureeComplexe = 0.0;

    @Column (name = "howManyWeekends" ,nullable = true)
    private Long howManyWeekends = 0L;

     

    public DemandeStatut() {
    }

    public DemandeStatut(Demande demande, Statut statut, LocalDateTime dateStatut) {
        this.demande = demande;
        this.statut = statut;
        this.dateStatut = dateStatut;
    }

    public Long getId() {
        return id;
    }

    

    public void setId(Long id) {
        this.id = id;
    }

    public Demande getDemande() {
        return demande;
    }

    public void setDemande(Demande demande) {
        this.demande = demande;
    }

    public Statut getStatut() {
        return statut;
    }

    public void setStatut(Statut statut) {
        this.statut = statut;
    }

    public LocalDateTime getDateStatut() {
        return dateStatut;
    }

    public void setDateStatut(LocalDateTime dateStatut) {
        this.dateStatut = dateStatut;
    }

    public String getObservation() {
        return observation;
    }

    public void setObservation(String observation) {
        this.observation = observation;
    }

    public Double getDureeTsotra() {
        return dureeTsotra;
    }

    public void setDureeTsotra(Double dureeTsotra) {
        this.dureeTsotra = dureeTsotra;
    }

    public Double getDureeComplexe() {
        return dureeComplexe;
    }

    public void setDureeComplexe(Double dureeComplexe) {
        this.dureeComplexe = dureeComplexe;
    }

    public Long getHowManyWeekends() {
        return howManyWeekends;
    }

    public void setHowManyWeekends(Long howManyWeekends) {
        this.howManyWeekends = howManyWeekends;
    }

    
}
