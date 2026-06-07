<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.util.Collections,java.util.List,com.example.app.entity.TypeDevis" %>
<%
    List<TypeDevis> typesDevis = (List<TypeDevis>) request.getAttribute("typesDevis");
    TypeDevis typeDevis = (TypeDevis) request.getAttribute("typeDevis");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    if (typesDevis == null) {
        typesDevis = Collections.emptyList();
    }
    if (typeDevis == null) {
        typeDevis = new TypeDevis();
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Types Devis</title>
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
        <h1>Types Devis</h1>
        <p>Referentiel des types de devis sans JavaScript.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/demandes">Demandes</a>
            <a href="/devis">Devis</a>
            <a href="/chiffre-affaire">Chiffre Affaire</a>
        </div>
    </header>
    <div class="section">
        <h2>
            <% if (isEdit) { %>
                Modifier un type de devis
            <% } else { %>
                Nouveau type de devis
            <% } %>
        </h2>
        <form method="post" action="/types-devis/save">
            <input type="hidden" name="id" value="<%= typeDevis.getId() == null ? "" : typeDevis.getId() %>">
            <div class="form-group">
                <label>Type</label>
                <input type="text" name="type" value="<%= typeDevis.getType() == null ? "" : typeDevis.getType() %>" required>
            </div>
            <button type="submit" class="btn">
                <% if (isEdit) { %>
                    Mettre a jour
                <% } else { %>
                    Enregistrer
                <% } %>
            </button>
            <a class="btn btn-secondary" href="/types-devis">Reinitialiser</a>
        </form>
    </div>
    <div class="section">
        <h2>Liste des types de devis</h2>
        <table>
            <thead><tr><th>ID</th><th>Type</th><th>Actions</th></tr></thead>
            <tbody>
            <% if (typesDevis.isEmpty()) { %>
                <tr><td colspan="3">Aucun type de devis enregistre.</td></tr>
            <% } else {
                for (TypeDevis item : typesDevis) { %>
                    <tr>
                        <td><%= item.getId() == null ? "" : item.getId() %></td>
                        <td><%= item.getType() == null ? "" : item.getType() %></td>
                        <td>
                            <div class="action-buttons">
                                <a class="btn btn-edit" href="/types-devis?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                                <form method="post" action="/types-devis/<%= item.getId() == null ? "" : item.getId() %>/delete">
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
