package com.example.app.dto;

import com.example.app.entity.DetailDevis;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDateTime;

public class DetailDevisLineForm {

    private String description;
    private Integer quantite;
    private Float prix;

    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private LocalDateTime dateDetailDevis;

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
        return DetailDevis.calculatePrixTotal(quantite, prix);
    }
}
