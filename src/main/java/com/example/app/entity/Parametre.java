package com.example.app.entity;

import javax.persistence.*;

@Entity
@Table(name = "Parametre")
public class Parametre {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @ManyToOne
    @JoinColumn(name = "statut_debut_id", nullable = false)
    private Statut statutDebut;

    @ManyToOne
    @JoinColumn(name = "statut_fin_id", nullable = false)
    private Statut statutFin;

    @Column(name = "intervalle1", nullable = false)
    private Integer intervalle1;

    @Column(name = "intervalle2", nullable = false)
    private Integer intervalle2;

    @ManyToOne
    @JoinColumn(name = "niveau_id", nullable = false)
    private Couleur niveau;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Statut getStatutDebut() { return statutDebut; }
    public void setStatutDebut(Statut statutDebut) { this.statutDebut = statutDebut; }

    public Statut getStatutFin() { return statutFin; }
    public void setStatutFin(Statut statutFin) { this.statutFin = statutFin; }

    public Integer getIntervalle1() { return intervalle1; }
    public void setIntervalle1(Integer intervalle1) { this.intervalle1 = intervalle1; }

    public Integer getIntervalle2() { return intervalle2; }
    public void setIntervalle2(Integer intervalle2) { this.intervalle2 = intervalle2; }

    public Couleur getNiveau() { return niveau; }
    public void setNiveau(Couleur niveau) { this.niveau = niveau; }
}
