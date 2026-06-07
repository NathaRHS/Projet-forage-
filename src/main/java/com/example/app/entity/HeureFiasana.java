package com.example.app.entity;

import org.springframework.format.annotation.DateTimeFormat;

import javax.persistence.*;
import java.time.LocalTime;

@Entity
@Table(name = "HeureFiasana")
public class HeureFiasana {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @Column(name = "HeureFidirana", nullable = false)
    @DateTimeFormat(pattern = "HH:mm")
    private LocalTime heureFidirana;

    @Column(name = "HeureFivoahana", nullable = false)
    @DateTimeFormat(pattern = "HH:mm")
    private LocalTime heureFivoahana;


    public Long getId() {
        return id;
    }


    public void setId(Long id) {
        this.id = id;
    }


    public LocalTime getHeureFidirana() {
        return heureFidirana;
    }


    public void setHeureFidirana(LocalTime heureFidirana) {
        this.heureFidirana = heureFidirana;
    }


    public LocalTime getHeureFivoahana() {
        return heureFivoahana;
    }


    public void setHeureFivoahana(LocalTime heureFivoahana) {
        this.heureFivoahana = heureFivoahana;
    }
}
