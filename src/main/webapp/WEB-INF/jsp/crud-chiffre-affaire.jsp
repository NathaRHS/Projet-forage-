<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.math.BigDecimal,java.text.NumberFormat,java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,java.util.Locale,com.example.app.entity.DetailDevis" %>
<%
    List<DetailDevis> detailsDevis = (List<DetailDevis>) request.getAttribute("detailsDevis");
    BigDecimal chiffreAffaire = (BigDecimal) request.getAttribute("chiffreAffaire");
    Integer nombreLignes = (Integer) request.getAttribute("nombreLignes");

    if (detailsDevis == null) {
        detailsDevis = Collections.emptyList();
    }
    if (chiffreAffaire == null) {
        chiffreAffaire = BigDecimal.ZERO.setScale(2, java.math.RoundingMode.HALF_UP);
    }
    if (nombreLignes == null) {
        nombreLignes = 0;
    }

    NumberFormat amountFormatter = NumberFormat.getNumberInstance(Locale.FRANCE);
    amountFormatter.setMinimumFractionDigits(2);
    amountFormatter.setMaximumFractionDigits(2);
    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chiffre d'affaires</title>
    <style>
    table td{
        width:80px;
        height:60px;

    }
       
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Chiffre d'affaires</h1>
        <p>Somme de tous les montants calculés dans les lignes de détail de devis.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/clients">Clients</a>
            <a href="/demandes">Demandes</a>
            <a href="/types-devis">Types Devis</a>
            <a href="/devis">Devis</a>
            <a href="/details-devis">Details Devis</a>
            <a href="/statuts">Statuts</a>
            <a class="active" href="/chiffre-affaire">Chiffre Affaire</a>
        </div>
    </header>

    <div class="summary">
        <section class="hero">
            <small>Revenu cumulé</small>
            <h1><%= amountFormatter.format(chiffreAffaire) %></h1>
        </section>
        <section class="metric">

        </section>
    </div>

    <div class="section">
        <h2>Contribution des lignes</h2>
        <% if (detailsDevis.isEmpty()) { %>
            <div class="empty">Aucune ligne de détail de devis enregistrée.</div>
        <% } else { %>
            <table border="1">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Devis</th>
                    <th>Description</th>
                    <th>Quantite</th>
                    <th>Prix remisé</th>
                    <th>Date</th>
                </tr>
                </thead>
                <tbody>
                <% for (DetailDevis detail : detailsDevis) { %>
                    <%
                        String devisLabel = "-";
                        if (detail.getDevis() != null && detail.getDevis().getId() != null) {
                            devisLabel = "#" + detail.getDevis().getId();
                        }
                        String dateLabel = detail.getDateDetailDevis() == null ? "-" : displayDate.format(detail.getDateDetailDevis());
                    %>
                    <tr>
                        <td><%= detail.getId() == null ? "" : detail.getId() %></td>
                        <td><%= devisLabel %></td>
                        <td><%= detail.getDescription() == null ? "" : detail.getDescription() %></td>
                        <td><%= detail.getQuantite() == null ? "" : detail.getQuantite() %></td>
                        <td class="amount"><%= detail.getPrix() == null ? "" : amountFormatter.format(detail.getPrix()) %></td>
                        <td><%= dateLabel %></td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        <% } %>
    </div>
</div>
</body>
</html>
