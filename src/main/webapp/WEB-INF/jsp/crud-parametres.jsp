<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.util.Collections,java.util.List,com.example.app.entity.Parametre,com.example.app.entity.Statut,com.example.app.entity.Couleur" %>
<%
    List<Parametre> parametres = (List<Parametre>) request.getAttribute("parametres");
    Parametre parametre = (Parametre) request.getAttribute("parametre");
    List<Statut> statuts = (List<Statut>) request.getAttribute("statuts");
    List<Couleur> niveaux = (List<Couleur>) request.getAttribute("niveaux");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    if (parametres == null) parametres = Collections.emptyList();
    if (statuts == null) statuts = Collections.emptyList();
    if (niveaux == null) niveaux = Collections.emptyList();
    if (parametre == null) {
        parametre = new Parametre();
        parametre.setStatutDebut(new Statut());
        parametre.setStatutFin(new Statut());
        parametre.setNiveau(new Couleur());
    }
    Long selectedDebutId = parametre.getStatutDebut() == null ? null : parametre.getStatutDebut().getId();
    Long selectedFinId = parametre.getStatutFin() == null ? null : parametre.getStatutFin().getId();
    Long selectedNiveauId = parametre.getNiveau() == null ? null : parametre.getNiveau().getId();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Parametres</title>
    <style>
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:1100px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}
        .form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit;box-sizing:border-box}
        table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd;vertical-align:middle}
        .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
        .badge{display:inline-block;padding:4px 12px;border-radius:999px;font-weight:600;font-size:.85em;color:#fff}
        .arrow{color:#667eea;font-weight:700}
        @media(max-width:700px){.form-row{grid-template-columns:1fr}}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Parametres d'alerte</h1>
        <p>Definition des seuils horaires entre deux statuts pour declencher un niveau d'alerte.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/couleurs">Niveaux</a>
            <a href="/statuts">Statuts</a>
            <a href="/demande-statuts">Demande Statuts</a>
        </div>
    </header>

    <div class="section">
        <h2><% if (isEdit) { %>Modifier un parametre<% } else { %>Nouveau parametre<% } %></h2>
        <form method="post" action="/parametres/save">
            <input type="hidden" name="id" value="<%= parametre.getId() == null ? "" : parametre.getId() %>">
            <div class="form-row">
                <div class="form-group">
                    <label>Statut debut</label>
                    <select name="statutDebut.id" required>
                        <option value="">-- Choisir --</option>
                        <% for (Statut s : statuts) { %>
                            <option value="<%= s.getId() %>" <%= s.getId().equals(selectedDebutId) ? "selected" : "" %>><%= s.getId() %> - <%= s.getNomStatut() %></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Statut fin</label>
                    <select name="statutFin.id" required>
                        <option value="">-- Choisir --</option>
                        <% for (Statut s : statuts) { %>
                            <option value="<%= s.getId() %>" <%= s.getId().equals(selectedFinId) ? "selected" : "" %>><%= s.getId() %> - <%= s.getNomStatut() %></option>
                        <% } %>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Intervalle 1 (heures)</label>
                    <input type="number" min="0" name="intervalle1" value="<%= parametre.getIntervalle1() == null ? "" : parametre.getIntervalle1() %>" required placeholder="Ex: 8">
                </div>
                <div class="form-group">
                    <label>Intervalle 2 (heures)</label>
                    <input type="number" min="0" name="intervalle2" value="<%= parametre.getIntervalle2() == null ? "" : parametre.getIntervalle2() %>" required placeholder="Ex: 10">
                </div>
            </div>
            <div class="form-group">
                <label>Niveau d'alerte</label>
                <select name="niveau.id" required>
                    <option value="">-- Choisir --</option>
                    <% for (Couleur n : niveaux) { %>
                        <option value="<%= n.getId() %>" <%= n.getId().equals(selectedNiveauId) ? "selected" : "" %>><%= n.getDesignation() %> (<%= n.getCouleur() %>)</option>
                    <% } %>
                </select>
            </div>
            <button type="submit" class="btn"><% if (isEdit) { %>Mettre a jour<% } else { %>Enregistrer<% } %></button>
            <a class="btn btn-secondary" href="/parametres">Reinitialiser</a>
        </form>
    </div>

    <div class="section">
        <h2>Liste des parametres</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Statut debut</th>
                    <th>Statut fin</th>
                    <th>Intervalle 1 (h)</th>
                    <th>Intervalle 2 (h)</th>
                    <th>Niveau</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <% if (parametres.isEmpty()) { %>
                <tr><td colspan="7">Aucun parametre enregistre.</td></tr>
            <% } else { for (Parametre item : parametres) {
                String bg = item.getNiveau() == null ? "#ccc"
                          : "Jaune".equals(item.getNiveau().getCouleur()) ? "#FFD700"
                          : "Rouge".equals(item.getNiveau().getCouleur()) ? "#FF4444"
                          : "Orange".equals(item.getNiveau().getCouleur()) ? "#FFA500"
                          : "Vert".equals(item.getNiveau().getCouleur()) ? "#4CAF50" : "#ccc";
            %>
                <tr>
                    <td><%= item.getId() == null ? "" : item.getId() %></td>
                    <td><%= item.getStatutDebut() == null ? "-" : item.getStatutDebut().getId() + " - " + item.getStatutDebut().getNomStatut() %></td>
                    <td><%= item.getStatutFin() == null ? "-" : item.getStatutFin().getId() + " - " + item.getStatutFin().getNomStatut() %></td>
                    <td><%= item.getIntervalle1() == null ? "-" : item.getIntervalle1() %>h</td>
                    <td><%= item.getIntervalle2() == null ? "-" : item.getIntervalle2() %>h</td>
                    <td>
                        <% if (item.getNiveau() != null) { %>
                            <span class="badge" style="background:<%= bg %>"><%= item.getNiveau().getDesignation() %> / <%= item.getNiveau().getCouleur() %></span>
                        <% } else { %> - <% } %>
                    </td>
                    <td>
                        <div class="action-buttons">
                            <a class="btn btn-edit" href="/parametres?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                            <form method="post" action="/parametres/<%= item.getId() == null ? "" : item.getId() %>/delete">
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
