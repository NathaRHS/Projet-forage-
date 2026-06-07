# Lavadrano - Application MVC Spring/JSP

Application web MVC realisee en Java avec Spring Boot, Spring MVC, JSP, Spring Data JPA et MySQL.

Le projet gere un processus metier autour de demandes de forage : clients, demandes, devis, details de devis, statuts de traitement, suivis et indicateurs de chiffre d'affaires.

## Objectif du projet

Ce projet a ete developpe dans un contexte universitaire afin de pratiquer une architecture MVC Java cote serveur.

L'objectif principal est de construire une application web complete avec :

- une couche controleur pour gerer les routes HTTP ;
- une couche service pour organiser la logique metier ;
- une couche repository pour acceder aux donnees ;
- des entites JPA pour representer le modele relationnel ;
- des vues JSP pour afficher les ecrans de gestion ;
- une base MySQL pour persister les donnees.

## Stack technique

- Java 17
- Spring Boot 2.7
- Spring MVC
- Spring Data JPA
- Hibernate
- MySQL
- JSP
- HTML, CSS, JavaScript
- Maven

## Architecture MVC

Le projet suit une organisation en couches :

```text
src/main/java/com/example/app/
  controller/     Controleurs Spring MVC
  service/        Interfaces de services
  service/impl/   Implementations metier
  repository/     Acces aux donnees avec Spring Data JPA
  entity/         Entites JPA
  dto/            Objets de formulaire
  constants/      Constantes metier
```

Les vues sont placees dans :

```text
src/main/webapp/WEB-INF/jsp/
```

Les ressources applicatives sont dans :

```text
src/main/resources/
```

## Fonctionnalites principales

- Gestion des clients
- Creation et suivi des demandes
- Creation de devis a partir d'une demande
- Ajout de lignes de details de devis
- Gestion des types de devis
- Gestion des statuts de demande
- Calcul de durees entre statuts
- Calcul de duree simple et de duree ouvrable
- Gestion des horaires de travail
- Gestion de niveaux/couleurs selon des parametres de duree
- Dashboard de suivi
- Calcul du chiffre d'affaires
- Recherche de client avec retour JSON

## Routes principales

| Fonction | Route |
| --- | --- |
| Accueil | `/` |
| Clients | `/clients` |
| Demandes | `/demandes` |
| Devis | `/devis` |
| Details de devis | `/details-devis` |
| Types de devis | `/types-devis` |
| Statuts | `/statuts` |
| Statuts des demandes | `/demande-statuts` |
| Suivis client | `/suivis-client` |
| Dashboard | `/dashboard` |
| Chiffre d'affaires | `/chiffre-affaire` |

## Modele metier simplifie

Un client peut effectuer une ou plusieurs demandes.

Une demande peut avoir :

- un ou plusieurs devis ;
- plusieurs statuts successifs ;
- des suivis associes.

Un devis est compose de lignes de details. Chaque ligne contient une description, une quantite, un prix et une date.

Les statuts permettent de suivre l'avancement d'une demande dans le temps. Le projet calcule aussi des durees entre deux passages de statut.

## Points techniques mis en pratique

- Injection de dependances par constructeur
- Controleurs Spring MVC avec `Model`
- Formulaires JSP relies a des objets Java
- Repositories Spring Data JPA
- Requetes SQL natives avec `@Query`
- Relations JPA `@ManyToOne` et `@OneToMany`
- Transactions avec `@Transactional`
- DTO pour formulaire de creation de devis
- Endpoints JSON ponctuels avec `@ResponseBody`
- Dashboard avec donnees agregees

## Configuration locale

La configuration principale se trouve dans :

```text
src/main/resources/application.properties
```

Par defaut, l'application utilise :

```text
server.port=8083
spring.datasource.url=jdbc:mysql://localhost:3306/lavadrano
```

La base MySQL attendue est :

```text
lavadrano
```

## Lancer le projet

Compiler le projet :

```bash
mvn clean package
```

Lancer l'application :

```bash
mvn spring-boot:run
```

Puis ouvrir :

```text
http://localhost:8083/
```

## Fichiers utiles

- `pom.xml` : configuration Maven et dependances
- `src/main/resources/application.properties` : configuration Spring/MySQL
- `Tables-vaovao.sql` : schema SQL principal du domaine demande/devis
- `src/main/webapp/assets/app.css` : styles globaux
- `src/main/webapp/WEB-INF/jsp/` : pages JSP

## Limites connues

Ce projet est un projet universitaire MVC. Il n'a pas pour objectif d'etre une application production-ready.

Les points suivants peuvent etre ameliores :

- ajout de tests automatises ;
- externalisation des identifiants de base de donnees ;
- nettoyage des fichiers generes ou temporaires ;
- meilleure separation entre logique de vue et JSP ;
- remplacement progressif des scriptlets JSP par JSTL/EL ;
- gestion plus complete de la validation et des erreurs ;
- ajout d'un `.gitignore` adapte a Maven/Java.

## Positionnement

Ce projet demontre une premiere maitrise pratique d'une application Java MVC avec base de donnees relationnelle.

Il met surtout en avant :

- la comprehension du modele MVC ;
- la manipulation de Spring MVC et JPA ;
- la construction d'ecrans CRUD complets ;
- la gestion d'un flux metier multi-entites ;
- la capacite a structurer un projet Java en couches.
