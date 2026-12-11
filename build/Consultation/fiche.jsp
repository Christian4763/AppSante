<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.*" %>
<%
Consultation consultation = (Consultation) request.getAttribute("consultation");
if (consultation == null) {
    response.sendRedirect(request.getContextPath() + "/Consultation/consultation?action=L");
    return;
}
pageContext.setAttribute("titrePage", "Fiche de la consultation");
pageContext.setAttribute("navActif", "consultation");
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <div class="panneau">
            <div class="panneau-corps">
                <div class="patient-info">
                    <div class="info-item">
                        <span class="info-label">Patient</span>
                        <span class="info-value"><%= esc(consultation.getPatient().getNom()) %> <%= esc(consultation.getPatient().getPrenom()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Médecin</span>
                        <span class="info-value"><%= esc(consultation.getMedecin().getNom()) %> <%= esc(consultation.getMedecin().getPrenom()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Date de la consultation</span>
                        <span class="info-value"><%= consultation.getDate().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Établissement</span>
                        <span class="info-value"><%= esc(consultation.getEtablissement().getLibelle()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Poids</span>
                        <span class="info-value"><%= consultation.getPoids() %> kg</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Température</span>
                        <span class="info-value"><%= consultation.getTemperature() %> °C</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Battements par minute</span>
                        <span class="info-value"><%= consultation.getBPM() %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Tension (systolique / diastolique)</span>
                        <span class="info-value"><%= consultation.getTensionSystolique() %> / <%= consultation.getTensionDiastolique() %></span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Symptômes</span>
                        <span class="info-value" style="white-space: pre-wrap;"><%= esc(consultation.getSymptomes()) %></span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Diagnostic</span>
                        <span class="info-value" style="white-space: pre-wrap;"><%= esc(consultation.getDiagnostic()) %></span>
                    </div>
                </div>

                <div class="form-actions" style="margin-top: 22px;">
                    <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Consultation/consultation?action=L">Retour à la liste</a>
                </div>
            </div>
        </div>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
