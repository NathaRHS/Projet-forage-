package com.example.app.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;

import javax.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "Statut")
public class Statut {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @Column(name = "nom_statut", nullable = false, length = 255)
    private String nomStatut;

    @Column(name = "observation" , nullable = false,length = 255)
    private String observation;
    

    @JsonIgnore
    @OneToMany(mappedBy = "statut", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<DemandeStatut> demandeStatuts = new ArrayList<>();

    @JsonIgnore
    @OneToMany(mappedBy = "statut", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SuiviClient> suivisClient = new ArrayList<>();

    public Statut() {
    }

    public Statut(String nomStatut) {
        this.nomStatut = nomStatut;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNomStatut() {
        return nomStatut;
    }

    public void setNomStatut(String nomStatut) {
        this.nomStatut = nomStatut;
    }

    public List<DemandeStatut> getDemandeStatuts() {
        return demandeStatuts;
    }

    public void setDemandeStatuts(List<DemandeStatut> demandeStatuts) {
        this.demandeStatuts = demandeStatuts;
    }

    public List<SuiviClient> getSuivisClient() {
        return suivisClient;
    }

    public void setSuivisClient(List<SuiviClient> suivisClient) {
        this.suivisClient = suivisClient;
    }

    public String getObservation() {
        return observation;
    }

    public void setObservation(String observation) {
        this.observation = observation;
    }
}
