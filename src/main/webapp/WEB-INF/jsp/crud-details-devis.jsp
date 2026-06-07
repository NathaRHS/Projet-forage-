<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
import="java.time.format.DateTimeFormatter,java.util.Collections,java.util.List,com.example.app.entity.Devis,com.example.app.entity.DetailDevis" %>
<%
    List<DetailDevis> detailsDevis = (List<DetailDevis>) request.getAttribute("detailsDevis");
    List<Devis> devisList = (List<Devis>) request.getAttribute("devisList");
    DetailDevis detailDevis = (DetailDevis) request.getAttribute("detailDevis");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    
    if (detailsDevis == null) {
        detailsDevis = Collections.emptyList();
    }
    if (devisList == null) {
        devisList = Collections.emptyList();
    }
    if (detailDevis == null) {
        detailDevis = new DetailDevis();
    }
    if (detailDevis.getDevis() == null) {
        detailDevis.setDevis(new Devis());
    }
    
    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    DateTimeFormatter inputDate = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
%>
<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CRUD Details Devis</title>
        <style>
            body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
            .container{max-width:1100px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
            .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
            .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
            .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}.form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
            .total-value{padding:10px 12px;border:1px dashed #c9d3ff;border-radius:5px;background:#f7f9ff;font-weight:600;color:#1f2937;min-height:20px}
            table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd}
            .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
            @media (max-width:700px){.form-row{grid-template-columns:1fr}}
        </style>
        <link rel="stylesheet" href="/assets/app.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>Details Devis</h1>
                <p>Lignes de detail des devis.</p>
                <div class="links">
                    <a href="/">Accueil</a>
                    <a href="/dashboard">Dashboard</a>
                    <a href="/devis">Devis</a>
                    <a href="/chiffre-affaire">Chiffre Affaire</a>
                </div>
            </header>

            <div class="section">
                <h2>
                    <% if (isEdit) { %>
                    Modifier un detail de devis
                    <% } else { %>
                    Nouveau detail de devis
                    <% } %>
                </h2>
                <form method="post" action="/details-devis/save">
                    <input type="hidden" name="id" value="<%= detailDevis.getId() == null ? "" : detailDevis.getId() %>">
                    <div class="form-group">
                        <label>Devis</label>
                        <select name="devis.id" required>
                            <option value="">Selectionner</option>
                            <% for (Devis devis : devisList) {
                                boolean selected = detailDevis.getDevis() != null
                                && devis.getId() != null
                                && devis.getId().equals(detailDevis.getDevis().getId());
                                String devisLabel = "";
                                if (devis != null) {
                                    StringBuilder label = new StringBuilder();
                                    if (devis.getId() != null) {
                                        label.append("#").append(devis.getId());
                                    }
                                    if (devis.getTypeDevis() != null && devis.getTypeDevis().getType() != null && !devis.getTypeDevis().getType().isEmpty()) {
                                        if (label.length() > 0) {
                                            label.append(" - ");
                                        }
                                        label.append(devis.getTypeDevis().getType());
                                    }
                                    devisLabel = label.toString();
                                }
                            %>
                            <option value="<%= devis.getId() == null ? "" : devis.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= devisLabel %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Description</label>
                        <input type="text" name="description" value="<%= detailDevis.getDescription() == null ? "" : detailDevis.getDescription() %>" required>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Quantite</label>
                            <input type="number" min="1" step="1" id="detailQuantite" name="quantite" value="<%= detailDevis.getQuantite() == null ? "" : detailDevis.getQuantite() %>" required>
                        </div>
                        <div class="form-group">
                            <label><%= isEdit ? "Prix remisé" : "Prix unitaire" %></label>
                            <input type="number" step="0.01" id="detailPrix" name="prix" value="<%= detailDevis.getPrix() == null ? "" : detailDevis.getPrix() %>" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Date detail</label>
                            <input type="datetime-local" name="dateDetailDevis" value="<%= detailDevis.getDateDetailDevis() == null ? "" : inputDate.format(detailDevis.getDateDetailDevis()) %>" required>
                        </div>
                        <div class="form-group">
                            <label>prixTotal</label>
                            <div class="total-value" id="prixTotal">-</div>
                        </div>
                    </div>
                    <button type="submit" class="btn">
                        <% if (isEdit) { %>
                        Mettre a jour
                        <% } else { %>
                        Enregistrer
                        <% } %>
                    </button>
                    <a class="btn btn-secondary" href="/details-devis">Reinitialiser</a>
                </form>
            </div>

            <div class="section">
                <h2>Liste des details de devis</h2>
                <table>
                    <thead><tr><th>ID</th><th>Devis</th><th>Description</th><th>Quantite</th><th>Prix remisé</th><th>Date</th><th>Actions</th></tr></thead>
                    <tbody>
                        <% if (detailsDevis.isEmpty()) { %>
                        <tr><td colspan="7">Aucun detail de devis enregistre.</td></tr>
                        <% } else {
                        for (DetailDevis item : detailsDevis) { %>
                        <%
                            String itemDevisLabel = "";
                            if (item.getDevis() != null) {
                                StringBuilder label = new StringBuilder();
                                if (item.getDevis().getId() != null) {
                                    label.append("#").append(item.getDevis().getId());
                                }
                                if (item.getDevis().getTypeDevis() != null
                                && item.getDevis().getTypeDevis().getType() != null
                                && !item.getDevis().getTypeDevis().getType().isEmpty()) {
                                    if (label.length() > 0) {
                                        label.append(" - ");
                                    }
                                    label.append(item.getDevis().getTypeDevis().getType());
                                }
                                itemDevisLabel = label.toString();
                            }
                        %>
                        <tr>
                            <td><%= item.getId() == null ? "" : item.getId() %></td>
                            <td><%= itemDevisLabel %></td>
                            <td><%= item.getDescription() == null ? "" : item.getDescription() %></td>
                            <td><%= item.getQuantite() == null ? "" : item.getQuantite() %></td>
                            <td><%= item.getPrix() == null ? "" : item.getPrix() %></td>
                            <td><%= item.getDateDetailDevis() == null ? "-" : displayDate.format(item.getDateDetailDevis()) %></td>
                            <td>
                                <div class="action-buttons">
                                    <a class="btn btn-edit" href="/details-devis?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                                    <form method="post" action="/details-devis/<%= item.getId() == null ? "" : item.getId() %>/delete">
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
        <script>
            const applyRemise = <%= isEdit ? "false" : "true" %>;
            const quantiteInput = document.getElementById('detailQuantite');
            const prixInput = document.getElementById('detailPrix');
            const prixTotalDisplay = document.getElementById('prixTotal');
            const amountFormatter = new Intl.NumberFormat('fr-FR', {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });

            function updatePrixTotal() {
                if (!quantiteInput.value.trim() || !prixInput.value.trim()) {
                    prixTotalDisplay.textContent = '-';
                    return;
                }

                const quantite = Number(quantiteInput.value);
                const prix = Number(prixInput.value);

                if (!Number.isFinite(quantite) || !Number.isFinite(prix)) {
                    prixTotalDisplay.textContent = '-';
                    return;
                }

                prixTotalDisplay.textContent = amountFormatter.format(calculatePrixTotal(quantite, prix));
            }

            function calculatePrixTotal(quantite, prix) {
                let total = quantite * prix;
                if (applyRemise && prix >= 1000000) {
                    total = total * 0.9;
                }
                return total;
            }

            quantiteInput.addEventListener('input', updatePrixTotal);
            prixInput.addEventListener('input', updatePrixTotal);
            updatePrixTotal();
        </script>
    </body>
</html>
