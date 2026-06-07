<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.Client,com.example.app.entity.Demande,com.example.app.entity.Devis,com.example.app.entity.TypeDevis" %>
<%
    Demande demande = (Demande) request.getAttribute("demande");
    List<Devis> devisList = (List<Devis>) request.getAttribute("devisList");

    if (devisList == null) {
        devisList = Collections.emptyList();
    }

    if (demande == null) {
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détail demande</title>
    <style>
        body{font-family:Georgia,"Times New Roman",serif;background:#f6f2e8;color:#1f2933;margin:0;padding:40px 18px}
        .box{max-width:760px;margin:0 auto;background:#fffdf8;border:1px solid #e7dcc7;border-radius:24px;padding:28px;box-shadow:0 18px 45px rgba(44,52,64,.10)}
        a{color:#0f766e;text-decoration:none}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
    <div class="box">
        <p>Demande introuvable.</p>
        <p><a href="/demandes">Retour aux demandes</a></p>
    </div>
</body>
</html>
<%
        return;
    }

    Client client = demande.getClient();
    String clientNom = client != null && client.getNom() != null ? client.getNom() : "-";
    String clientTelephone = client != null && client.getTelephone() != null ? client.getTelephone() : "-";
    String clientEmail = client != null && client.getEmail() != null ? client.getEmail() : "-";
    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détail demande</title>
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
                radial-gradient(circle at top left, rgba(201,123,52,.18), transparent 28%),
                radial-gradient(circle at top right, rgba(15,118,110,.16), transparent 34%),
                linear-gradient(180deg, #fbf7ef 0%, var(--bg) 100%);
            padding:28px 18px 42px;
        }
        .shell{max-width:1120px;margin:0 auto}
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
        .nav a,.action-link{
            text-decoration:none;
            color:var(--ink);
            background:var(--paper-strong);
            border:1px solid var(--line);
            border-radius:999px;
            padding:11px 16px;
            transition:.2s ease;
        }
        .nav a:hover,.action-link:hover{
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
        .stat strong{font-size:1.2rem}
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
        }
        th{
            font-size:12px;
            text-transform:uppercase;
            letter-spacing:.12em;
            color:var(--muted);
        }
        tbody tr:hover{background:rgba(15,118,110,.05)}
        .table-link{
            color:var(--accent);
            text-decoration:none;
            font-weight:600;
        }
        .empty{
            margin-top:16px;
            padding:20px;
            border-radius:20px;
            border:1px dashed var(--line);
            background:rgba(255,250,240,.9);
            color:var(--muted);
        }
        @media (max-width:900px){
            .grid{grid-template-columns:1fr}
        }
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="shell">
    <section class="hero">
        <p class="eyebrow">Demande</p>
        <h1>Détail de la demande #<%= demande.getId() %></h1>
        <p class="subtitle">Vue consolidée du client, du contexte de la demande et des devis générés à partir de cette entrée.</p>
        <nav class="nav">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demandes">Demandes</a>
            <% if (client != null && client.getId() != null) { %>
                <a href="/listeDemandes/<%= client.getId() %>">Autres demandes du client</a>
            <% } %>
        </nav>
    </section>

    <section class="summary">
        <article class="stat">
            <span>Lieu</span>
            <strong><%= demande.getLieu() == null ? "-" : demande.getLieu() %></strong>
        </article>
        <article class="stat">
            <span>Distance</span>
            <strong><%= demande.getDistance() == null ? "-" : demande.getDistance() %></strong>
        </article>
        <article class="stat">
            <span>Date appel</span>
            <strong><%= demande.getDateAppel() == null ? "-" : displayDate.format(demande.getDateAppel()) %></strong>
        </article>
        <article class="stat">
            <span>Devis liés</span>
            <strong><%= devisList.size() %></strong>
        </article>
    </section>

    <section class="grid">
        <article class="panel">
            <h2>Client</h2>
            <p class="note">Informations disponibles sur le demandeur associé à cette demande.</p>
            <table>
                <tbody>
                <tr>
                    <th>Nom</th>
                    <td><%= clientNom %></td>
                </tr>
                <tr>
                    <th>Téléphone</th>
                    <td><%= clientTelephone %></td>
                </tr>
                <tr>
                    <th>Email</th>
                    <td><%= clientEmail %></td>
                </tr>
                </tbody>
            </table>
        </article>

        <article class="panel">
            <h2>Devis associés</h2>
            <p class="note">Chaque devis ouvre son propre écran de détail avec ses lignes et totaux.</p>
            <% if (devisList.isEmpty()) { %>
                <div class="empty">Aucun devis associé à cette demande.</div>
            <% } else { %>
                <table>
                    <thead>
                    <tr>
                        <th>ID devis</th>
                        <th>Type</th>
                        <th>Date devis</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (Devis devis : devisList) {
                        TypeDevis typeDevis = devis.getTypeDevis();
                    %>
                        <tr>
                            <td><a class="table-link" href="/details-devis/<%= devis.getId() %>">#<%= devis.getId() == null ? "-" : devis.getId() %></a></td>
                            <td><%= typeDevis == null || typeDevis.getType() == null ? "-" : typeDevis.getType() %></td>
                            <td><%= devis.getDateDevis() == null ? "-" : displayDate.format(devis.getDateDevis()) %></td>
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
