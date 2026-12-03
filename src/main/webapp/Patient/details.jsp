<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.Patient" %>
<%
Patient patient = (Patient) request.getAttribute("patient");
pageContext.setAttribute("titrePage", "Fiche patient");
pageContext.setAttribute("navActif", "patient");
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <div class="panneau">
            <div class="panneau-corps">
                <div class="fiche-entete">
                    <span class="avatar av-<%= patient.getId() % 4 %>"><%= initiales(patient.getNom(), patient.getPrenom()) %></span>
                    <div>
                        <h2><%= esc(patient.getNom()) %> <%= esc(patient.getPrenom()) %></h2>
                        <span class="badge g-<%= patient.getGenre() %>"><%= genreLibelle(patient.getGenre()) %></span>
                    </div>
                </div>

                <div class="patient-info">
                    <div class="info-item">
                        <span class="info-label">Date de naissance</span>
                        <span class="info-value"><%= patient.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Lieu de naissance</span>
                        <span class="info-value"><%= esc(patient.getLieuNaissance()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Téléphone</span>
                        <span class="info-value"><%= telephone(patient.getNumTel()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">CIN</span>
                        <span class="info-value"><%= patient.getCIN() %></span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Adresse</span>
                        <span class="info-value"><%= esc(patient.getAdresse()) %></span>
                    </div>
                </div>

                <div class="form-actions" style="margin-top: 22px;">
                    <a class="btn btn-secondaire" href="patient?action=L">Retour à la liste</a>
                </div>
            </div>
        </div>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
