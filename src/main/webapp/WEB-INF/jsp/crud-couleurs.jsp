<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.util.Collections,java.util.List,com.example.app.entity.Couleur" %>
<%
    List<Couleur> couleurs = (List<Couleur>) request.getAttribute("couleurs");
    Couleur couleur = (Couleur) request.getAttribute("couleur");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    if (couleurs == null) couleurs = Collections.emptyList();
    if (couleur == null) couleur = new Couleur();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Niveaux</title>
    <style>
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:900px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}
        .form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit;box-sizing:border-box}
        table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd;vertical-align:middle}
        .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
        .badge{display:inline-block;padding:4px 12px;border-radius:999px;font-weight:600;font-size:.85em}
        @media(max-width:700px){.form-row{grid-template-columns:1fr}}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Niveaux d'alerte</h1>
        <p>Referentiel des niveaux d'alerte (Eleve / Critique) et leur couleur associee.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/parametres">Parametres</a>
            <a href="/demande-statuts">Demande Statuts</a>
        </div>
    </header>

    <div class="section">
        <h2><% if (isEdit) { %>Modifier un niveau<% } else { %>Nouveau niveau<% } %></h2>
        <form method="post" action="/couleurs/save">
            <input type="hidden" name="id" value="<%= couleur.getId() == null ? "" : couleur.getId() %>">
            <div class="form-row">
                <div class="form-group">
                    <label>Designation (ex: Eleve, Critique)</label>
                    <input type="text" name="designation" value="<%= couleur.getDesignation() == null ? "" : couleur.getDesignation() %>" required placeholder="Ex: Eleve">
                </div>
                <div class="form-group">
                    <label>Couleur</label>
                    <select name="couleur" required>
                        <option value="">-- Choisir --</option>
                        <option value="Jaune" <%= "Jaune".equals(couleur.getCouleur()) ? "selected" : "" %>>Jaune</option>
                        <option value="Orange" <%= "Orange".equals(couleur.getCouleur()) ? "selected" : "" %>>Orange</option>
                        <option value="Rouge" <%= "Rouge".equals(couleur.getCouleur()) ? "selected" : "" %>>Rouge</option>
                        <option value="Vert" <%= "Vert".equals(couleur.getCouleur()) ? "selected" : "" %>>Vert</option>
                    </select>
                </div>
            </div>
            <button type="submit" class="btn"><% if (isEdit) { %>Mettre a jour<% } else { %>Enregistrer<% } %></button>
            <a class="btn btn-secondary" href="/couleurs">Reinitialiser</a>
        </form>
    </div>

    <div class="section">
        <h2>Liste des niveaux</h2>
        <table>
            <thead><tr><th>ID</th><th>Designation</th><th>Couleur</th><th>Actions</th></tr></thead>
            <tbody>
            <% if (couleurs.isEmpty()) { %>
                <tr><td colspan="4">Aucun niveau enregistre.</td></tr>
            <% } else { for (Couleur item : couleurs) {
                String bg = "Jaune".equals(item.getCouleur()) ? "#FFD700"
                          : "Rouge".equals(item.getCouleur()) ? "#FF4444"
                          : "Orange".equals(item.getCouleur()) ? "#FFA500"
                          : "Vert".equals(item.getCouleur()) ? "#4CAF50" : "#ccc";
            %>
                <tr>
                    <td><%= item.getId() == null ? "" : item.getId() %></td>
                    <td><%= item.getDesignation() == null ? "" : item.getDesignation() %></td>
                    <td><span class="badge" style="background:<%= bg %>;color:#fff"><%= item.getCouleur() == null ? "" : item.getCouleur() %></span></td>
                    <td>
                        <div class="action-buttons">
                            <a class="btn btn-edit" href="/couleurs?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                            <form method="post" action="/couleurs/<%= item.getId() == null ? "" : item.getId() %>/delete">
                                <button class="btn btn-delete" type="submit">Supprimer</button>
                            </form>
                        </div>
                    </td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
