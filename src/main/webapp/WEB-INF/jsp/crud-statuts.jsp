<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.util.Collections,java.util.List,com.example.app.constants.StatutIds,com.example.app.entity.Statut" %>
<%
    List<Statut> statuts = (List<Statut>) request.getAttribute("statuts");
    Statut statut = (Statut) request.getAttribute("statut");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    if (statuts == null) {
        statuts = Collections.emptyList();
    }
    if (statut == null) {
        statut = new Statut();
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Statuts</title>
    <style>
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:1000px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
        .form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}.form-group input{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
        table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd}
        .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Statuts</h1>
        <p>Referentiel des statuts sans JavaScript. Les ids de base sont fixes dans <code>StatutIds</code>.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demande-statuts">Demande Statuts</a>
            <a href="/suivis-client">Suivis Client</a>
            <a href="/chiffre-affaire">Chiffre Affaire</a>
        </div>
    </header>
    <div class="section">
        <h2>
            <% if (isEdit) { %>
                Modifier un statut
            <% } else { %>
                Nouveau statut
            <% } %>
        </h2>
        <form method="post" action="/statuts/save">
            <input type="hidden" name="id" value="<%= statut.getId() == null ? "" : statut.getId() %>">
            <div class="form-group">
                <label>Nom statut</label>
                <input type="text" name="nomStatut" value="<%= statut.getNomStatut() == null ? "" : statut.getNomStatut() %>" required>
                <label>Observation</label>
                <input type="text" name="observation" value="<%= statut.getObservation() == null ? "" : statut.getObservation() %>" required>
            </div>
            <button type="submit" class="btn">
                <% if (isEdit) { %>
                    Mettre a jour
                <% } else { %>
                    Enregistrer
                <% } %>
            </button>
            <a class="btn btn-secondary" href="/statuts">Reinitialiser</a>
        </form>
    </div>
    <div class="section">
        <h2>Liste des statuts</h2>
        <table>
            <thead><tr><th>ID</th><th>Nom statut</th><th>Actions</th><th>observation</th></tr></thead>
            <tbody>
            <% if (statuts.isEmpty()) { %>
                <tr><td colspan="3">Aucun statut enregistre.</td></tr>
            <% } else {
                for (Statut item : statuts) { %>
                    <% boolean fixed = StatutIds.isFixed(item.getId()); %>
                    <tr>
                        <td><%= item.getId() == null ? "" : item.getId() %></td>
                        <td><%= item.getNomStatut() == null ? "" : item.getNomStatut() %></td>
                        <td><%= item.getObservation() == null ? "" : item.getObservation() %></td>
                        
                        <td>
                            <div class="action-buttons">
                                <a class="btn btn-edit" href="/statuts?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                                <% if (!fixed) { %>
                                    <form method="post" action="/statuts/<%= item.getId() == null ? "" : item.getId() %>/delete">
                                        <button class="btn btn-delete" type="submit">Supprimer</button>
                                    </form>
                                <% } else { %>
                                    <span>Statut fixe</span>
                                <% } %>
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
