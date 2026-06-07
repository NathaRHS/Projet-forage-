package com.example.app.entity;

import org.springframework.format.annotation.DateTimeFormat;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "DetailDevis")
public class DetailDevis {

    private static final float REMISE_PRIX_SEUIL = 1_000_000f;
    private static final float REMISE_RATE = 0.10f;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "devis_id", nullable = false)
    private Devis devis;

    @Column(name = "description", nullable = false, length = 255)
    private String description;

    @Column(name = "quantite", nullable = false)
    private Integer quantite;

    @Column(name = "prix", nullable = false)
    private Float prix;

    @Column(name = "date_detail_devis", nullable = false)
    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private LocalDateTime dateDetailDevis;

    public DetailDevis() {
    }

    public DetailDevis(Devis devis, String description, Float prix, LocalDateTime dateDetailDevis) {
        this(devis, description, 1, prix, dateDetailDevis);
    }

    public DetailDevis(Devis devis, String description, Integer quantite, Float prix, LocalDateTime dateDetailDevis) {
        this.devis = devis;
        this.description = description;
        this.quantite = quantite;
        this.prix = prix;
        this.dateDetailDevis = dateDetailDevis;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Devis getDevis() {
        return devis;
    }

    public void setDevis(Devis devis) {
        this.devis = devis;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Integer getQuantite() {
        return quantite;
    }

    public void setQuantite(Integer quantite) {
        this.quantite = quantite;
    }

    public Float getPrix() {
        return prix;
    }

    public void setPrix(Float prix) {
        this.prix = prix;
    }

    public LocalDateTime getDateDetailDevis() {
        return dateDetailDevis;
    }

    public void setDateDetailDevis(LocalDateTime dateDetailDevis) {
        this.dateDetailDevis = dateDetailDevis;
    }

    public Float getPrixTotal() {
        if (quantite == null || prix == null) {
            return null;
        }
        return quantite * prix;
    }

    public static Float appliquerRemise(Float prix) {
        if (prix == null) {
            return null;
        }

        if (prix >= REMISE_PRIX_SEUIL) {
            return prix * (1 - REMISE_RATE);
        }
        return prix;
    }

    public static Float calculatePrixTotal(Integer quantite, Float prix) {
        if (quantite == null || prix == null) {
            return null;
        }

        return quantite * appliquerRemise(prix);
    }
}
