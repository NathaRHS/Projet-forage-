<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.Demande,com.example.app.entity.Devis,com.example.app.entity.DetailDevis,com.example.app.entity.TypeDevis" %>
<%
    List<Devis> devisList = (List<Devis>) request.getAttribute("devisList");
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    List<TypeDevis> typesDevis = (List<TypeDevis>) request.getAttribute("typesDevis");
    Devis devis = (Devis) request.getAttribute("devis");
    Devis selectedDevis = (Devis) request.getAttribute("selectedDevis");
    List<DetailDevis> detailsDevis = (List<DetailDevis>) request.getAttribute("detailsDevis");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));

    if (devisList == null) {
        devisList = Collections.emptyList();
    }
    if (demandes == null) {
        demandes = Collections.emptyList();
    }
    if (typesDevis == null) {
        typesDevis = Collections.emptyList();
    }
    if (detailsDevis == null) {
        detailsDevis = Collections.emptyList();
    }
    if (devis == null) {
        devis = new Devis();
    }
    if (devis.getDemande() == null) {
        devis.setDemande(new Demande());
    }
    if (devis.getTypeDevis() == null) {
        devis.setTypeDevis(new TypeDevis());
    }

    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    DateTimeFormatter inputDate = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    String selectedDevisLabel = "";
    if (selectedDevis != null) {
        StringBuilder label = new StringBuilder();
        if (selectedDevis.getId() != null) {
            label.append("#").append(selectedDevis.getId());
        }
        if (selectedDevis.getTypeDevis() != null
                && selectedDevis.getTypeDevis().getType() != null
                && !selectedDevis.getTypeDevis().getType().isEmpty()) {
            if (label.length() > 0) {
                label.append(" - ");
            }
            label.append(selectedDevis.getTypeDevis().getType());
        }
        selectedDevisLabel = label.toString();
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Devis</title>
    <style>
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:1100px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}.btn-view{background:#ff9800}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}.form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
        table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd}
        .action-buttons{display:flex;gap:10px;align-items:center;flex-wrap:wrap}.action-buttons form{margin:0}
        .selection-badge{display:inline-block;padding:8px 12px;border-radius:999px;background:#f2f4ff;color:#3949ab;margin-top:10px}
        @media (max-width:700px){.form-row{grid-template-columns:1fr}}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Devis</h1>
        <p>Gestion des devis avec affichage des details du devis selectionne.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demandes">Demandes</a>
            <a href="/types-devis">Types Devis</a>
            <a href="/details-devis">Details Devis</a>
            <a href="/chiffre-affaire">Chiffre Affaire</a>
        </div>
        <% if (selectedDevis != null) { %>
            <div class="selection-badge">Devis selectionne : <%= selectedDevisLabel %></div>
        <% } %>
    </header>

    <div class="section">
        <h2>
            <% if (isEdit) { %>
                Modifier un devis
            <% } else { %>
                Nouveau devis
            <% } %>
        </h2>
        <form method="post" action="/devis/save">
            <input type="hidden" name="id" value="<%= devis.getId() == null ? "" : devis.getId() %>">
            <div class="form-row">
                <div class="form-group">
                    <label>Demande</label>
                    <select name="demande.id" required>
                        <option value="">Selectionner</option>
                        <% for (Demande demande : demandes) {
                            boolean selected = devis.getDemande() != null
                                    && demande.getId() != null
                                    && demande.getId().equals(devis.getDemande().getId());
                            String demandeLabel = "";
                            if (demande != null) {
                                StringBuilder label = new StringBuilder();
                                if (demande.getId() != null) {
                                    label.append("#").append(demande.getId());
                                }
                                String lieu = demande.getLieu() == null ? "" : demande.getLieu();
                                if (!lieu.isEmpty()) {
                                    if (label.length() > 0) {
                                        label.append(" - ");
                                    }
                                    label.append(lieu);
                                }
                                demandeLabel = label.toString();
                            }
                        %>
                            <option value="<%= demande.getId() == null ? "" : demande.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= demandeLabel %></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Type devis</label>
                    <select name="typeDevis.id" required>
                        <option value="">Selectionner</option>
                        <% for (TypeDevis typeDevis : typesDevis) {
                            boolean selected = devis.getTypeDevis() != null
                                    && typeDevis.getId() != null
                                    && typeDevis.getId().equals(devis.getTypeDevis().getId());
                            String typeDevisLabel = typeDevis.getType() == null ? "" : typeDevis.getType();
                        %>
                            <option value="<%= typeDevis.getId() == null ? "" : typeDevis.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= typeDevisLabel %></option>
                        <% } %>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>Date devis</label>
                <input type="datetime-local" name="dateDevis" value="<%= devis.getDateDevis() == null ? "" : inputDate.format(devis.getDateDevis()) %>" required>
            </div>
            <button type="submit" class="btn">
                <% if (isEdit) { %>
                    Mettre a jour
                <% } else { %>
                    Enregistrer
                <% } %>
            </button>
            <a class="btn btn-secondary" href="/devis">Reinitialiser</a>
        </form>
    </div>

    <div class="section">
        <h2>Liste des devis</h2>
        <table>
            <thead><tr><th>ID</th><th>Demande</th><th>Type devis</th><th>Date devis</th><th>Actions</th></tr></thead>
            <tbody>
            <% if (devisList.isEmpty()) { %>
                <tr><td colspan="5">Aucun devis enregistre.</td></tr>
            <% } else {
                for (Devis item : devisList) {
                    String selectedIdForEdit = selectedDevis != null && selectedDevis.getId() != null
                            ? String.valueOf(selectedDevis.getId())
                            : String.valueOf(item.getId());
                    String itemDemandeLabel = "";
                    if (item.getDemande() != null) {
                        StringBuilder label = new StringBuilder();
                        if (item.getDemande().getId() != null) {
                            label.append("#").append(item.getDemande().getId());
                        }
                        String lieu = item.getDemande().getLieu() == null ? "" : item.getDemande().getLieu();
                        if (!lieu.isEmpty()) {
                            if (label.length() > 0) {
                                label.append(" - ");
                            }
                            label.append(lieu);
                        }
                        itemDemandeLabel = label.toString();
                    }
                    String itemTypeDevisLabel = item.getTypeDevis() == null || item.getTypeDevis().getType() == null
                            ? ""
                            : item.getTypeDevis().getType();
            %>
                <tr>
                    <td><%= item.getId() == null ? "" : item.getId() %></td>
                    <td><%= itemDemandeLabel %></td>
                    <td><%= itemTypeDevisLabel %></td>
                    <td><%= item.getDateDevis() == null ? "-" : displayDate.format(item.getDateDevis()) %></td>
                    <td>
                        <div class="action-buttons">
                            <a class="btn btn-view" href="/devis?selectedId=<%= item.getId() == null ? "" : item.getId() %>">Voir details</a>
                            <a class="btn btn-edit" href="/devis?editId=<%= item.getId() == null ? "" : item.getId() %>&selectedId=<%= selectedIdForEdit %>">Modifier</a>
                            <form method="post" action="/devis/<%= item.getId() == null ? "" : item.getId() %>/delete">
                                <button class="btn btn-delete" type="submit">Supprimer</button>
                            </form>
                        </div>
                    </td>
                </tr>
            <%  }
               } %>
            </tbody>
        </table>
    </div>

    <div class="section">
        <h2>Details du devis selectionne</h2>
        <% if (selectedDevis != null) { %>
            <table>
                <thead><tr><th>ID</th><th>Description</th><th>Quantite</th><th>Prix remisé</th><th>Date</th><th>Actions</th></tr></thead>
                <tbody>
                <% if (detailsDevis.isEmpty()) { %>
                    <tr><td colspan="6">Aucun detail pour ce devis.</td></tr>
                <% } else {
                    for (DetailDevis detail : detailsDevis) { %>
                        <%
                            String detailDate = detail.getDateDetailDevis() == null ? "-" : displayDate.format(detail.getDateDetailDevis());
                        %>
                        <tr>
                            <td><%= detail.getId() == null ? "" : detail.getId() %></td>
                            <td><%= detail.getDescription() == null ? "" : detail.getDescription() %></td>
                            <td><%= detail.getQuantite() == null ? "" : detail.getQuantite() %></td>
                            <td><%= detail.getPrix() == null ? "" : detail.getPrix() %></td>
                            <td><%= detailDate %></td>
                            <td>
                                <form method="post" action="/devis/<%= selectedDevis.getId() == null ? "" : selectedDevis.getId() %>/details/<%= detail.getId() == null ? "" : detail.getId() %>/delete">
                                    <button class="btn btn-delete" type="submit">Supprimer</button>
                                </form>
                            </td>
                        </tr>
                <%  }
                   } %>
                </tbody>
            </table>
        <% } else { %>
            <p>Selectionnez un devis pour voir ses details.</p>
        <% } %>
    </div>
</div>
</body>
</html>
