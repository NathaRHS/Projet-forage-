<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.math.BigDecimal,java.text.NumberFormat,java.util.Collections,java.util.List,java.util.Locale,java.util.Map" %>
<%
    Integer totalClients = (Integer) request.getAttribute("totalClients");
    BigDecimal chiffreAffaire = (BigDecimal) request.getAttribute("chiffreAffaire");
    List<Map<String, Object>> statutCounts = (List<Map<String, Object>>) request.getAttribute("statutCounts");

    if (totalClients == null) {
        totalClients = 0;
    }
    if (chiffreAffaire == null) {
        chiffreAffaire = BigDecimal.ZERO;
    }
    if (statutCounts == null) {
        statutCounts = Collections.emptyList();
    }

    NumberFormat moneyFormat = NumberFormat.getNumberInstance(Locale.FRANCE);
    moneyFormat.setMinimumFractionDigits(2);
    moneyFormat.setMaximumFractionDigits(2);

    long totalDemandesAvecStatut = 0L;
    for (Map<String, Object> row : statutCounts) {
        Number count = (Number) row.get("count");
        if (count != null) {
            totalDemandesAvecStatut += count.longValue();
        }
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="shell">
    <section class="hero">
        <div>
            <p class="eyebrow">Pilotage</p>
            <h1>Dashboard commercial</h1>
            <p class="subtitle">Vue synthétique sur les clients, le chiffre d'affaires et la répartition des demandes par statut.</p>
        </div>
        <nav class="nav">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/clients">Clients</a>
            <a href="/demandes">Demandes</a>
            <a href="/devis">Devis</a>
            <a href="/details-devis">Détails devis</a>
            <a href="/statuts">Statuts</a>
        </nav>
    </section>

    <section class="summary">
        <article class="metric">
            <span class="label">Clients enregistrés</span>
            <strong><%= totalClients %></strong>
            <p>Total actuel de clients suivis dans l'application.</p>
        </article>
        <article class="metric">
            <span class="label">Chiffre d'affaires</span>
            <strong><%= moneyFormat.format(chiffreAffaire) %></strong>
            <p>Somme des lignes de détail devis enregistrées.</p>
        </article>
        <article class="metric">
            <span class="label">Demandes avec statut</span>
            <strong><%= totalDemandesAvecStatut %></strong>
            <p>Volume total issu du regroupement par statut.</p>
        </article>
    </section>

    <section class="grid" style="grid-template-columns:1.4fr .9fr;">
        <article class="panel">
            <div>
                <h2>Répartition des statuts</h2>
                <p class="note">Lecture rapide des volumes par étape de traitement.</p>
            </div>
            <% if (statutCounts.isEmpty()) { %>
                <div class="empty">Aucun statut disponible pour le moment.</div>
                <p class="note">Veuillez revenir plus tard pour consulter les statistiques.</p>
            <% } else { %>
                <table>
                    <thead>
                    <tr>
                        <th>Statut</th>
                        <th>Nombre</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (Map<String, Object> row : statutCounts) {
                        Number statutId = (Number) row.get("statutId");
                        String statutName = row.get("statutName") == null ? "-" : String.valueOf(row.get("statutName"));
                        Number count = (Number) row.get("count");
                    %>
                        <tr>
                            <td><%= statutName %></td>
                            <td>
                                <% if (statutId != null) { %>
                                    <a class="count-link" href="/dashboard/statuts/<%= statutId.longValue() %>/demandes"><%= count == null ? 0 : count.longValue() %></a>
                                <% } else { %>
                                    <%= count == null ? 0 : count.longValue() %>
                                <% } %>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            <% } %>
        </article>

        <aside class="panel">
            <div>
                <h2>Accès rapide</h2>
                <p class="note">Raccourcis vers les écrans les plus utilisés.</p>
            </div>
            <div class="status-list">
                <div class="status-item">
                    <strong><a class="cta" href="/clients">Gérer les clients</a></strong>
                    <span>Création, édition et consultation des contacts.</span>
                </div>
                <div class="status-item">
                    <strong><a class="cta" href="/demandes">Ouvrir les demandes</a></strong>
                    <span>Accès au flux demande puis devis.</span>
                </div>
                <div class="status-item">
                    <strong><a class="cta" href="/chiffre-affaire">Voir le chiffre d'affaires</a></strong>
                    <span>Lecture détaillée des montants calculés.</span>
                </div>
            </div>
        </aside>
    </section>
</div>
</body>
</html>
