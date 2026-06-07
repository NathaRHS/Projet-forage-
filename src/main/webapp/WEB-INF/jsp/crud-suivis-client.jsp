<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.Demande,com.example.app.entity.Statut,com.example.app.entity.SuiviClient" %>
<%
    List<SuiviClient> suivisClient = (List<SuiviClient>) request.getAttribute("suivisClient");
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    List<Statut> statuts = (List<Statut>) request.getAttribute("statuts");
    SuiviClient suiviClient = (SuiviClient) request.getAttribute("suiviClient");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));

    if (suivisClient == null) {
        suivisClient = Collections.emptyList();
    }
    if (demandes == null) {
        demandes = Collections.emptyList();
    }
    if (statuts == null) {
        statuts = Collections.emptyList();
    }
    if (suiviClient == null) {
        suiviClient = new SuiviClient();
    }
    if (suiviClient.getDemande() == null) {
        suiviClient.setDemande(new Demande());
    }
    if (suiviClient.getStatut() == null) {
        suiviClient.setStatut(new Statut());
    }

    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    DateTimeFormatter inputDate = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Suivis Client</title>
    <style>
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:1100px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}.form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
        table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd}
        .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
        @media (max-width:700px){.form-row{grid-template-columns:1fr}}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Suivis Client</h1>
        <p>Historique des statuts lies aux demandes.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/statuts">Statuts</a>
            <a href="/demande-statuts">Demande Statuts</a>
            <a href="/chiffre-affaire">Chiffre Affaire</a>
        </div>
    </header>

    <div class="section">
        <h2>
            <% if (isEdit) { %>
                Modifier un suivi client
            <% } else { %>
                Nouveau suivi client
            <% } %>
        </h2>
        <form method="post" action="/suivis-client/save">
            <input type="hidden" name="id" value="<%= suiviClient.getId() == null ? "" : suiviClient.getId() %>">
            <div class="form-row">
                <div class="form-group">
                    <label>Demande</label>
                    <select name="demande.id" required>
                        <option value="">Selectionner</option>
                        <% for (Demande demande : demandes) {
                            boolean selected = suiviClient.getDemande() != null
                                    && demande.getId() != null
                                    && demande.getId().equals(suiviClient.getDemande().getId());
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
                    <label>Statut</label>
                    <select name="statut.id" required>
                        <option value="">Selectionner</option>
                        <% for (Statut statut : statuts) {
                            boolean selected = suiviClient.getStatut() != null
                                    && statut.getId() != null
                                    && statut.getId().equals(suiviClient.getStatut().getId());
                            String statutLabel = statut.getNomStatut() == null ? "" : statut.getNomStatut();
                        %>
                            <option value="<%= statut.getId() == null ? "" : statut.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= statutLabel %></option>
                        <% } %>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>Date suivi</label>
                <input type="datetime-local" name="dateSuivi" value="<%= suiviClient.getDateSuivi() == null ? "" : inputDate.format(suiviClient.getDateSuivi()) %>" required>
            </div>
            <button type="submit" class="btn">
                <% if (isEdit) { %>
                    Mettre a jour
                <% } else { %>
                    Enregistrer
                <% } %>
            </button>
            <a class="btn btn-secondary" href="/suivis-client">Reinitialiser</a>
        </form>
    </div>

    <div class="section">
        <h2>Liste des suivis client</h2>
        <table>
            <thead>
            <tr><th>ID</th><th>Demande</th><th>Statut</th><th>Date</th><th>Actions</th></tr>
            </thead>
            <tbody>
            <% if (suivisClient.isEmpty()) { %>
                <tr><td colspan="5">Aucun suivi client enregistre.</td></tr>
            <% } else {
                for (SuiviClient item : suivisClient) { %>
                    <%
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
                        String itemStatutLabel = item.getStatut() == null || item.getStatut().getNomStatut() == null
                                ? ""
                                : item.getStatut().getNomStatut();
                    %>
                    <tr>
                        <td><%= item.getId() == null ? "" : item.getId() %></td>
                        <td><%= itemDemandeLabel %></td>
                        <td><%= itemStatutLabel %></td>
                        <td><%= item.getDateSuivi() == null ? "-" : displayDate.format(item.getDateSuivi()) %></td>
                        <td>
                            <div class="action-buttons">
                                <a class="btn btn-edit" href="/suivis-client?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                                <form method="post" action="/suivis-client/<%= item.getId() == null ? "" : item.getId() %>/delete">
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
</div>
</body>
</html>
