<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.*" %>
<%
List<Consultation> consultations = (List<Consultation>) request.getAttribute("consultations");
List<Medecin> medecins = (List<Medecin>) request.getAttribute("medecins");
List<Patient> patients = (List<Patient>) request.getAttribute("patients");
List<Etablissement> etablissements = (List<Etablissement>) request.getAttribute("etablissements");
if (consultations == null || medecins == null || patients == null || etablissements == null) {
    response.sendRedirect(request.getContextPath() + "/Consultation/consultation?action=L");
    return;
}

// Valeurs du filtre (0 = pas de filtre), pour réafficher la sélection
int idMedecin = 0, idPatient = 0, idEtablissement = 0;
try { idMedecin = Integer.parseInt(request.getParameter("medecin")); } catch (Exception e) { }
try { idPatient = Integer.parseInt(request.getParameter("patient")); } catch (Exception e) { }
try { idEtablissement = Integer.parseInt(request.getParameter("etablissement")); } catch (Exception e) { }
int nbFiltres = (idMedecin > 0 ? 1 : 0) + (idPatient > 0 ? 1 : 0) + (idEtablissement > 0 ? 1 : 0);
boolean filtreActif = nbFiltres > 0;

pageContext.setAttribute("titrePage", "Consultations");
pageContext.setAttribute("navActif", "consultation");
pageContext.setAttribute("compte", String.valueOf(consultations.size()));
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <div class="outils">
            <button type="button" class="btn btn-secondaire btn-filtres" id="btn-filtres" aria-expanded="<%= filtreActif %>" aria-controls="panneau-filtres">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 5h18l-7 8v6l-4 2v-8z"/></svg>
                Filtres<% if (filtreActif) { %> <span class="compteur"><%= nbFiltres %></span><% } %>
            </button>
            <a class="btn" style="margin-left: auto;" href="<%= request.getContextPath() %>/Consultation/consultation?action=S">Nouvelle consultation</a>
        </div>

        <form class="panneau panneau-filtres" id="panneau-filtres" action="<%= request.getContextPath() %>/Consultation/consultation" method="get" <%= filtreActif ? "" : "hidden" %>>
            <div class="panneau-corps">
                <input type="hidden" name="action" value="F">
                <div class="form-row">
                    <div class="form-group">
                        <label for="filtre-medecin">Médecin</label>
                        <select id="filtre-medecin" name="medecin">
                            <option value="0">Tous</option>
                            <% for (Medecin m : medecins) { %>
                                <option value="<%= m.getId() %>" <%= m.getId() == idMedecin ? "selected" : "" %>><%= esc(m.getNom()) %> <%= esc(m.getPrenom()) %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="filtre-patient">Patient</label>
                        <select id="filtre-patient" name="patient">
                            <option value="0">Tous</option>
                            <% for (Patient p : patients) { %>
                                <option value="<%= p.getId() %>" <%= p.getId() == idPatient ? "selected" : "" %>><%= esc(p.getNom()) %> <%= esc(p.getPrenom()) %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="filtre-etablissement">Établissement</label>
                        <select id="filtre-etablissement" name="etablissement">
                            <option value="0">Tous</option>
                            <% for (Etablissement e : etablissements) { %>
                                <option value="<%= e.getId() %>" <%= e.getId() == idEtablissement ? "selected" : "" %>><%= esc(e.getLibelle()) %></option>
                            <% } %>
                        </select>
                    </div>
                </div>
                <div class="form-actions">
                    <button type="submit" class="btn">Filtrer</button>
                    <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Consultation/consultation?action=L">Réinitialiser</a>
                </div>
            </div>
        </form>

        <% if (consultations.isEmpty()) { %>
            <div class="panneau">
                <div class="vide">
                    <% if (filtreActif) { %>
                        <strong>Aucune consultation ne correspond à ces filtres</strong>
                        Modifiez vos critères ou réinitialisez les filtres.
                    <% } else { %>
                        <strong>Aucune consultation pour le moment</strong>
                        Enregistrez votre première consultation pour commencer.
                    <% } %>
                </div>
            </div>
        <% } else { %>
            <div class="panneau">
                <div class="tableau-wrap">
                    <table class="tableau">
                        <thead>
                            <tr><th>N°</th><th>Date</th><th>Établissement</th><th>Médecin</th><th>Patient</th><th class="col-actions"></th></tr>
                        </thead>
                        <tbody>
                        <% for (Consultation c : consultations) { %>
                            <tr>
                                <td class="discret"><%= c.getId() %></td>
                                <td><%= c.getDate().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></td>
                                <td><%= esc(c.getEtablissement().getLibelle()) %></td>
                                <td><strong><%= esc(c.getMedecin().getNom()) %> <%= esc(c.getMedecin().getPrenom()) %></strong></td>
                                <td><%= esc(c.getPatient().getNom()) %> <%= esc(c.getPatient().getPrenom()) %></td>
                                <td class="col-actions">
                                    <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Consultation/consultation?action=D&id=<%= c.getId() %>">Voir</a>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        <% } %>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
<script>
// Afficher / masquer le panneau de filtres
var btnFiltres = document.getElementById('btn-filtres');
btnFiltres.addEventListener('click', function () {
    var panneau = document.getElementById('panneau-filtres');
    panneau.hidden = !panneau.hidden;
    btnFiltres.setAttribute('aria-expanded', !panneau.hidden);
});
</script>
</body>
</html>
