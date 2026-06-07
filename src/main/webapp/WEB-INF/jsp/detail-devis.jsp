<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.text.NumberFormat,java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,java.util.Locale,com.example.app.entity.Client,com.example.app.entity.Demande,com.example.app.entity.DetailDevis,com.example.app.entity.Devis,com.example.app.entity.TypeDevis" %>
<%
    Devis devis = (Devis) request.getAttribute("devis");
    List<DetailDevis> detailsDevis = (List<DetailDevis>) request.getAttribute("detailsDevis");

    if (detailsDevis == null) {
        detailsDevis = Collections.emptyList();
    }

    if (devis == null) {
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détail devis</title>
    <style>
        body{font-family:Georgia,"Times New Roman",serif;background:#f6f2e8;color:#1f2933;margin:0;padding:40px 18px}
        .box{max-width:760px;margin:0 auto;background:#fffdf8;border:1px solid #e7dcc7;border-radius:24px;padding:28px;box-shadow:0 18px 45px rgba(44,52,64,.10)}
        a{color:#0f766e;text-decoration:none}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
    <div class="box">
        <p>Devis introuvable.</p>
        <p><a href="/demandes">Retour aux demandes</a></p>
    </div>
</body>
</html>
<%
        return;
    }

    Demande demande = devis.getDemande();
    Client client = demande == null ? null : demande.getClient();
    TypeDevis typeDevis = devis.getTypeDevis();
    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    NumberFormat moneyFormat = NumberFormat.getNumberInstance(Locale.FRANCE);
    moneyFormat.setMinimumFractionDigits(2);
    moneyFormat.setMaximumFractionDigits(2);

    float totalGeneral = 0f;
    for (DetailDevis detail : detailsDevis) {
        if (detail.getPrixTotal() != null) {
            totalGeneral += detail.getPrixTotal();
        }
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détail devis</title>
    <style>
        :root{
            --bg:#f6f2e8;
            --paper:#fffdf8;
            --paper-strong:#fffaf0;
            --ink:#1f2933;
            --muted:#6b7280;
            --line:#e7dcc7;
            --accent:#0f766e;
            --accent-soft:#d7f3ee;
            --warm:#c97b34;
            --shadow:0 18px 45px rgba(44, 52, 64, .10);
        }
        *{box-sizing:border-box}
        body{
            margin:0;
            min-height:100vh;
            font-family:Georgia,"Times New Roman",serif;
            color:var(--ink);
            background:
                radial-gradient(circle at top left, rgba(15,118,110,.18), transparent 28%),
                radial-gradient(circle at bottom right, rgba(201,123,52,.16), transparent 34%),
                linear-gradient(180deg, #fbf7ef 0%, var(--bg) 100%);
            padding:28px 18px 42px;
        }
        .shell{max-width:1180px;margin:0 auto}
        .hero,.panel{
            background:rgba(255,253,248,.92);
            border:1px solid rgba(231,220,199,.9);
            border-radius:28px;
            box-shadow:var(--shadow);
        }
        .hero{padding:30px;margin-bottom:24px}
        .eyebrow{
            font-size:12px;
            text-transform:uppercase;
            letter-spacing:.18em;
            color:var(--accent);
            margin:0 0 8px;
        }
        h1,h2{margin:0}
        h1{font-size:clamp(2rem, 4vw, 3.5rem)}
        .subtitle{
            margin:10px 0 0;
            max-width:760px;
            color:var(--muted);
            line-height:1.6;
        }
        .nav{
            display:flex;
            flex-wrap:wrap;
            gap:10px;
            margin-top:22px;
        }
        .nav a{
            text-decoration:none;
            color:var(--ink);
            background:var(--paper-strong);
            border:1px solid var(--line);
            border-radius:999px;
            padding:11px 16px;
            transition:.2s ease;
        }
        .nav a:hover{
            transform:translateY(-1px);
            border-color:var(--accent);
            color:var(--accent);
        }
        .summary{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(190px,1fr));
            gap:16px;
            margin-bottom:24px;
        }
        .stat{
            padding:20px;
            border-radius:22px;
            background:linear-gradient(180deg, rgba(255,250,240,.96), rgba(255,255,255,.92));
            border:1px solid var(--line);
            box-shadow:var(--shadow);
        }
        .stat span{
            display:block;
            font-size:12px;
            text-transform:uppercase;
            letter-spacing:.12em;
            color:var(--muted);
            margin-bottom:10px;
        }
        .stat strong{font-size:1.18rem}
        .grid{
            display:grid;
            grid-template-columns:.95fr 1.35fr;
            gap:20px;
        }
        .panel{padding:24px}
        .panel p.note{
            margin:8px 0 0;
            color:var(--muted);
            line-height:1.6;
        }
        table{width:100%;border-collapse:collapse;margin-top:12px}
        th,td{
            padding:14px 12px;
            border-bottom:1px solid var(--line);
            text-align:left;
            vertical-align:top;
        }
        th{
            font-size:12px;
            text-transform:uppercase;
            letter-spacing:.12em;
            color:var(--muted);
        }
        tbody tr:hover{background:rgba(15,118,110,.05)}
        .amount{font-weight:700;color:#14532d}
        .empty{
            margin-top:16px;
            padding:20px;
            border-radius:20px;
            border:1px dashed var(--line);
            background:rgba(255,250,240,.9);
            color:var(--muted);
        }
        @media (max-width:920px){
            .grid{grid-template-columns:1fr}
        }
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="shell">
    <section class="hero">
        <p class="eyebrow">Devis</p>
        <h1>Détail du devis #<%= devis.getId() == null ? "-" : devis.getId() %></h1>
        <p class="subtitle">Lecture détaillée des lignes de prestation, du total calculé et du contexte de la demande d'origine.</p>
        <nav class="nav">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demandes">Demandes</a>
            <% if (demande != null && demande.getId() != null) { %>
                <a href="/detail-demande/<%= demande.getId() %>">Retour à la demande</a>
            <% } %>
            <a href="/details-devis">CRUD détails devis</a>
        </nav>
    </section>

    <section class="summary">
        <article class="stat">
            <span>Type devis</span>
            <strong><%= typeDevis == null || typeDevis.getType() == null ? "-" : typeDevis.getType() %></strong>
        </article>
        <article class="stat">
            <span>Date devis</span>
            <strong><%= devis.getDateDevis() == null ? "-" : displayDate.format(devis.getDateDevis()) %></strong>
        </article>
        <article class="stat">
            <span>Client</span>
            <strong><%= client == null || client.getNom() == null ? "-" : client.getNom() %></strong>
        </article>
        <article class="stat">
            <span>Total devis</span>
            <strong><%= moneyFormat.format(totalGeneral) %></strong>
        </article>
    </section>

    <section class="grid">
        <article class="panel">
            <h2>Contexte</h2>
            <p class="note">Informations utiles pour rattacher ce devis à la demande et au client.</p>
            <table>
                <tbody>
                <tr>
                    <th>ID demande</th>
                    <td><%= demande == null || demande.getId() == null ? "-" : demande.getId() %></td>
                </tr>
                <tr>
                    <th>Lieu</th>
                    <td><%= demande == null || demande.getLieu() == null ? "-" : demande.getLieu() %></td>
                </tr>
                <tr>
                    <th>Distance</th>
                    <td><%= demande == null || demande.getDistance() == null ? "-" : demande.getDistance() %></td>
                </tr>
                <tr>
                    <th>Client</th>
                    <td><%= client == null || client.getNom() == null ? "-" : client.getNom() %></td>
                </tr>
                <tr>
                    <th>Téléphone</th>
                    <td><%= client == null || client.getTelephone() == null ? "-" : client.getTelephone() %></td>
                </tr>
                </tbody>
            </table>
        </article>

        <article class="panel">
            <h2>Lignes du devis</h2>
            <p class="note">Montants affichés à partir des valeurs stockées sur chaque détail.</p>
            <% if (detailsDevis.isEmpty()) { %>
                <div class="empty">Aucun détail enregistré pour ce devis.</div>
            <% } else { %>
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Description</th>
                        <th>Quantité</th>
                        <th>Prix unitaire</th>
                        <th>Date détail</th>
                        <th>Total ligne</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (DetailDevis detail : detailsDevis) { %>
                        <tr>
                            <td><%= detail.getId() == null ? "-" : detail.getId() %></td>
                            <td><%= detail.getDescription() == null ? "-" : detail.getDescription() %></td>
                            <td><%= detail.getQuantite() == null ? "-" : detail.getQuantite() %></td>
                            <td><%= detail.getPrix() == null ? "-" : moneyFormat.format(detail.getPrix()) %></td>
                            <td><%= detail.getDateDetailDevis() == null ? "-" : displayDate.format(detail.getDateDetailDevis()) %></td>
                            <td class="amount"><%= detail.getPrixTotal() == null ? "-" : moneyFormat.format(detail.getPrixTotal()) %></td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            <% } %>
        </article>
    </section>
</div>
</body>
</html>
