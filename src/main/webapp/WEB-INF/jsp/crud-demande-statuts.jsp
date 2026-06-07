<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"
import="java.time.format.DateTimeFormatter,java.text.DecimalFormat,java.util.Collections,java.util.List,java.util.Map,com.example.app.entity.Demande,com.example.app.entity.DemandeStatut,com.example.app.entity.Statut,java.time.LocalDateTime" %>
<%
    List<DemandeStatut> demandeStatuts = (List<DemandeStatut>) request.getAttribute("demandeStatuts");
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    List<Statut> statuts = (List<Statut>) request.getAttribute("statuts");
    DemandeStatut demandeStatut = (DemandeStatut) request.getAttribute("demandeStatut");
    Map<Long, Integer> heuresArrondiesParDemandeStatut = (Map<Long, Integer>) request.getAttribute("heuresArrondiesParDemandeStatut");
    Map<Long, String> couleursCssParDemandeStatut = (Map<Long, String>) request.getAttribute("couleursCssParDemandeStatut");
    Map<Long, String> nomsCouleurParDemandeStatut = (Map<Long, String>) request.getAttribute("nomsCouleurParDemandeStatut");
    Map<Long, String> couleursCssTsotraParDemandeStatut = (Map<Long, String>) request.getAttribute("couleursCssTsotraParDemandeStatut");
    Map<Long, String> nomsCouleurTsotraParDemandeStatut = (Map<Long, String>) request.getAttribute("nomsCouleurTsotraParDemandeStatut");
    boolean isEdit = Boolean.TRUE.equals(request.getAttribute("isEdit"));

    LocalDateTime lastDate = (LocalDateTime) request.getAttribute("lastDate");

    if (demandeStatuts == null) {
        demandeStatuts = Collections.emptyList();
    }
    if (demandes == null) {
        demandes = Collections.emptyList();
    }
    if (statuts == null) {
        statuts = Collections.emptyList();
    }
    if (heuresArrondiesParDemandeStatut == null) {
        heuresArrondiesParDemandeStatut = Collections.emptyMap();
    }
    if (couleursCssParDemandeStatut == null) couleursCssParDemandeStatut = Collections.emptyMap();
    if (nomsCouleurParDemandeStatut == null) nomsCouleurParDemandeStatut = Collections.emptyMap();
    if (couleursCssTsotraParDemandeStatut == null) couleursCssTsotraParDemandeStatut = Collections.emptyMap();
    if (nomsCouleurTsotraParDemandeStatut == null) nomsCouleurTsotraParDemandeStatut = Collections.emptyMap();
    if (demandeStatut == null) {
        demandeStatut = new DemandeStatut();
    }
    if (demandeStatut.getDemande() == null) {
        demandeStatut.setDemande(new Demande());
    }
    if (demandeStatut.getStatut() == null) {
        demandeStatut.setStatut(new Statut());
    }

    Long selectedDemandeId = demandeStatut.getDemande() == null ? null : demandeStatut.getDemande().getId();

    DateTimeFormatter displayDate = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    DateTimeFormatter inputDate = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
    DecimalFormat decimalFormat = new DecimalFormat("0.00");
%>
<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CRUD Demande Statuts</title>
        <style>
            body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;padding:20px;margin:0}
            .container{max-width:1200px;margin:0 auto}header,.section{background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.1);margin-bottom:20px}
            .links{display:flex;gap:10px;flex-wrap:wrap;margin-top:15px}.links a,.btn{display:inline-block;padding:10px 18px;background:#667eea;color:#fff;border:none;border-radius:5px;text-decoration:none;cursor:pointer;font:inherit}
            .btn-secondary{background:#e0e0e0;color:#333}.btn-delete{background:#f44336}.btn-edit{background:#4CAF50}
            .form-row{display:grid;grid-template-columns:1fr 1fr;gap:15px}.form-group{margin-bottom:15px}.form-group label{display:block;margin-bottom:5px}.form-group input,.form-group select{width:100%;padding:10px;border:1px solid #ddd;border-radius:5px;font:inherit}
            table{width:100%;border-collapse:collapse;margin-top:20px}th{background:#667eea;color:#fff;padding:12px;text-align:left}td{padding:12px;border-bottom:1px solid #ddd;vertical-align:middle}
            .action-buttons{display:flex;gap:10px;align-items:center}.action-buttons form{margin:0}
            .couleur-badge{display:inline-flex;align-items:center;gap:8px;padding:6px 10px;border-radius:999px;background:#f4f4f4}
            .couleur-pastille{display:inline-block;width:16px;height:16px;border-radius:999px;border:1px solid rgba(0,0,0,.15)}
            .arrondi-badge{display:inline-block;padding:6px 10px;border-radius:999px;font-weight:600;color:#fff}
            @media (max-width:700px){.form-row{grid-template-columns:1fr}}
        </style>
        <link rel="stylesheet" href="/assets/app.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>Demande Statuts</h1>
                <p>Association des statuts aux demandes.</p>
                <div class="links">
                    <a href="/">Accueil</a>
                    <a href="/dashboard">Dashboard</a>
                    <a href="/statuts">Statuts</a>
                    <a href="/suivis-client">Suivis Client</a>
                    <a href="/chiffre-affaire">Chiffre Affaire</a>
                </div>
            </header>

            <div class="section">
                <h2>
                    <% if (isEdit) { %>
                    Modifier un statut de demande
                    <% } else { %>
                    Nouveau statut de demande
                    <% } %>
                </h2>
                <% if (isEdit) { %>
                <p>Si vous changez seulement la date ou l'observation, la ligne sera mise a jour. Si vous changez le statut, une nouvelle ligne sera creee.</p>
                <% } %>
                <form method="post" action="/demande-statuts/save">
                    <input type="hidden" name="id" value="<%= demandeStatut.getId() == null ? "" : demandeStatut.getId() %>">
                    <div class="form-row">
                        <div class="form-group">
                            <label>Demande</label>
                            <% if (isEdit) { %>
                            <select name="demande.id" required disabled>
                                <% } else { %>
                            <select name="demande.id" required>
                                <% } %>
                                <option value="">Selectionner</option>
                                <% for (Demande demande : demandes) {
                                    boolean selected = demandeStatut.getDemande() != null
                                            && demande.getId() != null
                                            && demande.getId().equals(demandeStatut.getDemande().getId());
                                    String demandeLabel = "";
                                    if (demande != null) {
                                        StringBuilder label = new StringBuilder();
                                        if (demande.getId() != null) {
                                            label.append("#").append(demande.getId());
                                        }
                                        String lieu = demande.getLieu() == null ? "" : demande.getLieu();
                                        if (!lieu.isEmpty()) {
                                            if (label.length() > 0) {
                                                label.append(" - ");
                                            }
                                            label.append(lieu);
                                        }
                                        demandeLabel = label.toString();
                                    }
                                %>
                                <option value="<%= demande.getId() == null ? "" : demande.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= demandeLabel %></option>
                                <% } %>
                            </select>
                            <% if (isEdit) { %>
                            <input type="hidden" name="demande.id" value="<%= selectedDemandeId == null ? "" : selectedDemandeId %>">
                            <% } %>
                        </div>
                        <div class="form-group">
                            <label>Statut</label>
                            <select name="statut.id" required>
                                <option value="">Selectionner</option>
                                    <% for (Statut statut : statuts) {
                                        boolean selected = demandeStatut.getStatut() != null
                                        && statut.getId() != null
                                        && statut.getId().equals(demandeStatut.getStatut().getId());
                                        String statutLabel = statut.getNomStatut() == null ? "" : statut.getNomStatut();
                                    %>
                                    <option value="<%= statut.getId() == null ? "" : statut.getId() %>" <% if (selected) { %>selected="selected"<% } %>><%= statutLabel %></option>
                                    <% } %>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Date statut</label>
                            <input type="datetime-local" name="dateStatut" value="<%= demandeStatut.getDateStatut() == null ? "" : inputDate.format(demandeStatut.getDateStatut()) %>" required>
                            <label>Observation</label>
                            <input type="text" name="observation" value="<%= demandeStatut.getObservation() == null ? "" : demandeStatut.getObservation() %>" required>
                        </div>
                        <button type="submit" class="btn">
                            <% if (isEdit) { %>
                            Mettre a jour
                            <% } else { %>
                            Enregistrer
                            <% } %>
                        </button>
                        <a class="btn btn-secondary" href="/demande-statuts">Reinitialiser</a>
                    </form>
                </div>

                <div class="section">
                    <h2>Liste des statuts de demande</h2>
                    <table>
                        <thead>
                            <tr><th>ID</th><th>Demande</th><th>Statut</th><th>Date</th><th>Observation</th><th>Duree tsotra</th><th>Duree complexe reelle</th><th>Duree complexe arrondie</th><th>Couleur</th><th>How Many Weekends</th><th>Actions</th></tr>
                        </thead>
                        <tbody>
                            <% if (demandeStatuts.isEmpty()) { %>
                            <tr><td colspan="11">Aucun statut de demande enregistre.</td></tr>
                            <% } else {
                            for (DemandeStatut item : demandeStatuts) { %>
                            <%
                                String itemDemandeLabel = "";
                                if (item.getDemande() != null) {
                                    StringBuilder label = new StringBuilder();
                                    if (item.getDemande().getId() != null) {
                                        label.append("#").append(item.getDemande().getId());
                                    }
                                    String lieu = item.getDemande().getLieu() == null ? "" : item.getDemande().getLieu();
                                    if (!lieu.isEmpty()) {
                                        if (label.length() > 0) {
                                            label.append(" - ");
                                        }
                                        label.append(lieu);
                                    }
                                    itemDemandeLabel = label.toString();
                                }
                                String itemStatutLabel = item.getStatut() == null || item.getStatut().getNomStatut() == null
                                ? ""
                                : item.getStatut().getNomStatut();

                                String itemDureeTsotra;
                                String itemCouleurCssTsotra = "";
                                String itemNomCouleurTsotra = "-";
                                if (item.getDureeTsotra() == null) {
                                    itemDureeTsotra = "-";
                                } else {
                                    double dureeTsotra = item.getDureeTsotra();
                                    int heures = (int) dureeTsotra;
                                    int minutes = (int) Math.round((dureeTsotra - heures) * 60);
                                    int arrondiHeures;
                                    if (minutes < 30) {
                                        arrondiHeures = heures;
                                    } else {
                                        arrondiHeures = heures + 1;
                                    }
                                    itemDureeTsotra = arrondiHeures + "h (" + (arrondiHeures * 60) + "min)";
                                    if (item.getId() != null) {
                                        String cssTsotra = couleursCssTsotraParDemandeStatut.get(item.getId());
                                        String nomTsotra = nomsCouleurTsotraParDemandeStatut.get(item.getId());
                                        itemCouleurCssTsotra = cssTsotra == null ? "" : cssTsotra;
                                        itemNomCouleurTsotra = nomTsotra == null ? "-" : nomTsotra;
                                    }
                                }
                                String itemDureeComplexe = "-";
                                String itemDureeComplexeArrondie = "-";
                                String itemCouleurCss = "";
                                String itemCouleurNom = "-";
                                if (item.getDureeComplexe() != null) {
                                    double dureeComplexeValeur = item.getDureeComplexe();
                                    int heuresEntieres = (int) Math.floor(dureeComplexeValeur);
                                    int minutes = (int) Math.round((dureeComplexeValeur - heuresEntieres) * 60);
                                    if (minutes == 60) {
                                        heuresEntieres++;
                                        minutes = 0;
                                    }
                                    String minutesFormatees = minutes < 10 ? "0" + minutes : String.valueOf(minutes);
                                    itemDureeComplexe = heuresEntieres + "h" + minutesFormatees;

                                    Integer heureArrondie = item.getId() == null ? null : heuresArrondiesParDemandeStatut.get(item.getId());
                                    if (heureArrondie != null) {
                                        itemDureeComplexeArrondie = heureArrondie + "h";
                                    }

                                    if (item.getId() != null) {
                                        String couleurCss = couleursCssParDemandeStatut.get(item.getId());
                                        String couleurNom = nomsCouleurParDemandeStatut.get(item.getId());
                                        itemCouleurCss = couleurCss == null ? "" : couleurCss;
                                        itemCouleurNom = couleurNom == null ? "-" : couleurNom;
                                    }
                                }
                                String itemHowManyWeekends = item.getHowManyWeekends() == null ? "-" : item.getHowManyWeekends().toString();
                                String itemStyleArrondi = itemCouleurCss.isEmpty() ? "background:#64748b;" : "background:" + itemCouleurCss + ";";

                            %>
                            <tr>
                                <td><%= item.getId() == null ? "" : item.getId() %></td>
                                <td><%= itemDemandeLabel %></td>
                                <td><%= itemStatutLabel %></td>
                                <td><%= item.getDateStatut() == null ? "-" : displayDate.format(item.getDateStatut()) %></td>
                                <td><%= item.getObservation() == null ? "-" : item.getObservation() %></td>
                                <td>
                                    <% if (!itemCouleurCssTsotra.isEmpty()) { %>
                                        <span class="arrondi-badge" style="background:<%= itemCouleurCssTsotra %>"><%= item.getDureeTsotra().longValue() %>h</span>
                                        <span style="font-size:.8em;color:#666;margin-left:4px">(<%= item.getDureeTsotra().longValue() * 60 %>min)</span>
                                    <% } else { %>
                                        <%= itemDureeTsotra %>
                                    <% } %>
                                </td>
                                <td><%= itemDureeComplexe %></td>
                                <td><span class="arrondi-badge" style="<%= itemStyleArrondi %>"><%= itemDureeComplexeArrondie %></span></td>
                                <td>
                                    <% if (!itemCouleurCss.isEmpty()) { %>
                                        <span class="couleur-badge">
                                            <span class="couleur-pastille" style="background:<%= itemCouleurCss %>"></span>
                                            <span><%= itemCouleurNom %></span>
                                        </span>
                                    <% } else { %>
                                        -
                                    <% } %>
                                </td>
                                <td><%= itemHowManyWeekends %></td>
                                <td>
                                    <div class="action-buttons">
                                        <a class="btn btn-edit" href="/demande-statuts?editId=<%= item.getId() == null ? "" : item.getId() %>">Modifier</a>
                                        <form method="post" action="/demande-statuts/<%= item.getId() == null ? "" : item.getId() %>/delete">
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
