package com.example.app.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import org.springframework.format.annotation.DateTimeFormat;

import javax.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "Demande")
public class Demande {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @ManyToOne
    @JoinColumn(name = "client_id", nullable = false)
    private Client client;

    @Column(name = "lieu", nullable = false, length = 255)
    private String lieu;

    @Column(name = "distance", nullable = false)
    private Float distance;

    @Column(name = "date_appel", nullable = false)
    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private LocalDateTime dateAppel;

    @JsonIgnore
    @OneToMany(mappedBy = "demande", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Devis> devis = new ArrayList<>();

    @JsonIgnore
    @OneToMany(mappedBy = "demande", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<DemandeStatut> demandeStatuts = new ArrayList<>();

    @JsonIgnore
    @OneToMany(mappedBy = "demande", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SuiviClient> suivisClient = new ArrayList<>();

    public Demande() {
    }

    public Demande(Client client, String lieu, Float distance, LocalDateTime dateAppel) {
        this.client = client;
        this.lieu = lieu;
        this.distance = distance;
        this.dateAppel = dateAppel;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Client getClient() {
        return client;
    }

    public void setClient(Client client) {
        this.client = client;
    }

    public String getLieu() {
        return lieu;
    }

    public void setLieu(String lieu) {
        this.lieu = lieu;
    }

    public Float getDistance() {
        return distance;
    }

    public void setDistance(Float distance) {
        this.distance = distance;
    }

    public LocalDateTime getDateAppel() {
        return dateAppel;
    }

    public void setDateAppel(LocalDateTime dateAppel) {
        this.dateAppel = dateAppel;
    }

    public List<Devis> getDevis() {
        return devis;
    }

    public void setDevis(List<Devis> devis) {
        this.devis = devis;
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
}
