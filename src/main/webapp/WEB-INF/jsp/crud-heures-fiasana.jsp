<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.HeureFiasana" %>
<%
    List<HeureFiasana> heuresFiasana = (List<HeureFiasana>) request.getAttribute("heuresFiasana");
    HeureFiasana heureFiasana = (HeureFiasana) request.getAttribute("heureFiasana");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    if (heuresFiasana == null) {
        heuresFiasana = Collections.emptyList();
    }
    if (heureFiasana == null) {
        heureFiasana = new HeureFiasana();
    }
    DateTimeFormatter displayTime = DateTimeFormatter.ofPattern("HH:mm");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Heures Fiasana</title>
    <style>
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:1100px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}.form-group input{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
        table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd}
        .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
        @media (max-width:700px){.form-row{grid-template-columns:1fr}}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Heures Fiasana</h1>
        <p>Saisie des heures d'entree et de sortie.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/clients">Clients</a>
            <a href="/demandes">Demandes</a>
            <a href="/heures-fiasana">Heures Fiasana</a>
        </div>
    </header>
    <div class="section">
        <h2>
            <% if (isEdit) { %>
                Modifier une heure
            <% } else { %>
                Nouvelle heure
            <% } %>
        </h2>
        <form method="post" action="/heures-fiasana/save">
            <input type="hidden" name="id" value="<%= heureFiasana.getId() == null ? "" : heureFiasana.getId() %>">
            <div class="form-row">
                <div class="form-group">
                    <label>Heure Fidirana</label>
                    <input type="time" name="heureFidirana" value="<%= heureFiasana.getHeureFidirana() == null ? "" : displayTime.format(heureFiasana.getHeureFidirana()) %>" required>
                </div>
                <div class="form-group">
                    <label>Heure Fivoahana</label>
                    <input type="time" name="heureFivoahana" value="<%= heureFiasana.getHeureFivoahana() == null ? "" : displayTime.format(heureFiasana.getHeureFivoahana()) %>" required>
                </div>
            </div>
            <button type="submit" class="btn">
                <% if (isEdit) { %>
                    Mettre a jour
                <% } else { %>
                    Enregistrer
                <% } %>
            </button>
            <a class="btn btn-secondary" href="/heures-fiasana">Reinitialiser</a>
        </form>
    </div>
    <div class="section">
        <h2>Liste des heures</h2>
        <table>
            <thead><tr><th>ID</th><th>Heure Fidirana</th><th>Heure Fivoahana</th><th>Actions</th></tr></thead>
            <tbody>
            <% if (heuresFiasana.isEmpty()) { %>
                <tr><td colspan="4">Aucune heure enregistree.</td></tr>
            <% } else {
                for (HeureFiasana item : heuresFiasana) { %>
                    <tr>
                        <td><%= item.getId() == null ? "" : item.getId() %></td>
                        <td><%= item.getHeureFidirana() == null ? "-" : item.getHeureFidirana() %></td>
                        <td><%= item.getHeureFivoahana() == null ? "-" : item.getHeureFivoahana() %></td>
                        <td>
                            <div class="action-buttons">
                                <a class="btn btn-edit" href="/heures-fiasana?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                                <form method="post" action="/heures-fiasana/<%= item.getId() == null ? "" : item.getId() %>/delete">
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
