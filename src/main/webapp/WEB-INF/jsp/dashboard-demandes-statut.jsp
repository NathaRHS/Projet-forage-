<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.Client,com.example.app.entity.Demande,com.example.app.entity.DemandeStatut,com.example.app.entity.Statut" %>
<%
    Statut statut = (Statut) request.getAttribute("statut");
    List<DemandeStatut> demandeStatuts = (List<DemandeStatut>) request.getAttribute("demandeStatuts");

    if (demandeStatuts == null) {
        demandeStatuts = Collections.emptyList();
    }
    LocalDateTime lastDate = request.getAttribute("lastDate") != null ? (LocalDateTime) request.getAttribute("lastDate") : null;
    out.println("<!-- Last passage date: " + (lastDate != null ? lastDate.toString() : "null") + " -->");

    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    String statutNom = statut != null && statut.getNomStatut() != null ? statut.getNomStatut() : "-";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demandes par statut</title>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="shell">
    <section class="hero">
        <div>
            <p class="eyebrow">Dashboard</p>
            <h1>Demandes passées par le statut <%= statutNom %></h1>
            <p class="subtitle">Chaque ligne correspond à un passage d'une demande par ce statut. Clique sur l'identifiant de demande pour ouvrir son détail.</p>
        </div>
        <nav class="nav">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demandes">Demandes</a>
            <a href="/statuts">Statuts</a>
        </nav>
    </section>

    <section class="summary">
        <article class="metric">
            <span class="label">Statut</span>
            <strong><%= statutNom %></strong>
            <p>Nom du statut sélectionné depuis le dashboard.</p>
        </article>
        <article class="metric">
            <span class="label">Occurrences</span>
            <strong><%= demandeStatuts.size() %></strong>
            <p>Nombre total de passages enregistrés sur ce statut.</p>
        </article>
    </section>

    <section class="panel">
        <div>
            <h2>Liste des demandes</h2>
            <p class="note">La date affichée correspond à la date de passage au statut.</p>
        </div>

        <% if (demandeStatuts.isEmpty()) { %>
            <div class="empty">Aucune demande n'est encore passée par ce statut.</div>
        <% } else { %>
            <table>
                <thead>
                <tr>
                    <th>Date statut</th>
                    <th>Demande</th>
                    <th>Client</th>
                    <th>Lieu</th>
                    <th>Observation</th>
                </tr>
                </thead>
                <tbody>
                <% for (DemandeStatut demandeStatut : demandeStatuts) {
                    Demande demande = demandeStatut.getDemande();
                    Client client = demande == null ? null : demande.getClient();
                    String clientNom = client != null && client.getNom() != null ? client.getNom() : "-";
                %>
                    <tr>
                        <td><%= demandeStatut.getDateStatut() == null ? "-" : displayDate.format(demandeStatut.getDateStatut()) %></td>
                        <td>
                            <% if (demande != null && demande.getId() != null) { %>
                                <a class="table-link" href="/detail-demande/<%= demande.getId() %>">Demande #<%= demande.getId() %></a>
                            <% } else { %>
                                -
                            <% } %>
                        </td>
                        <td><%= clientNom %></td>
                        <td><%= demande == null || demande.getLieu() == null ? "-" : demande.getLieu() %></td>
                        <td><%= demandeStatut.getObservation() == null || demandeStatut.getObservation().isBlank() ? "-" : demandeStatut.getObservation() %></td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        <% } %>
    </section>
</div>
</body>
</html>
