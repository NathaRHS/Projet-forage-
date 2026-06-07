<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.Client,com.example.app.entity.Demande" %>
<%
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    if (demandes == null) {
        demandes = Collections.emptyList();
    }
    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste demandes</title>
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
                radial-gradient(circle at bottom right, rgba(15,118,110,.16), transparent 32%),
                linear-gradient(180deg, #fbf7ef 0%, var(--bg) 100%);
            padding:28px 18px 42px;
        }
        .shell{max-width:1100px;margin:0 auto}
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
            max-width:720px;
            color:var(--muted);
            line-height:1.6;
        }
        .nav{
            display:flex;
            flex-wrap:wrap;
            gap:10px;
            margin-top:22px;
        }
        .nav a,.link-btn{
            text-decoration:none;
            color:var(--ink);
            background:var(--paper-strong);
            border:1px solid var(--line);
            border-radius:999px;
            padding:11px 16px;
            transition:.2s ease;
        }
        .nav a:hover,.link-btn:hover{
            transform:translateY(-1px);
            border-color:var(--accent);
            color:var(--accent);
        }
        .panel{padding:24px}
        .list{
            display:grid;
            gap:16px;
        }
        .item{
            display:grid;
            grid-template-columns:1fr auto;
            gap:18px;
            padding:20px;
            border-radius:22px;
            border:1px solid var(--line);
            background:linear-gradient(180deg, rgba(255,250,240,.96), rgba(255,255,255,.92));
        }
        .item h2{
            font-size:1.5rem;
            margin-bottom:10px;
        }
        .meta{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(170px,1fr));
            gap:12px;
        }
        .meta-block{
            padding:12px 14px;
            border-radius:16px;
            background:rgba(215,243,238,.45);
        }
        .meta-block span{
            display:block;
            font-size:12px;
            text-transform:uppercase;
            letter-spacing:.12em;
            color:var(--muted);
            margin-bottom:6px;
        }
        .meta-block strong{font-size:1rem}
        .actions{
            display:flex;
            align-items:center;
        }
        .link-btn{
            background:linear-gradient(135deg, var(--accent) 0%, #14532d 100%);
            color:#fff;
            border-color:transparent;
            align-self:start;
        }
        .empty{
            padding:22px;
            border-radius:22px;
            border:1px dashed var(--line);
            color:var(--muted);
            background:rgba(255,250,240,.9);
        }
        @media (max-width:760px){
            .item{grid-template-columns:1fr}
            .actions{justify-content:flex-start}
        }
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="shell">
    <section class="hero">
        <p class="eyebrow">Client</p>
        <h1>Liste des demandes</h1>
        <p class="subtitle">Sélectionne une demande pour consulter son détail, les devis liés et la progression de traitement.</p>
        <nav class="nav">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demandes">Demandes</a>
            <a href="/clients">Clients</a>
        </nav>
    </section>

    <section class="panel">
        <% if (demandes.isEmpty()) { %>
            <div class="empty">Aucune demande trouvée pour ce client.</div>
        <% } else { %>
            <div class="list">
                <% for (Demande demande : demandes) {
                    Client client = demande.getClient();
                    String clientNom = client != null && client.getNom() != null ? client.getNom() : "-";
                    String telephone = client != null && client.getTelephone() != null ? client.getTelephone() : "-";
                %>
                    <article class="item">
                        <div>
                            <h2>Demande #<%= demande.getId() == null ? "-" : demande.getId() %></h2>
                            <div class="meta">
                                <div class="meta-block">
                                    <span>Client</span>
                                    <strong><%= clientNom %></strong>
                                </div>
                                <div class="meta-block">
                                    <span>Téléphone</span>
                                    <strong><%= telephone %></strong>
                                </div>
                                <div class="meta-block">
                                    <span>Lieu</span>
                                    <strong><%= demande.getLieu() == null ? "-" : demande.getLieu() %></strong>
                                </div>
                                <div class="meta-block">
                                    <span>Distance</span>
                                    <strong><%= demande.getDistance() == null ? "-" : demande.getDistance() %></strong>
                                </div>
                                <div class="meta-block">
                                    <span>Date appel</span>
                                    <strong><%= demande.getDateAppel() == null ? "-" : displayDate.format(demande.getDateAppel()) %></strong>
                                </div>
                            </div>
                        </div>
                        <div class="actions">
                            <a class="link-btn" href="/detail-demande/<%= demande.getId() %>">Voir le détail</a>
                        </div>
                    </article>
                <% } %>
            </div>
        <% } %>
    </section>
</div>
</body>
</html>
