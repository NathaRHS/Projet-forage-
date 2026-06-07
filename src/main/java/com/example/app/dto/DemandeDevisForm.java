package com.example.app.dto;

import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class DemandeDevisForm {

    private Long demandeId;
    private Long typeDevisId;

    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private LocalDateTime dateDevis;

    private List<DetailDevisLineForm> details = new ArrayList<>();

    public Long getDemandeId() {
        return demandeId;
    }

    public void setDemandeId(Long demandeId) {
        this.demandeId = demandeId;
    }

    public Long getTypeDevisId() {
        return typeDevisId;
    }

    public void setTypeDevisId(Long typeDevisId) {
        this.typeDevisId = typeDevisId;
    }

    public LocalDateTime getDateDevis() {
        return dateDevis;
    }

    public void setDateDevis(LocalDateTime dateDevis) {
        this.dateDevis = dateDevis;
    }

    public List<DetailDevisLineForm> getDetails() {
        return details;
    }

    public void setDetails(List<DetailDevisLineForm> details) {
        this.details = details;
    }
}
