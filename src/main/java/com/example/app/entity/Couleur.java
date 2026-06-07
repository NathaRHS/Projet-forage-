package com.example.app.entity;

import javax.persistence.*;

@Entity
@Table(name = "Niveau")
public class Couleur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @Column(name = "designation", nullable = false, length = 50)
    private String designation;

    @Column(name = "couleur", nullable = false, length = 50)
    private String couleur;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getDesignation() { return designation; }
    public void setDesignation(String designation) { this.designation = designation; }

    public String getCouleur() { return couleur; }
    public void setCouleur(String couleur) { this.couleur = couleur; }
}
