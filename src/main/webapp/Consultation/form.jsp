<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.*" %>
<%
List<Medecin> medecins = (List<Medecin>) request.getAttribute("medecins");
List<Patient> patients = (List<Patient>) request.getAttribute("patients");
List<Etablissement> etablissements = (List<Etablissement>) request.getAttribute("etablissements");
if (medecins == null || patients == null || etablissements == null) {
    response.sendRedirect(request.getContextPath() + "/Consultation/consultation?action=S");
    return;
}
pageContext.setAttribute("titrePage", "Nouvelle consultation");
pageContext.setAttribute("navActif", "consultation");
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <div class="panneau">
            <div class="panneau-corps">
                <form action="<%= request.getContextPath() %>/Consultation/consultation" method="post">

                    <div class="form-row">
                        <div class="form-group">
                            <label for="medecin">Médecin</label>
                            <select id="medecin" name="medecin" required>
                                <option value="">Sélectionnez</option>
                                <% for (Medecin m : medecins) { %>
                                    <option value="<%= m.getId() %>"><%= esc(m.getNom()) %> <%= esc(m.getPrenom()) %></option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="patient">Patient</label>
                            <select id="patient" name="patient" required>
                                <option value="">Sélectionnez</option>
                                <% for (Patient p : patients) { %>
                                    <option value="<%= p.getId() %>"><%= esc(p.getNom()) %> <%= esc(p.getPrenom()) %></option>
                                <% } %>
                            </select>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="etablissement">Établissement</label>
                            <select id="etablissement" name="etablissement" required>
                                <option value="">Sélectionnez</option>
                                <% for (Etablissement e : etablissements) { %>
                                    <option value="<%= e.getId() %>"><%= esc(e.getLibelle()) %></option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="dateConsultation">Date de consultation</label>
                            <input type="date" id="dateConsultation" name="dateConsultation" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="poids">Poids (kg)</label>
                            <input type="number" id="poids" name="poids" step="any" required>
                        </div>
                        <div class="form-group">
                            <label for="temperature">Température (°C)</label>
                            <input type="number" id="temperature" name="temperature" step="any" required>
                        </div>
                        <div class="form-group">
                            <label for="BPM">Battements par minute</label>
                            <input type="number" id="BPM" name="BPM" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="tensionSystolique">Tension systolique</label>
                            <input type="number" id="tensionSystolique" name="tensionSystolique" required>
                        </div>
                        <div class="form-group">
                            <label for="tensionDiastolique">Tension diastolique</label>
                            <input type="number" id="tensionDiastolique" name="tensionDiastolique" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="symptome">Symptômes décrits par le patient</label>
                        <textarea id="symptome" name="symptome" required></textarea>
                    </div>

                    <div class="form-group">
                        <label for="diagnostic">Diagnostic</label>
                        <textarea id="diagnostic" name="diagnostic"></textarea>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn">Enregistrer</button>
                        <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Patient/patient?action=L">Annuler</a>
                    </div>
                </form>
            </div>
        </div>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
