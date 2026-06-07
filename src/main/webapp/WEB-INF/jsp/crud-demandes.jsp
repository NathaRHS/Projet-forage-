<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
         import="java.time.format.DateTimeFormatter,java.util.ArrayList,java.util.Collections,java.util.List,java.util.Map,com.example.app.dto.DemandeDevisForm,com.example.app.dto.DetailDevisLineForm,com.example.app.entity.Client,com.example.app.entity.Demande,com.example.app.entity.DetailDevis,com.example.app.entity.TypeDevis,java.time.LocalDateTime" %>
<%
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    Demande demande = (Demande) request.getAttribute("demande");
    List<TypeDevis> typesDevis = (List<TypeDevis>) request.getAttribute("typesDevis");
    DemandeDevisForm devisCreationForm = (DemandeDevisForm) request.getAttribute("devisCreationForm");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));
    Map<Long, String> couleurCssParDemande = (Map<Long, String>) request.getAttribute("couleurCssParDemande");
    if (couleurCssParDemande == null) couleurCssParDemande = Collections.emptyMap();

    if (demandes == null) {
        demandes = Collections.emptyList();
    }
    if (typesDevis == null) {
        typesDevis = Collections.emptyList();
    }
    if (demande == null) {
        demande = new Demande();
    }
    if (demande.getClient() == null) {
        demande.setClient(new Client());
    }
    if (devisCreationForm == null) {
        devisCreationForm = new DemandeDevisForm();
    }
    if (devisCreationForm.getDetails() == null) {
        devisCreationForm.setDetails(new ArrayList<>());
    }
    if (devisCreationForm.getDetails().isEmpty()) {
        devisCreationForm.getDetails().add(new DetailDevisLineForm());
    }

    List<DetailDevisLineForm> detailLines = devisCreationForm.getDetails();
    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    DateTimeFormatter inputDate = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    String currentClientLabel = "";
    if (demande.getClient() != null) {
        String nom = demande.getClient().getNom() == null ? "" : demande.getClient().getNom();
        String telephone = demande.getClient().getTelephone() == null ? "" : demande.getClient().getTelephone();
        if (!nom.isEmpty() && !telephone.isEmpty()) {
            currentClientLabel = nom + " - " + telephone;
        } else if (!nom.isEmpty()) {
            currentClientLabel = nom;
        } else {
            currentClientLabel = telephone;
        }
    }
%>


<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CRUD Demandes</title>
    <style> 
        body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
        .container{max-width:1200px;margin:0 auto}
        header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
        h1,h2{color:#333;margin:0 0 10px}
        .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}
        .links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
        .btn-secondary{background:#e0e0e0;color:#333}
        .btn-delete{background:#f44336}
        .btn-edit{background:#4CAF50}
        .btn-add-line{background:#ff9800}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}
        .form-group{margin-bottom:15px;position:relative}
        .form-group label{display:block;margin-bottom:5px;font-weight:500}
        .form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
        .suggestions{display:none;position:absolute;left:0;right:0;top:100%;background:#fff;border:1px solid #ddd;border-radius:5px;box-shadow:0 4px 12px rgba(0,0,0,.12);margin-top:4px;max-height:220px;overflow:auto;z-index:20}
        .suggestions.show{display:block}
        .suggestion{padding:10px 12px;cursor:pointer;border-bottom:1px solid #eee}
        .suggestion:last-child{border-bottom:none}
        .suggestion:hover{background:#f5f5f5}
        .suggestion strong{display:block}
        .suggestion small{display:block;color:#666;margin-top:2px}
        table{width:100%;border-collapse:collapse;margin-top:20px}
        th{background:#667eea;color:#fff;padding:12px;text-align:left}
        td{padding:12px;border-bottom:1px solid #ddd}
        tr:hover{background:#f5f5f5}
        .action-buttons{display:flex;gap:10px;align-items:center}
        .action-buttons form{margin:0}
        .info-card{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;padding:16px;border:1px solid #dbe3ff;border-radius:8px;background:#f7f9ff;margin:12px 0 18px}
        .info-card strong{display:block;font-size:12px;text-transform:uppercase;color:#5a6480;letter-spacing:.05em;margin-bottom:4px}
        .info-card span{color:#1f2937}
        .lookup-status{min-height:20px;font-size:14px;color:#5a6480;margin-top:4px}
        .lookup-status.error{color:#c62828}
        .lookup-status.success{color:#2e7d32}
        .inline-actions{display:flex;gap:10px;align-items:center;flex-wrap:wrap;margin-top:10px}
        .details-table td{vertical-align:top}
        .details-table input{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
        .details-table .btn{padding:8px 12px}
        .detail-summary{display:flex;justify-content:flex-end;align-items:center;gap:10px;margin:12px 0 0;font-weight:700;color:#1f2937}
        .detail-summary strong{font-size:18px}
        @media (max-width:700px){.form-row{grid-template-columns:1fr}}
    </style>
    <link rel="stylesheet" href="/assets/app.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Demandes</h1>
        <p>Creation de demande et ajout de devis/detail sur le meme ecran.</p>
        <div class="links">
            <a href="/">Accueil</a>
            <a href="/dashboard">Dashboard</a>
            <a href="/clients">Clients</a>
            <a href="/demandes">Demandes</a>
            <a href="/types-devis">Types Devis</a>
            <a href="/devis">Devis</a>
            <a href="/statuts">Statuts</a>
            <a href="/chiffre-affaire">Chiffre Affaire</a>
        </div>
    </header>

    <div class="section">
        <h2>
            <% if (isEdit) { %>
                Modifier une demande
            <% } else { %>
                Nouvelle demande
            <% } %>
        </h2>
        <form method="post" action="/demandes/save" id="demandeForm">
            <input type="hidden" name="id" value="<%= demande.getId() == null ? "" : demande.getId() %>">
            <input type="hidden" name="client.id" id="clientId" value="<%= demande.getClient() != null && demande.getClient().getId() != null ? demande.getClient().getId() : "" %>">
            <div class="form-row">
                <div class="form-group">
                    <label>Client</label>
                    <input type="text"
                           id="clientSearch"
                           placeholder="Tapez le nom du client"
                           autocomplete="off"
                           value="<%= currentClientLabel %>"
                           required>
                    <div id="clientSuggestions" class="suggestions"></div>
                </div>
                <div class="form-group">
                    <label>Lieu</label>
                    <input type="text" name="lieu" value="<%= demande.getLieu() == null ? "" : demande.getLieu() %>" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Distance</label>
                    <input type="number" step="0.01" name="distance" value="<%= demande.getDistance() == null ? "" : demande.getDistance() %>" required>
                </div>
                <div class="form-group">
                    <label>Date appel</label>
                    <input type="datetime-local" name="dateAppel" value="<%= demande.getDateAppel() == null ? "" : inputDate.format(demande.getDateAppel()) %>" required>
                </div>
            </div>
            <button type="submit" class="btn">
                <% if (isEdit) { %>
                    Mettre a jour
                <% } else { %>
                    Enregistrer
                <% } %>
            </button>
            <a class="btn btn-secondary" href="/demandes">Reinitialiser</a>
        </form>
    </div>

    <div class="section">
        <h2>Creer un devis a partir d'une demande existante</h2>
        <p>Saisissez un idDemande. Si la demande existe, ses informations s'affichent puis vous pouvez ajouter plusieurs lignes de detail de devis.</p>
        <form method="post" action="/demandes/devis/save" id="devisDemandeForm">
            <div class="form-group">
                <label for="demandeIdLookup">Id demande</label>
                <input type="number" min="1" name="demandeId" id="demandeIdLookup" placeholder="Ex: 12" value="<%= devisCreationForm.getDemandeId() == null ? "" : devisCreationForm.getDemandeId() %>" required>
                <div id="demandeLookupStatus" class="lookup-status"></div>
            </div>

            <div id="demandeInfoCard" class="info-card" hidden>
                <div>
                    <strong>ID demande</strong>
                    <span id="demandeInfoId">-</span>
                </div>
                <div>
                    <strong>Client</strong>
                    <span id="demandeInfoClient">-</span>
                </div>
                <div>
                    <strong>Lieu</strong>
                    <span id="demandeInfoLieu">-</span>
                </div>
                <div>
                    <strong>Distance</strong>
                    <span id="demandeInfoDistance">-</span>
                </div>
                <div>
                    <strong>Date appel</strong>
                    <span id="demandeInfoDate">-</span>
                </div>
            </div>

            <div id="demandeBuilder" hidden>
                <div class="form-row">
                    <div class="form-group">
                        <label>Type devis</label>
                        <select name="typeDevisId" required>
                            <option value="">Selectionner</option>
                            <% for (TypeDevis typeDevis : typesDevis) {
                                boolean selected = devisCreationForm.getTypeDevisId() != null
                                        && typeDevis.getId() != null
                                        && typeDevis.getId().equals(devisCreationForm.getTypeDevisId());
                                String typeDevisLabel = typeDevis.getType() == null ? "" : typeDevis.getType();
                            %>
                                <option value="<%= typeDevis.getId() == null ? "" : typeDevis.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= typeDevisLabel %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Date devis</label>
                        <input type="datetime-local" name="dateDevis" value="<%= devisCreationForm.getDateDevis() == null ? "" : inputDate.format(devisCreationForm.getDateDevis()) %>" required>
                    </div>
                </div>

                <table class="details-table">
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Quantite</th>
                        <th>Prix unitaire</th>
                        <th>Date detail</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody id="detailRows">
                    <% for (int i = 0; i < detailLines.size(); i++) {
                        DetailDevisLineForm detail = detailLines.get(i);
                        if (detail == null) {
                            detail = new DetailDevisLineForm();
                        }
                    %>
                        <tr data-amount="<%= detail.getPrixTotal() == null ? "" : detail.getPrixTotal() %>">
                            <td>
                                <input type="text" name="details[<%= i %>].description" value="<%= detail.getDescription() == null ? "" : detail.getDescription() %>" data-field="description" required>
                            </td>
                            <td>
                                <input type="number" min="1" step="1" name="details[<%= i %>].quantite" value="<%= detail.getQuantite() == null ? "" : detail.getQuantite() %>" data-field="quantite" required>
                            </td>
                            <td>
                                <input type="number" step="0.01" name="details[<%= i %>].prix" value="<%= detail.getPrix() == null ? "" : detail.getPrix() %>" data-field="prix" required>
                            </td>
                            <td>
                                <input type="datetime-local" name="details[<%= i %>].dateDetailDevis" value="<%= detail.getDateDetailDevis() == null ? "" : inputDate.format(detail.getDateDetailDevis()) %>" data-field="dateDetailDevis" required>
                            </td>
                            <td>
                                <button type="button" class="btn btn-delete remove-detail-line">Retirer</button>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <div class="detail-summary">
                    <span>Prix total =</span>
                    <strong id="prixTotal">0,00</strong>
                </div>

                <div class="inline-actions">
                    <button type="button" class="btn btn-add-line" id="addDetailLine">Ajouter une ligne</button>
                    <button type="submit" class="btn">Enregistrer devis et details</button>
                    <a class="btn btn-secondary" href="/demandes">Reinitialiser</a>
                </div>
            </div>
        </form>
    </div>

    <div class="section">
        <h2>Liste des demandes</h2>
        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Client</th>
                <th>Lieu</th>
                <th>Distance</th>
                <th>Date appel</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (demandes.isEmpty()) { %>
                <tr>
                    <td colspan="6">Aucune demande enregistree.</td>
                </tr>
            <% } else {
                for (Demande demandeItem : demandes) { %>
                    <%
                        String demandeItemClientLabel = "";
                        if (demandeItem.getClient() != null) {
                            String nom = demandeItem.getClient().getNom() == null ? "" : demandeItem.getClient().getNom();
                            String telephone = demandeItem.getClient().getTelephone() == null ? "" : demandeItem.getClient().getTelephone();
                            if (!nom.isEmpty() && !telephone.isEmpty()) {
                                demandeItemClientLabel = nom + " - " + telephone;
                            } else if (!nom.isEmpty()) {
                                demandeItemClientLabel = nom;
                            } else {
                                demandeItemClientLabel = telephone;
                            }
                        }
                    %>
                    <%
                        String rowCouleur = demandeItem.getId() == null ? null : couleurCssParDemande.get(demandeItem.getId());
                        String rowStyle = rowCouleur != null ? "border-left: 5px solid " + rowCouleur + ";" : "";
                    %>
                    <tr style="<%= rowStyle %>">
                        <td><%= demandeItem.getId() == null ? "" : demandeItem.getId() %></td>
                        <td><%= demandeItemClientLabel %></td>
                        <td><%= demandeItem.getLieu() == null ? "" : demandeItem.getLieu() %></td>
                        <td><%= demandeItem.getDistance() == null ? "" : demandeItem.getDistance() %></td>
                        <td><%= demandeItem.getDateAppel() == null ? "-" : displayDate.format(demandeItem.getDateAppel()) %></td>
                        <td>
                            <div class="action-buttons">
                                <a class="btn btn-edit" href="/demandes?editId=<%= demandeItem.getId() == null ? "" : demandeItem.getId() %>">Modifier</a>
                                <form method="post" action="/demandes/<%= demandeItem.getId() == null ? "" : demandeItem.getId() %>/delete">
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
    
    const clientSearchInput = document.getElementById('clientSearch');
    const clientIdInput = document.getElementById('clientId');
    const suggestionsBox = document.getElementById('clientSuggestions');
    const demandeForm = document.getElementById('demandeForm');
    const demandeIdLookupInput = document.getElementById('demandeIdLookup');
    const demandeLookupStatus = document.getElementById('demandeLookupStatus');
    const demandeInfoCard = document.getElementById('demandeInfoCard');
    const demandeBuilder = document.getElementById('demandeBuilder');
    const devisDemandeForm = document.getElementById('devisDemandeForm');
    const detailRows = document.getElementById('detailRows');
    const addDetailLineButton = document.getElementById('addDetailLine');
  
    const amountFormatter = new Intl.NumberFormat('fr-FR', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
});
let searchTimer = null;
let demandeLookupTimer = null;
let demandeLookupVersion = 0;

setDemandeBuilderVisible(false);

clientSearchInput.addEventListener('input', () => {
    clientIdInput.value = '';
    clearTimeout(searchTimer);
    const term = clientSearchInput.value.trim();
    if (term.length < 2) {
        hideSuggestions();
        return;
    }

    searchTimer = setTimeout(async () => {
        const response = await fetch('/clients/search?term=' + encodeURIComponent(term));
        if (!response.ok) {
            hideSuggestions();
            return;
        }
        const clients = await response.json();
        renderSuggestions(clients);
    }, 250);
});

clientSearchInput.addEventListener('blur', () => {
    setTimeout(hideSuggestions, 150);
});

demandeForm.addEventListener('submit', event => {
    if (!clientIdInput.value) {
        event.preventDefault();
        hideSuggestions();
        alert('Selectionnez un client dans les suggestions.');
    }
});

demandeIdLookupInput.addEventListener('input', () => {
    clearTimeout(demandeLookupTimer);
    const value = demandeIdLookupInput.value.trim();
    if (!value) {
        resetDemandeLookup();
        return;
    }

    demandeLookupStatus.textContent = 'Recherche de la demande...';
    demandeLookupStatus.className = 'lookup-status';

    demandeLookupTimer = setTimeout(() => {
        lookupDemande(value);
    }, 250);
});

addDetailLineButton.addEventListener('click', () => {
    detailRows.insertAdjacentHTML('beforeend', buildDetailRow(detailRows.querySelectorAll('tr').length));
    updateDetailRowTotal(detailRows.lastElementChild);
});

detailRows.addEventListener('input', event => {
    if (!event.target.matches('[data-field="quantite"], [data-field="prix"]')) {
        return;
    }

    updateDetailRowTotal(event.target.closest('tr'));
});

detailRows.addEventListener('click', event => {
    if (!event.target.classList.contains('remove-detail-line')) {
        return;
    }

    const rows = detailRows.querySelectorAll('tr');
    if (rows.length === 1) {
        rows[0].querySelectorAll('input').forEach(input => {
            input.value = '';
        });
        updateDetailRowTotal(rows[0]);
        return;
    }

    event.target.closest('tr').remove();
    reindexDetailRows();
    updateAllDetailTotals();
});

devisDemandeForm.addEventListener('submit', event => {
    if (demandeBuilder.hidden) {
        event.preventDefault();
        alert('Entrez un idDemande valide avant de creer le devis.');
        return;
    }

    const rows = Array.from(detailRows.querySelectorAll('tr'));
    const completedRows = rows.filter(isCompleteDetailRow);
    const partialRows = rows.filter(row => {
        const values = getRowValues(row);
        return values.some(Boolean) && !values.every(Boolean);
    });

    if (!completedRows.length) {
        event.preventDefault();
        alert('Ajoutez au moins une ligne complete de detail devis.');
        return;
    }

    if (partialRows.length) {
        event.preventDefault();
        alert('Completez ou retirez les lignes de detail incompletes.');
    }
});

function renderSuggestions(clients) {
    if (!clients.length) {
        suggestionsBox.innerHTML = '<div class="suggestion"><strong>Aucun client</strong><small>Aucune correspondance trouvee.</small></div>';
        suggestionsBox.classList.add('show');
        return;
    }

    suggestionsBox.innerHTML = clients.map(client =>
        '<div class="suggestion" data-id="' + client.id + '" data-label="' + escapeHtml(client.nom) + ' - ' + escapeHtml(client.telephone || '') + '">' +
            '<strong>' + escapeHtml(client.nom) + '</strong>' +
            '<small>' + escapeHtml(client.telephone || '') + (client.email ? ' | ' + escapeHtml(client.email) : '') + '</small>' +
        '</div>'
    ).join('');

    suggestionsBox.querySelectorAll('.suggestion[data-id]').forEach(row => {
        row.addEventListener('click', () => {
            clientIdInput.value = row.dataset.id;
            clientSearchInput.value = row.dataset.label;
            hideSuggestions();
        });
    });

    
    suggestionsBox.classList.add('show');
}

function hideSuggestions() {
    suggestionsBox.classList.remove('show');
    suggestionsBox.innerHTML = '';
}

async function lookupDemande(demandeId) {
    const currentVersion = ++demandeLookupVersion;
    try {
        const response = await fetch('/demandes/' + encodeURIComponent(demandeId) + '/summary');
        if (currentVersion !== demandeLookupVersion) {
            return;
        }

        if (!response.ok) {
            showDemandeError('Aucune demande trouvee pour cet identifiant.');
            return;
        }

        const demande = await response.json();
        renderDemandeInfo(demande);
    } catch (error) {
        if (currentVersion !== demandeLookupVersion) {
            return;
        }
        showDemandeError('Impossible de charger la demande pour le moment.');
    }
}

function renderDemandeInfo(demande) {
    document.getElementById('demandeInfoId').textContent = '#' + demande.id;
    document.getElementById('demandeInfoClient').textContent = [demande.clientNom, demande.clientTelephone].filter(Boolean).join(' - ');
    document.getElementById('demandeInfoLieu').textContent = demande.lieu ?? '-';
    document.getElementById('demandeInfoDistance').textContent = demande.distance ?? '-';
    document.getElementById('demandeInfoDate').textContent = formatDateTime(demande.dateAppel);

    demandeLookupStatus.textContent = 'Demande chargee.';
    demandeLookupStatus.className = 'lookup-status success';
    demandeInfoCard.hidden = false;
    setDemandeBuilderVisible(true);
}

function showDemandeError(message) {
    demandeLookupStatus.textContent = message;
    demandeLookupStatus.className = 'lookup-status error';
    demandeInfoCard.hidden = true;
    setDemandeBuilderVisible(false);
}

function resetDemandeLookup() {
    demandeLookupVersion++;
    demandeLookupStatus.textContent = '';
    demandeLookupStatus.className = 'lookup-status';
    demandeInfoCard.hidden = true;
    setDemandeBuilderVisible(false);
}

function buildDetailRow(index) {
    return '<tr data-amount="">' +
        '<td><input type="text" name="details[' + index + '].description" data-field="description" required></td>' +
        '<td><input type="number" min="1" step="1" name="details[' + index + '].quantite" data-field="quantite" required></td>' +
        '<td><input type="number" step="0.01" name="details[' + index + '].prix" data-field="prix" required></td>' +
        '<td><input type="datetime-local" name="details[' + index + '].dateDetailDevis" data-field="dateDetailDevis" required></td>' +
        '<td><button type="button" class="btn btn-delete remove-detail-line">Retirer</button></td>' +
    '</tr>';
}

function reindexDetailRows() {
    detailRows.querySelectorAll('tr').forEach((row, index) => {
        row.querySelectorAll('[data-field]').forEach(input => {
            input.name = 'details[' + index + '].' + input.dataset.field;
        });
    });
}

function isCompleteDetailRow(row) {
    return getRowValues(row).every(Boolean);
}

function getRowValues(row) {
    return Array.from(row.querySelectorAll('[data-field]')).map(input => input.value.trim());
}

function formatDateTime(value) {
    if (!value) {
        return '-';
    }

    const date = new Date(value);
    if (Number.isNaN(date.getTime())) {
        return value;
    }

    return new Intl.DateTimeFormat('fr-FR', {
        day: '2-digit',
        month: '2-digit',
        year: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
    }).format(date);
}

function updateDetailRowTotal(row) {
    if (!row) {
        return;
    }

    const quantiteInput = row.querySelector('[data-field="quantite"]');
    const prixInput = row.querySelector('[data-field="prix"]');
    if (!quantiteInput || !prixInput) {
        return;
    }

    if (!quantiteInput.value.trim() || !prixInput.value.trim()) {
        row.dataset.amount = '';
        updatePrixTotalGlobal();
        return;
    }

    const quantite = Number(quantiteInput.value);
    
    const prix = Number(prixInput.value);

    if (!Number.isFinite(quantite) || !Number.isFinite(prix)) {
        row.dataset.amount = '';
        updatePrixTotalGlobal();
        return;
    }

    const rowTotal = calculatePrixTotal(quantite, prix);
    row.dataset.amount = String(rowTotal);
    updatePrixTotalGlobal();
}

function updateAllDetailTotals() {
    detailRows.querySelectorAll('tr').forEach(updateDetailRowTotal);
    updatePrixTotalGlobal();
}

function calculatePrixTotal(quantite, prix) {
    let total = quantite * prix;
    if (prix >= 1000000) {
        total = total * 0.9;
    }
    return total;
}

function updatePrixTotalGlobal() {
    const totalElement = document.getElementById('prixTotal');
    if (!totalElement) {
        return;
    }

    const total = Array.from(detailRows.querySelectorAll('tr'))
        .map(row => Number(row.dataset.amount))
        .filter(Number.isFinite)
        .reduce((sum, value) => sum + value, 0);

    totalElement.textContent = amountFormatter.format(total);
}

function setDemandeBuilderVisible(visible) {
    demandeBuilder.hidden = !visible;
    demandeBuilder.querySelectorAll('input, select, button').forEach(field => {
        field.disabled = !visible;
    });
}

function escapeHtml(value) {
    return String(value ?? '')
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#39;');
}

updateAllDetailTotals();
</script>
</body>
</html>
